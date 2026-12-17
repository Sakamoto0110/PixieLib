# Events Technical Reference

**Document ID:** EVENTS-REFERENCE

**Schema version:** 1

**Kind:** reference

**Lifecycle:** current

**Subject:** the current contract of pxCallback, pxEventHandler, pxSubscription, and pxEvent

**Surface:** technical-reference

**Boundary:** events

**Authority role:** normative

**Mutation:** authored

**Indexing:** include

This reference owns the behavior of the C++ events. Numbers in parentheses,
such as (4.2), are the questions answered in
[PXL-ARCHIVE-001](../../archive/decision-notes-2026-10-12.md), section 4.6.

## Architecture

The `pixie::events` CMake target, headers only, C++20, in the global namespace,
one concept per file under `cpp/events/include/pixie/events/`: `pxCallback.hpp`,
`pxEventHandler.hpp`, `pxSubscription.hpp`, `pxEvent.hpp`, and `pxEventInbox.hpp`. It is a separate
module, so that whoever only wants the primitives does not pull it (1.10). It
was ported from the `pxEvents.hpp` of 2023 (branch `indev`, `b961405`); the
2023 `EventArgs`, `NOT_USE_STL`, `Dump`, and logger were left out (4.6).

The CMake option `PIXIE_EVENTS` defaults to `ON`. Disable it when consuming only
other modules: no Events target or Events tests are created, and Threads is
neither discovered nor required. With Events enabled, `Threads::Threads` remains
a required interface dependency; the runtime synchronization contract is unchanged.

A handler owns copies of its callbacks, and a callback owns its callable.
Handlers share the lifetime of an active dispatch's storage. Subscriptions
and forward links refer to that storage weakly.

## `pxCallback<TArgs...>`

One callable kept by value, what a C# delegate with one target is.

- **Construction**: from any callable invocable with the arguments (a function,
  a pointer to function, a lambda, a functor), and from an instance with one of
  its member functions, `{ &button, &Button::OnClick }`. A null pointer, a null
  instance, or a null member gives an empty callback. The callable must be
  copyable.
- **Storage**: a callable up to four pointers in size, suitably aligned and
  nothrow-movable, lives inside the callback with no allocation (4.7); a bigger
  one lives on the heap, owned by it. A copy copies the callable; a move leaves
  the source empty.
- **Arguments**: a value argument reaches each callable as a `const`
  reference, so no callback can change it for the next one (4.3); a reference
  argument reaches it as declared. A callable that asks for `T&` on an event of
  `T` does not compile; an event that lets callbacks change its argument is
  declared with a reference. An rvalue-reference argument type is refused.
- **Calling**: `operator()` calls the callable; an empty callback does nothing.
  `explicit operator bool` tells whether it holds one. A callable's return
  value is discarded.
- **Identity** (`==`), that of a C# delegate: two callbacks are equal when both
  are empty, or when they hold the same type and either are copies of the same
  callback (the same origin) or hold equal callables: the same function, the
  same instance and member, or a callable with no state. A lambda with captures
  equals only the copies of its own callback, as in C#. Pointers to virtual
  members compare as expected on GCC, Clang, and MSVC, though the standard
  leaves it unspecified.
- **Equality across modules**: each module (an executable, a DLL, or a shared
  library that hides its symbols) has its own tag per callable type, and often
  its own copy of an inline function, so a callback built in one module may
  not equal the same callback built in another, and a `-=` there may not find
  it. A copy stays equal to its original in any module, and a `pxSubscription`
  removes its callback from any module.

## `pxEventHandler<TArgs...>`

Callbacks invoked in order, what a C# multicast delegate is.

- **`+=` and `Add`** append a callback at the end; an empty one is ignored. The
  same callback can be added more than once and then runs more than once
  (4.1). `+=` returns nothing (4.5).
- **`+=` with a handler, and `Join`**, append copies of its callbacks as they
  are now; joining a handler with itself doubles it once.
- **`-=` and `Remove`** remove the last occurrence of the callback, as C#, and
  return whether one was found. With a handler, they remove the last run of
  callbacks equal to all of that handler's callbacks, in order; the links of
  either handler are skipped.
- **`Invoke` and `operator()`** call the callbacks in order. `Count()` is the
  number of live callbacks, `IsEmpty()` whether it is zero, and `Clear()`
  removes them all.
- **Changes during an `Invoke`**: a callback added during dispatch becomes
  visible to the next invocation that starts after all overlapping invocations
  finish. Removing a callback prevents delivery if the invocation has yet to
  select it. Removing the current callback leaves the remaining order intact.
  A callback may destroy its handler, which stops the rest of that dispatch.
  If a callback throws, the exception leaves `Invoke` and the handler stays usable.
- **Copy and move**: a copy gets the callbacks; the subscriptions and the
  forwards stay with the original. A move takes the callbacks, the
  subscriptions, and the links that invoke it. Copy assignment replaces the
  callbacks and outgoing links but keeps incoming links. Coordinate moves with
  calls on the moved object. Moving a handler during one of its invocations is
  reported through `PX_EVENTS_ASSERT`, which defaults to `assert`.
- **`Subscribe(callback)`** adds a callback and returns a `pxSubscription`
  (`[[nodiscard]]`) that removes it when it dies.
- **`Forward(target)`** links two handlers live (4.6, 4.8): invoking this one
  invokes `target`, at the link's place in the list, with whatever callbacks
  `target` has at that moment. A link to itself, or one that would close a loop
  (`target` already reaches this handler), is refused with `false`, so no
  `Invoke` recurses forever. **`Unforward(target)`** ends the last link from
  this handler to `target`. A link ends when either handler dies, and follows
  both when they move, also when the link was made in another module. A link is
  an entry of the list but not a callback: `Count()` counts it and `Clear()`
  ends it, but `-=` does not find it, and a copy of a handler, and `+=` with a
  handler, do not carry it.

Each invocation keeps its own callback order. Multiple invocations can overlap,
but calls to one registered callback are serialized, including internal copies
and comparisons of that callable. The handler releases its registry lock before
invoking user code. Shared objects captured by different callbacks, referenced
arguments and standalone `pxCallback` objects need caller synchronization. A
callback should return before waiting on work that needs to enter the same
registered callback. Keep the handler object alive while starting calls on it.

## `pxSubscription`

A move-only handle that keeps one callback subscribed while it lives and
removes it when it dies or is assigned over. `Unsubscribe()` removes it now;
`Detach()` lets go and leaves the callback subscribed until a `-=` or the end of
the handler; `IsActive()` is true while it is linked to a living handler. If the
handler dies first, the subscription becomes inactive. `Unsubscribe`, `Detach`
and `IsActive` synchronize with the handler and with concurrent operations on
the same live subscription. An invocation that already selected a callback may
finish after unsubscription. Keep any borrowed callback targets alive while
such invocations finish.

## `pxEvent<TOwner, TArgs...>`

An event declared as a member of `TOwner`, what C#'s `event` keyword gives.
Anyone can `+=`, `-=`, `Subscribe`, `Forward` it to a handler, and `Unforward`
it. Only `TOwner` can invoke it, clear it, count it, copy it, move it, assign to
it, or make it the target of a `Forward`.

## `pxEventInbox<T>`

`Post` appends an owned event under a mutex. `TryPost` refuses the append if
the pending batch is at capacity. `Take` transfers the current batch
in posting order. Racing producers are ordered by mutex acquisition. After the
transfer, the consumer may invoke handlers on their owning thread without
holding the mutex. Posts after the transfer wait for the next batch. Keep the
inbox alive until producers have stopped using it.

## Non-goals

- No `EventArgs` type; the arguments are the template's (4.6).
- No C# counterpart: C# has `event`.

## Validation expectations

The tests in `cpp/tests/pxCallback.test.cpp`, `pxEventHandler.test.cpp`,
`pxSubscription.test.cpp`, `pxEvent.test.cpp`, and
`pxEventsAcrossModules.test.cpp` run on g++ (also with the address and
undefined-behavior sanitizers), Clang, and MSVC in CI. The last one links a
second module, `pxEventsOtherModule.cpp`, built as a shared library that hides
its symbols, as a DLL does. They catch the three bugs of the 2023 code and the
two [issues](ISSUES.md) of 2026-10-13, and failed on each of the deliberately
broken copies listed in section 4.6 of
[PXL-ARCHIVE-001](../../archive/decision-notes-2026-10-12.md) and in
[PXL-ARCHIVE-009](../../archive/events-forward-across-modules-2026-10-13.md).
