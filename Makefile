CC=clang
INC=-Ithirdparty/libelf -Ithirdparty/common
ELF_LIBS=thirdparty/libelf/libelf.a

elftoolchain.so: elftoolchain.c $(ELF_LIBS)
	$(CC) $(INC) -shared -fPIC elftoolchain.c $(ELF_LIBS) -o elftoolchain.so

$(ELF_LIBS):
	bmake -C thirdparty

all: elftoolchain.so

all: .PHONY
