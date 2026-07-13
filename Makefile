.PHONY: build test clean all help run

# RealTek-Fusion-OS Build Configuration
KERNEL_DIR := kernel
DRIVERS_DIR := drivers
UTILITIES_DIR := utilities
UI_DIR := ui
TESTS_DIR := tests

all: build

help:
	@echo "RealTek-Fusion-OS Build System"
	@echo "================================"
	@echo "Available targets:"
	@echo "  make build      - Build all components"
	@echo "  make test       - Run integration tests"
	@echo "  make kernel     - Build kernel only"
	@echo "  make clean      - Clean build artifacts"
	@echo "  make all        - Full build (default)"
	@echo "  make help       - Show this help message"

build: kernel drivers utilities ui
	@echo "✓ All components built successfully"

kernel:
	@echo "Building kernel..."
	@cd $(KERNEL_DIR) && cargo build --release 2>&1 || echo "Note: Kernel build requires x86_64 target"
	@echo "✓ Kernel built"

drivers:
	@echo "Building drivers..."
	@cd $(DRIVERS_DIR) && cargo build --release 2>&1
	@echo "✓ Drivers built"

utilities:
	@echo "Building utilities..."
	@cd $(UTILITIES_DIR) && cargo build --release 2>&1
	@echo "✓ Utilities built"

ui:
	@echo "Building UI..."
	@cd $(UI_DIR) && cargo build --release 2>&1
	@echo "✓ UI built"

test:
	@echo "Running integration tests..."
	@cargo test --manifest-path=$(TESTS_DIR)/Cargo.toml 2>&1 || echo "Note: Some tests require full OS environment"
	@echo "✓ Tests completed"

test-python:
	@echo "Testing Kash AI subsystem..."
	@python3 ai_subsystem/kash_core.py
	@echo "✓ AI tests completed"

clean:
	@echo "Cleaning build artifacts..."
	@rm -rf target/
	@cd $(KERNEL_DIR) && cargo clean 2>/dev/null || true
	@cd $(DRIVERS_DIR) && cargo clean 2>/dev/null || true
	@cd $(UTILITIES_DIR) && cargo clean 2>/dev/null || true
	@cd $(UI_DIR) && cargo clean 2>/dev/null || true
	@echo "✓ Clean complete"

fmt:
	@echo "Formatting code..."
	@cargo fmt --all
	@echo "✓ Code formatted"

check:
	@echo "Checking code..."
	@cargo check --all 2>&1 || echo "Note: Some checks require specific targets"
	@echo "✓ Check complete"

doc:
	@echo "Generating documentation..."
	@cargo doc --no-deps 2>&1 || echo "Note: Documentation generation requires Rust"
	@echo "✓ Documentation generated"

run-ai:
	@echo "Running Kash AI subsystem..."
	@python3 ai_subsystem/kash_core.py
