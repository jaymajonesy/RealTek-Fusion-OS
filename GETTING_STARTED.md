# Getting Started with RealTek-Fusion-OS

Welcome to RealTek-Fusion-OS! This guide will help you get up and running in minutes.

## 🚀 Quick Start (5 minutes)

### Prerequisites
```bash
# Check if you have the required tools
rustc --version   # Should be 1.70+
python3 --version # Should be 3.8+
make --version
```

### Step 1: Clone the Repository
```bash
git clone https://github.com/yourusername/RealTek-Fusion-OS-main.git
cd RealTek-Fusion-OS-main
```

### Step 2: Build
```bash
make build
```

### Step 3: Run Tests
```bash
make test
```

### Step 4: Boot the OS
```bash
./boot.sh
```

That's it! You now have a working OS foundation. 🎉

---

## 📖 Key Documentation

Start with these files to understand the project:

1. **[README.md](README.md)** - Project overview, features, and architecture
2. **[INSTALL.md](INSTALL.md)** - Detailed installation instructions
3. **[ARCHITECTURE.md](docs/ARCHITECTURE.md)** - Technical architecture deep dive
4. **[PROJECT_STATUS.md](PROJECT_STATUS.md)** - Current status and roadmap

---

## 🎯 Common Tasks

### Building

```bash
# Build everything
make build

# Build specific components
make kernel      # Just the kernel
make drivers     # Just drivers
make utilities   # Just utilities
make ui          # Just UI layer

# Clean build
make clean
```

### Testing

```bash
# Run all tests
make test

# Test AI subsystem
make test-python

# Run AI system
make run-ai
```

### Development

```bash
# Format code
make fmt

# Check code
make check

# Generate documentation
make doc
```

### Using Docker

```bash
# Build Docker image
docker build -t realtek-fusion-os .

# Run container
docker run -it realtek-fusion-os

# Run OS inside container
docker run -it realtek-fusion-os ./boot.sh
```

---

## 🏗️ Project Structure

```
kernel/           - Core OS microkernel (Rust)
drivers/          - Hardware abstraction layer (Rust)
ui/               - Graphics rendering pipeline (Rust)
utilities/        - System utilities and shell (Rust)
ai_subsystem/     - Kash AI engine (Python)
tests/            - Integration test suite (Rust)
docs/             - Technical documentation
.github/workflows/ - CI/CD automation
```

---

## 💡 Key Features

### Kernel
- x86_64 64-bit architecture
- GDT and IDT setup
- Exception handling
- VGA console output
- Process management

### Memory
- Virtual memory with paging
- Heap management
- Memory allocation/deallocation
- 256 max processes

### Security
- Knox-inspired isolation
- 4 security levels
- Encrypted storage framework
- Access restrictions

### Graphics
- 1024x768 framebuffer
- Multi-backend support
- Pixel and shape drawing
- Compositor design

### AI (Kash)
- Task orchestration
- API management
- Local processing
- Extensible framework

---

## 🧪 Testing

Run the test suite to verify everything works:

```bash
make test
```

You should see output like:
```
running 10 tests
test tests::test_kernel_initialization ... ok
test tests::test_memory_management ... ok
test tests::test_driver_bridge ... ok
... and more

test result: ok. 10 passed; 0 failed
```

---

## 📚 Learning Path

### Beginners
1. Read README.md for overview
2. Run `make build` and `./boot.sh`
3. Check ARCHITECTURE.md for concepts
4. Look at kernel/src/main.rs

### Intermediate
1. Study kernel/src/memory.rs for memory management
2. Explore kernel/src/process.rs for process handling
3. Review drivers/src/bridge.rs for abstraction
4. Look at tests/integration_test.rs for testing patterns

### Advanced
1. Implement Phase 2 features (see CHANGELOG.md)
2. Add real device drivers
3. Implement filesystem support
4. Create bootloader integration

---

## 🐛 Troubleshooting

### Build Issues

**Error: "could not find `x86_64` in the list of imported crates"**
```bash
cd kernel
cargo fetch
cargo update
```

**Error: "linking with 'cc' failed"**
- Linux: `sudo apt-get install build-essential`
- macOS: `xcode-select --install`
- Windows: Install Visual Studio Build Tools

### Runtime Issues

**Kernel panic on boot**
- Check console output for error message
- Verify memory configuration in kernel/src/memory.rs
- Ensure GDT/IDT are properly initialized

**Processes not starting**
- Check security context permissions
- Verify memory allocation succeeded
- Review process manager logs

---

## 🤝 Contributing

Want to help? Great! See [CONTRIBUTING.md](CONTRIBUTING.md) for:
- Code standards
- Testing requirements
- Pull request process
- Areas seeking contributors

---

## 📞 Getting Help

### Resources
- [README.md](README.md) - Feature overview
- [ARCHITECTURE.md](docs/ARCHITECTURE.md) - Technical details
- [INSTALL.md](INSTALL.md) - Installation troubleshooting
- [PROJECT_STATUS.md](PROJECT_STATUS.md) - Current state
- [CHANGELOG.md](CHANGELOG.md) - Version history and roadmap

### Support
- Open an issue on GitHub
- Check existing documentation
- Review code comments and inline docs

---

## 🎓 Learning Resources

### Understanding the OS

1. **Kernel Concepts**
   - Global Descriptor Table (GDT)
   - Interrupt Descriptor Table (IDT)
   - x86_64 exception handling
   - See: kernel/src/gdt.rs and interrupts.rs

2. **Memory Management**
   - Virtual memory with paging
   - Heap allocation strategies
   - See: kernel/src/memory.rs

3. **Process Management**
   - Process creation and scheduling
   - Context switching concepts
   - See: kernel/src/process.rs

4. **Security**
   - Isolation levels
   - Memory encryption
   - Access control
   - See: kernel/src/security.rs

### Recommended Reading
- "OSDEV Wiki" - Bare metal OS development
- "Intel 64 Architecture Manual" - x86_64 ISA
- "Tanenbaum's Modern Operating Systems" - OS concepts
- "Silberschatz et al. - Operating System Concepts" - General OS theory

---

## 📊 Quick Reference

### Build Commands
| Command | Purpose |
|---------|---------|
| `make build` | Build all components |
| `make test` | Run tests |
| `make clean` | Remove artifacts |
| `make fmt` | Format code |
| `make doc` | Generate docs |

### Makefiles Targets
| Target | Purpose |
|--------|---------|
| `make help` | Show all targets |
| `make kernel` | Build kernel |
| `make drivers` | Build drivers |
| `make utilities` | Build utilities |
| `make ui` | Build UI |

### System Specifications
- Architecture: x86_64 64-bit
- Page size: 4 KiB
- Max processes: 256
- Heap: 100 MiB default
- Graphics: 1024x768

---

## 🚀 Next Steps

1. **Explore the Code**
   - Start with kernel/src/main.rs
   - Read the comments and documentation

2. **Run Tests**
   - `make test` to validate everything

3. **Boot the OS**
   - `./boot.sh` to see it in action

4. **Read Documentation**
   - ARCHITECTURE.md for technical details
   - PROJECT_STATUS.md for current state

5. **Start Contributing**
   - See CONTRIBUTING.md for guidelines
   - Check CHANGELOG.md Phase 2 for ideas

---

## ✅ Success Checklist

After completing this guide, you should:
- [ ] Clone the repository successfully
- [ ] Build all components without errors
- [ ] Run tests and see them pass
- [ ] Boot the OS with boot.sh
- [ ] Understand the project structure
- [ ] Know where to find documentation

---

## 📝 License

RealTek-Fusion-OS is licensed under the MIT License. See [LICENSE](LICENSE) for details.

---

**Happy coding!** 🎉

For questions or issues, please refer to [CONTRIBUTING.md](CONTRIBUTING.md) or open a GitHub issue.
