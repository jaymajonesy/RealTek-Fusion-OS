# Contributing to RealTek-Fusion-OS

We welcome contributions! This guide will help you get started.

## Code of Conduct

- Be respectful and inclusive
- Focus on the code, not the person
- Help others learn and grow
- Report inappropriate behavior to maintainers

## Getting Started

1. **Fork** the repository
2. **Clone** your fork locally
3. **Create** a feature branch
4. **Make** your changes
5. **Test** your changes
6. **Commit** with clear messages
7. **Push** to your fork
8. **Create** a Pull Request

## Development Setup

```bash
# Clone your fork
git clone https://github.com/your-username/RealTek-Fusion-OS-main.git
cd RealTek-Fusion-OS-main

# Add upstream remote
git remote add upstream https://github.com/original/RealTek-Fusion-OS-main.git

# Create feature branch
git checkout -b feature/your-feature-name
```

## Coding Standards

### Rust Code
- Follow [Rust naming conventions](https://rust-lang.github.io/api-guidelines/)
- Use `cargo fmt` before committing
- Run `cargo clippy` and fix warnings
- Add documentation comments for public APIs
- Write tests for new functionality

```rust
/// Allocates memory with the specified size
/// 
/// # Arguments
/// * `size` - Number of bytes to allocate
///
/// # Returns
/// * `Ok(ptr)` - Pointer to allocated memory
/// * `Err(msg)` - Error message if allocation fails
pub fn allocate(&mut self, size: usize) -> Result<*mut u8, &'static str> {
    // Implementation
}
```

### Python Code
- Follow [PEP 8](https://www.python.org/dev/peps/pep-0008/)
- Use type hints for function parameters and returns
- Add docstrings to all classes and functions
- Keep functions focused and modular

```python
def process_task(self, task_type: TaskType, description: str) -> str:
    """
    Process an automation task.
    
    Args:
        task_type: Type of task to execute
        description: Task description
        
    Returns:
        Task ID for tracking progress
    """
```

### Documentation
- Use clear, concise language
- Include code examples where helpful
- Update README.md for major features
- Document breaking changes

## Commit Messages

Write clear commit messages following this format:

```
Type: Brief description (50 chars max)

Detailed explanation of the change (72 chars per line).
Explain what and why, not how.

- Bullet points for multiple changes
- Reference issues with #123
```

**Type** should be one of:
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation only
- `style`: Code style changes (formatting)
- `refactor`: Code refactoring
- `perf`: Performance improvements
- `test`: Adding or updating tests
- `chore`: Build, dependency, or tool changes

Examples:
```
feat: Add interrupt controller (PIC/APIC) support

Implement programmable interrupt controller support for x86_64
architecture. Adds IRQ routing and priority management.

Fixes #42
```

```
fix: Correct memory allocator page alignment

The memory allocator was not properly aligning allocations to
page boundaries, causing memory corruption. Now uses proper
alignment checks before allocation.

Fixes #89
```

## Testing

### Run Tests Before Committing

```bash
# Format code
cargo fmt --all
make fmt

# Check code
cargo clippy --all
make check

# Run tests
make test
make test-python

# Check documentation
make doc
```

### Writing Tests

For Rust components:
```rust
#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_memory_allocation() {
        let mut mgr = MemoryManager::new();
        mgr.initialize();
        
        let ptr = mgr.allocate(4096);
        assert!(!ptr.is_null(), "Allocation failed");
        
        mgr.deallocate(ptr, 4096);
    }
}
```

For Python components:
```python
import unittest

class TestKashCore(unittest.TestCase):
    def setUp(self):
        self.kash = KashCore()
        self.kash.initialize()
    
    def test_task_creation(self):
        task_id = self.kash.process_task(
            TaskType.SYSTEM_OPTIMIZATION,
            "Test task"
        )
        self.assertIsNotNone(task_id)
```

## Pull Request Process

1. **Update branch** with latest main:
   ```bash
   git fetch upstream
   git rebase upstream/main
   ```

2. **Write clear PR description**:
   - What problem does this solve?
   - How does it solve it?
   - Are there any breaking changes?
   - Any new dependencies?

3. **Link related issues**: Reference with `Fixes #123`

4. **Request review** from maintainers

5. **Address feedback** promptly

6. **Squash commits** if requested:
   ```bash
   git rebase -i upstream/main
   ```

## Areas for Contribution

### High Priority
- [ ] Interrupt controller (PIC/APIC) implementation
- [ ] Timer and clock management
- [ ] Disk driver integration
- [ ] Filesystem implementation (FAT32/ext4)
- [ ] System call interface

### Medium Priority
- [ ] Network stack
- [ ] GUI framebuffer improvements
- [ ] Performance optimizations
- [ ] Security auditing
- [ ] Documentation improvements

### Good for Beginners
- [ ] Add unit tests
- [ ] Improve documentation
- [ ] Fix typos and formatting
- [ ] Add code comments
- [ ] Create examples

## Code Review

We review all contributions for:
- **Correctness**: Does it solve the problem?
- **Quality**: Is the code well-written?
- **Safety**: Are there security issues?
- **Performance**: Does it meet performance targets?
- **Tests**: Are tests comprehensive?
- **Documentation**: Is it well-documented?

## Licensing

By contributing, you agree that your contributions will be licensed under the same license as the project (MIT).

## Build & Test Locally

Before submitting a PR, ensure:

```bash
# All components build
make build

# All tests pass
make test
make test-python

# Code is formatted
make fmt

# No warnings
make check
```

## Performance Considerations

When contributing, consider:
- Memory usage and allocation patterns
- CPU efficiency and context switching
- I/O performance for drivers
- Startup time and boot speed
- Power consumption

## Security Guidelines

- Never commit secrets (API keys, passwords)
- Use safe Rust features (no `unsafe` unless necessary)
- Validate all inputs
- Sanitize error messages
- Follow security best practices

## Documentation Standards

### Code Comments
- Explain WHY, not WHAT
- Use `///` for public API docs
- Include examples for complex functions

### README Sections
- Features and capabilities
- Quick start guide
- Installation instructions
- Usage examples
- Configuration options
- Troubleshooting guide
- Contributing instructions

## Release Process

Releases are tagged with semantic versioning: `v0.1.0`

Changelog should include:
- New features
- Bug fixes
- Breaking changes
- Deprecations

## Questions?

- Open a **discussion** on GitHub
- Ask in **issues** for clarification
- Comment on **PRs** for feedback
- Check existing **documentation**

## Recognition

Contributors will be:
- Listed in CONTRIBUTORS.md
- Credited in release notes
- Acknowledged in documentation

Thank you for contributing to RealTek-Fusion-OS! 🎉

---

**Happy contributing!** 🚀
