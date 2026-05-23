.PHONY: test test-install build test-vm install-chaotic-aur uninstall-chaotic-aur clean help

help:
	@echo "Moe-Arch Build System"
	@echo "Available commands:"
	@echo "  make test                  - Test Quickshell Welcome UI locally"
	@echo "  make test-install          - Test Calamares Installer UI in debug mode"
	@echo "  make build-aur             - Build AUR packages (required before build)"
	@echo "  make build                 - Build Moe-Arch ISO (requires sudo)"
	@echo "  make test-vm               - Run built ISO in QEMU VM"
	@echo "  make clean                 - Clean temporary work directories"

test:
	quickshell -p quickshell-welcome

test-install:
	calamares -d

build-aur:
	./scripts/build-aur-packages.sh

build: clean build-aur
	sudo mkarchiso -v -w work-dir -o out iso-profile

test-vm:
	./scripts/test-vm.sh

clean:
	sudo rm -rf work-dir out
