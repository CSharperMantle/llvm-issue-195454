LLVM issue #195454
==================

Clang generates incorrect stack allocation code when `-fstack-clash-protection`
is enabled and stack probing is needed in non-entry basic blocks.

- https://github.com/llvm/llvm-project/issues/195454
- https://github.com/llvm/llvm-project/pull/195456

Build and run
-------------

Boost.Preprocessor [^0] is used for generating repetitive arguments. This repro
targets riscv64-unknown-linux-gnu by default, so a working user-mode emulator
or a real machine is needed.

Use make to build the repro:

        $ make CLANG=path/to/clang FSCP=1
        $ ./repro

The bug is triggered if the artifact crashes.

        $ ./repro
        __stack_chk_fail reached
        $ echo "$?"
        42

For comparison, supply `FSCP=0` to build without `-fstack-clash-protection`.

---

[^0]: https://www.boost.org/doc/libs/latest/libs/preprocessor/doc/index.html
