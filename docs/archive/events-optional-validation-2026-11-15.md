# Optional Events dependency boundary

15 November 2026. Scope: module selection, not a redesign of Events synchronization.

Previously, configuring primitive/math-only consumers still reached the unconditional `find_package(Threads REQUIRED)`. `PIXIE_EVENTS` now defaults to `ON`; selecting `OFF` omits the Events target, alias and tests, and skips Threads discovery. Primitive/math tests remain available. Enabled Events retains `Threads::Threads` and its existing concurrency contract. Engine Runtime uses Events, so this is not a way to remove Engine's dependency.

The equivalent CMake/test selection was applied to Engine's vendored copy without replacing its different test inventory. No event headers, runtime behavior, package versions, SDK exports or approved baseline changed. The CI matrix gained a primitive-only step, not extra matrix axes.

| Local Windows/MSVC Release case | Result |
| --- | --- |
| Original Lib; Events OFF, Math OFF, Threads discovery disabled | Rejected by the old unconditional Threads lookup (negative control). |
| Lib primitives; Events OFF, Math OFF, Threads discovery disabled | Configure, build and nonempty CTest passed. |
| Lib math; Events OFF, Math ON, Threads discovery disabled | Configure, build and CTest passed. |
| Lib defaults; Events option omitted, Math ON | Configure, build and CTest passed, retaining Events coverage. |
| Engine-vendored primitives | Configure, build and CTest passed. |
| Engine-vendored defaults | Configure, build and CTest passed with the existing vendor tests. |
| Events ON with Threads discovery disabled | Rejected at the required lookup (negative control). |

Compiler: MSVC 19.51.36260.0, toolset 14.51.36231, Hostx64/x64, Windows SDK 10.0.26100.0. Output caches were isolated from product builds. Five positive configurations and two negative controls are bounded local evidence; actual threadless targets, remote CI, Linux/Clang, rebuilt Engine and installed-package consumers were not qualified. The first two setup attempts were invalid preparation evidence and are not counted as product failures.

The independent review found no material regression in the ten affected Lib/Engine files. The Lib development-guide catalog fingerprint was updated separately in workspace governance, preserving the other contributor's Editor-guide change. Three unrelated stale catalog records remained; structural checks were not reported as completely clean.

Exact commands, before-images, logs, results and review remain under `C:/Users/Nekovih/.codex/visualizations/2026/11/15/01a1dd74-8a04-75b0-9515-c23cc9f94c74/pixie-audit-20261115/deep-remaining-modules/threads-fix`. The owning current behavior is described in [the Events reference](../modules/events/REFERENCE.md) and [development guide](../development.md).
