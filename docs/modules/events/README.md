# Events

**Document ID:** EVENTS-INTRODUCTION

**Schema version:** 1

**Kind:** guide

**Lifecycle:** current

**Subject:** introduction to the events module

**Surface:** introduction

**Boundary:** events

**Authority role:** non-normative

**Mutation:** authored

**Indexing:** include

C#'s delegates and events, for C++: a callback kept by value, a handler that
invokes its callbacks in order with `+=` and `-=`, a subscription that removes
its callback when it dies, and an event that only its owner can raise. Handlers
support concurrent subscription changes and invocation. `pxCallback` stores
small callables inline.

```cpp
#include <pixie/events/pxEvent.hpp>

class Button {
public:
    pxEvent<Button, Button&> Click;  // only Button can raise it
    void Press() { Click(*this); }
};

Button button;
pxSubscription s = button.Click.Subscribe([](Button&) { /* ... */ });
button.Press();  // runs the lambda; it is removed when s dies
```

The contract is the [technical reference](REFERENCE.md).


## Reading routes

- [Module manifest](MANIFEST.md): source, tests and documentation owners.
- [Issue register](ISSUES.md): retained historical fixed defects; their presence does not imply new or open problems.

## Accepted tracking changes

[HISTORY](HISTORY.md) owns adoption context and closure; [CHANGELOG](CHANGELOG.md)
provides the corresponding minute-dated human summary.
