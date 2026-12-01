# luaelftoolchain

Lua 5.5 bindings for the elftoolchain library.

## Quickstart
Make sure you have `libelf` and `liblua` installed.
```bash
gcc -shared elftoolchain.c -o elftoolchain.so -lelf -llua -lm

# After that you can run
lua ksyms.lua
```
