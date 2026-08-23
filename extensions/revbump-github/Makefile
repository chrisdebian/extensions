UBINDIR ?= /usr/bin
DESTDIR ?=

all: build install

build:
	@echo "Nothing to build"

install: build
	install -d $(DESTDIR)/$(UBINDIR)
	install -m 0755 luet-revbump-github $(DESTDIR)/$(UBINDIR)/

test:
	./test.sh
	BASE_DIRECTORY="test_packages" ./validate_yaml_files.sh
	git checkout test_packages
