# Resolve documentation through the selected workplace and installed packages.
[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateSet('resolve','list','show','check-docs')][string]$Action,
    [ValidateSet('codex','claude')][string]$Agent = 'codex',
    [string]$Name
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
try {
    $repository = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..')).TrimEnd('/','\')
    $workplace = Split-Path $repository -Parent
    $governance = Join-Path (Split-Path $workplace -Parent) '.governance'
    function RegularPath([string]$value) {
        $path = [IO.Path]::GetFullPath($value)
        $cursor = $path
        while ($cursor) {
            $item = Get-Item -LiteralPath $cursor -Force -ErrorAction SilentlyContinue
            if ($item -and ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw 'Selected documentation paths cannot traverse reparse points.' }
            $cursor = [IO.Path]::GetDirectoryName($cursor)
        }
        return $path
    }
    function ProjectPath([string]$value) {
        if ([IO.Path]::IsPathRooted($value)) { throw 'Profile authority must be repository-relative.' }
        $path = RegularPath (Join-Path $repository $value)
        if (-not $path.StartsWith($repository + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) { throw 'Profile authority leaves the project.' }
        return $path
    }
    function CheckHash([string]$path, [string]$expected) {
        if ((Get-FileHash -LiteralPath (RegularPath $path) -Algorithm SHA256).Hash.ToLowerInvariant() -cne $expected) { throw "Selected input changed: $path" }
    }
    function Native([string]$file, [hashtable]$parameters) {
        $request = @{ file = $file; parameters = $parameters } | ConvertTo-Json -Depth 20 -Compress
        $payload = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($request))
        $code = '$ErrorActionPreference="Stop"; $global:LASTEXITCODE=0; $r=[Text.Encoding]::UTF8.GetString([Convert]::FromBase64String("' + $payload + '")) | ConvertFrom-Json -AsHashtable; $p=$r.parameters; & $r.file @p; exit $LASTEXITCODE'
        $encoded = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($code))
        $executable = Join-Path $PSHOME $(if ($IsWindows) { 'pwsh.exe' } else { 'pwsh' })
        $output = @(& $executable -NoProfile -NonInteractive -EncodedCommand $encoded)
        $exitCode = $LASTEXITCODE
        if ($exitCode -ne 0) { $output | Write-Output; exit $exitCode }
        return ($output -join [Environment]::NewLine)
    }
    if (($Action -eq 'show' -and -not $Name) -or ($Action -ne 'show' -and $Name)) { throw 'Name is required only for show.' }
    $selection = Get-Content -LiteralPath (RegularPath (Join-Path $governance '.local/activation.json')) -Raw | ConvertFrom-Json -AsHashtable
    if (-not ([IO.Path]::GetFullPath($selection.workplacePath).TrimEnd('/','\')).Equals($workplace, [StringComparison]::OrdinalIgnoreCase)) { throw 'Activation belongs to another workplace.' }
    if (-not $selection.ContainsKey('packageInventoryPath') -or -not $selection.ContainsKey('packageInventorySha256')) { throw 'Events tracking is not selected by this activation.' }
    CheckHash $selection.packageInventoryPath $selection.packageInventorySha256
    $inventory = Get-Content -LiteralPath $selection.packageInventoryPath -Raw | ConvertFrom-Json -AsHashtable
    if (@(Compare-Object @($inventory.roots) @($selection.packages)).Count) { throw 'Activation package set differs from its qualified inventory.' }
    $chosen = @()
    foreach ($packageRoot in $selection.packages) {
        $packageRoot = RegularPath $packageRoot
        $expected = @($inventory.files.Keys | Where-Object { $_.StartsWith($packageRoot + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase) })
        $actual = @(Get-ChildItem -LiteralPath $packageRoot -Recurse -File -Force | ForEach-Object FullName)
        if ($expected.Count -eq 0 -or @(Compare-Object $expected $actual).Count) { throw 'Selected package membership changed.' }
        foreach ($path in $expected) { CheckHash $path $inventory.files[$path] }
        $manifest = Get-Content -LiteralPath (Join-Path $packageRoot 'void-package.json') -Raw | ConvertFrom-Json -AsHashtable
        if ($manifest.agentId -ceq $Agent -and $manifest.profileId -ceq 'pixielib') { $chosen += $packageRoot }
    }
    if ($chosen.Count -ne 1) { throw 'Exactly one selected PixieLib package is required for the requested agent.' }
    $scripts = Join-Path $chosen[0] 'project-binding/scripts'
    $bindings = RegularPath $selection.bindingsPath
    $workspaceBinding = Native (Join-Path $scripts 'resolve-workplace-binding.ps1') @{ WorkplacePath=$workplace; BindingsPath=$bindings; PackageRoot=@($selection.packages) } | ConvertFrom-Json -AsHashtable
    if ($workspaceBinding.status -cne 'workplace_bound' -or -not $workspaceBinding.packages.checked) { throw 'The selected workplace is not fully aligned.' }
    $binding = Native (Join-Path $scripts 'resolve-project-binding.ps1') @{ RepositoryPath=$repository; BindingsPath=$bindings } | ConvertFrom-Json -AsHashtable
    if ($binding.status -cne 'bound' -or $binding.profileId -cne 'pixielib' -or $binding.profileRevision -cne $selection.profileRevision) { throw 'The selected project binding is inconsistent.' }
    if (-not $binding.authority.ContainsKey('documentationTrackingConfiguration') -or -not $binding.authority.ContainsKey('documentationTrackingGuide')) { throw 'Events tracking is not selected by this profile.' }
    $configuration = ProjectPath $binding.authority.documentationTrackingConfiguration
    $guide = ProjectPath $binding.authority.documentationTrackingGuide
    if (-not (Test-Path -LiteralPath $configuration -PathType Leaf) -or -not (Test-Path -LiteralPath $guide -PathType Leaf)) { throw 'Selected documentation authority is missing.' }
    if ($Action -eq 'check-docs') {
        Native (Join-Path $scripts 'checkdocs.ps1') @{ RepositoryPath=$repository; ConfigPath=$configuration; TrackingOnly=$true }
    } else {
        $result = if ($Action -eq 'resolve') { $binding } else {
            $parameters = @{ Action=$Action; Agent=$Agent; RepositoryPath=$repository; BindingsPath=$bindings; Json=$true }
            if ($Name) { $parameters.Name=$Name }
            Native (Join-Path $scripts 'skills.ps1') $parameters | ConvertFrom-Json -AsHashtable
        }
        $result.documentationContext = @{ repositoryRoot=$repository; workplaceRoot=$workplace; packageRoot=$chosen[0]; configuration=$configuration; guide=$guide; bindingsPath=$bindings }
        $result | ConvertTo-Json -Depth 25
    }
    exit 0
} catch {
    [pscustomobject]@{status='error';message=$_.Exception.Message} | ConvertTo-Json -Depth 5
    exit 1
}
