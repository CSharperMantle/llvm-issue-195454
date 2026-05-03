CLANG ?= /usr/bin/clang
CFLAGS ?= -O2
LDFLAGS ?= -fuse-ld=lld
FSCP ?= 1

TARGET := riscv64-unknown-linux-gnu

ifeq ($(FSCP),1)
  FSCP_CFLAGS := -fstack-clash-protection
else ifeq ($(FSCP),0)
  FSCP_CFLAGS :=
else
  $(error $$(FSCP) must be either 0 or 1)
endif

.PHONY: all
all: repro.mir repro.s repro

repro.mir: repro.c
	$(CLANG) --target=$(TARGET) $(CFLAGS) $(FSCP_CFLAGS) -mllvm -stop-after=prologepilog -S $< -o $@

repro.s: repro.c
	$(CLANG) --target=$(TARGET) $(CFLAGS) $(FSCP_CFLAGS) -S $< -o $@

repro.o: repro.s
	$(CLANG) --target=$(TARGET) -c $< -o $@

runtime.o: runtime.s
	$(CLANG) --target=$(TARGET) -c $< -o $@

repro: runtime.o repro.o
	$(CLANG) --target=$(TARGET) $(LDFLAGS) -nostdlib -static $^ -o $@

.PHONY: clean
clean:
	rm -f repro.mir repro.s repro.o runtime.o repro
