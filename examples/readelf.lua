-- Similar to readelf -h <elf-file>
-- Run as: lua readelf.lua <elf-file>

if #arg < 1 then
    print("Please provide the name of the elf file to read")
    os.exit(1)
end

local elf = require("elftoolchain")

local f = assert(elf.begin(arg[1]))

local hdr = f:getehdr()

local function magic(ident)
  local res = ""
  for _, v in ipairs(ident) do
    res = res .. string.format("%x ", v)
  end

  return res
end

print(string.format("Magic:                                %s", magic(hdr["ident"])))
print(string.format("Class:                                %s", hdr["class"]))
print(string.format("Type:                                 %s", hdr["type"]))
print(string.format("Machine:                              %s", hdr["machine"]))
print(string.format("Version:                              0x%x", hdr["version"]))
print(string.format("Entry point address:                  0x%x", hdr["entry"]))
print(string.format("Start of Program headers:             %s (bytes into file)", hdr["phoff"]))
print(string.format("Start of Section headers:             %s (bytes into file)", hdr["shoff"]))
print(string.format("Flags:                                0x%x", hdr["flags"]))
print(string.format("Size of this header:                  %s (bytes)", hdr["ehsize"]))
print(string.format("Size of Program headers:              %s (bytes)", hdr["phentsize"]))
print(string.format("Number of Program headers:            %s", hdr["phnum"]))
print(string.format("Size of Section headers:              %s (bytes)", hdr["shentsize"]))
print(string.format("Number of Section headers:            %s", hdr["shnum"]))
print(string.format("Section header string table index:    %s", hdr["shstrndx"]))

