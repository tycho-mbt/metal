# laplaceliu/tycho_metal

> Part of the [Tycho](https://github.com/tycho-mbt/tycho) graphics stack — mounted there as the `metal/` submodule.

L0 native Apple Metal bindings for Tycho (macOS & iOS).

Uses pure C99 `dlopen` + `libobjc.A.dylib` (`objc_msgSend`) against
`Metal.framework`, `QuartzCore.framework`, and `Foundation.framework` so that
every native target (macOS, Linux, Windows) compiles cleanly with zero
Objective-C compiler flags and zero `-framework` linker flags.

## Installation

```bash
moon add laplaceliu/tycho_metal
```

## Usage

```moonbit
if @metal.is_available() {
  match @metal.Device::create(validation=true) {
    Some(dev) => {
      println("Metal active allocs: \{dev.active_allocs()}")
      dev.destroy()
    }
    None => println("Metal init failed: \{@metal.last_error()}")
  }
}
```

## Test

```bash
moon check --deny-warn
moon test --target native --deny-warn
```

## License

Licensed under the Apache License, Version 2.0 ([LICENSE](LICENSE)).
