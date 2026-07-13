# RealTek-Fusion-OS Installation Guide

## Quick Start (3 minutes)

### 1. Prerequisites Check
```bash
# Check Rust installation
rustc --version  # Should be 1.70+

# Check Python installation  
python3 --version  # Should be 3.8+

# Check Make
make --version
```

### 2. Clone Repository
```bash
git clone https://github.com/yourusername/RealTek-Fusion-OS-main.git
cd RealTek-Fusion-OS-main
```

### 3. Build System
```bash
# Build all components
make build

# Run tests
make test

# Boot the OS
./boot.sh
```

## Detailed Installation

### For Linux

```bash
# Install dependencies
sudo apt-get update
sudo apt-get install -y build-essential rustup python3 make

# Install Rust
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source $HOME/.cargo/env

# Add x86_64 bare metal target
rustup target add x86_64-unknown-none

# Clone and build
git clone https://github.com/yourusername/RealTek-Fusion-OS-main.git
cd RealTek-Fusion-OS-main
make build
```

### For macOS

```bash
# Install Homebrew (if not installed)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install dependencies
brew install rust python@3.9 make

# Add x86_64 bare metal target
rustup target add x86_64-unknown-none

# Clone and build
git clone https://github.com/yourusername/RealTek-Fusion-OS-main.git
cd RealTek-Fusion-OS-main
make build
```

### For Windows

```powershell
# Install Rust from https://rustup.rs/
# Then run in PowerShell:

rustup target add x86_64-unknown-none
winget install Python
choco install make

# Clone and build
git clone https://github.com/yourusername/RealTek-Fusion-OS-main.git
cd RealTek-Fusion-OS-main
make build
```

## Build Options

### Full Build
```bash
make all      # Full compilation with optimizations
```

### Component-Specific Builds
```bash
make kernel       # Kernel only
make drivers      # Drivers only
make utilities    # Utilities only
make ui           # UI layer only
```

### Development Builds
```bash
make check        # Type checking without full build
make fmt          # Format code to standards
make doc          # Generate documentation
```

### Testing
```bash
make test         # Run Rust integration tests
make test-python  # Test AI subsystem
```

### Cleanup
```bash
make clean        # Remove all build artifacts
```

## Running the OS

### Interactive Mode
```bash
./boot.sh
```

This will:
1. Initialize bootloader
2. Load kernel
3. Register drivers
4. Start system services
5. Launch Kash AI subsystem
6. Present system shell

### Automated Testing
```bash
./boot.sh < commands.txt
```

### Simulation Mode
```bash
make run-ai  # Run just the AI subsystem
```

## Configuration

### Kernel Configuration
Edit `kernel/src/memory.rs`:
```rust
const HEAP_START: usize = 0x_4444_4444_0000;  // Virtual address
const HEAP_SIZE: usize = 100 * 1024 * 1024;   // 100 MiB
const PAGE_SIZE: usize = 4096;                // 4 KiB pages
```

### Graphics Configuration
Edit `ui/src/compositor.rs`:
```rust
pub struct Compositor {
    width: u32 = 1024,
    height: u32 = 768,
    backend: GraphicsBackend = GraphicsBackend::Framebuffer,
}
```

### AI Configuration
Edit `ai_subsystem/kash_core.py`:
```python
class KashCore:
    def __init__(self):
        self.api_version = "5.0"
        self.max_tasks = 1000
```

## Troubleshooting

### Build Failures

**"error: could not find `x86_64` in the list of imported crates"**
```bash
# Solution: Install x86_64 crate
cd kernel
cargo fetch
cargo update
```

**"error: linking with 'cc' failed"**
```bash
# Solution: Install build tools
# Linux: sudo apt-get install build-essential
# macOS: xcode-select --install
# Windows: choco install visualstudio2022-buildtools
```

### Runtime Issues

**"Kernel panic on boot"**
- Check GDT/IDT initialization
- Verify memory configuration
- Enable kernel debug logs

**"Processes not starting"**
- Check security context permissions
- Verify heap allocation
- Review process manager state

### Performance Issues

**"Slow boot time"**
- Reduce heap size for faster initialization
- Disable unnecessary drivers
- Use release builds: `make build`

**"Memory exhaustion"**
- Increase heap size in memory.rs
- Check for memory leaks in custom drivers
- Monitor with memory statistics

## Development Setup

### IDE Configuration

**VS Code**
```json
{
  "rust-analyzer.linkedProjects": ["kernel/Cargo.toml", "drivers/Cargo.toml"],
  "editor.formatOnSave": true,
  "[rust]": {
    "editor.defaultFormatter": "rust-lang.rust-analyzer"
  }
}
```

**CLion**
- Open project root
- Cargo.toml files auto-detected
- Configure rust toolchain in Settings → Languages & Frameworks → Rust

### Debug Workflow
```bash
# Build with debug symbols
RUSTFLAGS="-g" cargo build

# Run with GDB
gdb ./target/debug/realtek-fusion-kernel
```

### Testing Workflow
```bash
# Watch mode for continuous testing
cargo watch -x test

# Test specific component
cd kernel && cargo test

# Benchmark performance
cargo bench
```

## Deployment

### Creating ISO Image
```bash
# (In future releases)
make iso       # Create bootable ISO
make disk-image # Create disk image
```

### Docker Support
```bash
# Build Docker image
docker build -t realtek-fusion-os .

# Run in container
docker run -it realtek-fusion-os
```

### VM Deployment
```bash
# QEMU
qemu-system-x86_64 -kernel kernel-image.bin

# VirtualBox
vboxmanage createvm --name RealTek-Fusion-OS
```

## Uninstallation

### Remove Build Artifacts
```bash
make clean
rm -rf target/
```

### Remove Dependencies (optional)
```bash
rustup target remove x86_64-unknown-none
```

## Getting Help

- **Documentation**: See [docs/](../docs/)
- **Architecture**: See [docs/ARCHITECTURE.md](../docs/ARCHITECTURE.md)
- **Issues**: Report on GitHub Issues
- **Contributing**: See [CONTRIBUTING.md](../CONTRIBUTING.md)

## Next Steps

1. **Familiarize yourself** with the architecture in [ARCHITECTURE.md](../docs/ARCHITECTURE.md)
2. **Explore components** - Start with kernel/ directory
3. **Run tests** - Validate your installation
4. **Try the shell** - Boot into interactive mode
5. **Contribute** - Submit pull requests for improvements

---

**Installation successful!** 🎉 Proceed to [docs/ARCHITECTURE.md](../docs/ARCHITECTURE.md) for detailed system documentation.
