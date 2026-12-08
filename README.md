# luaelftoolchain

Lua 5.5 bindings for the elftoolchain library.

## Quickstart

### Requirements

1. `make` and a C compiler.
2. Make sure requirements in [INSTALL](./thirdparty/INSTALL) are installed to build elftoolchain.

```bash
# This builds the dependencies (using `bmake`)
# and then the .so
make

# Make sure you run lua from the directory in which the shared object file resides.
lua examples/<example>.lua <args>
```

## Notes

For now, The latest [elftoolchain](https://sourceforge.net/projects/elftoolchain/) is used as the
basis for these bindings as it appears to be more cross-platform.

Only the files needed to build the libraries in `elftoolchain` are vendored in the directory [thirdparty](./thirdparty/)
along with their corresponding Makefiles with a single modification of adding the flag
"-fPIC" to make sure [elftoolchain.c](./elftoolchain.c) correctly links and produces a dll (or .so)
which then Lua can use.

There are some specific functions that won't compile on GNU/Linux (see commit [#cc7be5b](https://github.com/wassup05/luaelftoolchain/commit/cc7be5b16e6b37d4f2c8ef5ff3d12150843cb325)) but are actually used in non-GNU/Linux (BSD systems). So the headers and libraries are necessary for building this project.
