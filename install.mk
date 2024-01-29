
PREFIX = /usr/local

all: slim slimlock
.PHONY: all

install: $(PREFIX)/lib/libslim.so.1.4.0 $(PREFIX)/bin/slim $(PREFIX)/bin/slimlock
.PHONY: install

$(PREFIX)/lib/libslim.so.1.4.0: libslim.so.1.4.0
	install $(notdir $@) $@
	ldconfig

slim slimlock libslim.so.1.4.0: Makefile
	make

Makefile:
	cmake . -DUSE_PAM=yes -DUSE_CONSOLEKIT=yes -DBUILD_SLIMLOCK=yes

slim.rpath-ok slimlock.rpath-ok: %.rpath-ok: %
	patchelf --set-rpath $(PREFIX)/lib $< --output $@

$(PREFIX)/bin/slim $(PREFIX)/bin/slimlock: $(PREFIX)/bin/%: %.rpath-ok
	install $< $@
