# Contributing to RoastBuddy

First off, thank you for considering contributing to RoastBuddy! 🎉

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check existing issues. When creating a bug report, include:

- Clear description of the issue
- Steps to reproduce
- Expected vs actual behavior
- Your environment (OS, Python version, git version)
- Relevant logs or error messages

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues. When creating an enhancement suggestion, include:

- Clear description of the feature
- Why this enhancement would be useful
- Possible implementation approach

### Adding More Roasts and Praise Templates

We're always looking for more creative roasts and praise! To add templates:

1. Edit `src/roastbuddy/templates/roast_templates.py` or `praise_templates.py`
2. Add your templates to the appropriate category
3. Keep them witty but supportive - never mean-spirited
4. Test that they work in context

**Template Guidelines:**
- Keep them short (2-3 sentences max)
- Use emojis appropriately 
- Be funny but constructive
- Include helpful tips when roasting
- Be genuine when praising

### Pull Requests

1. Fork the repo and create your branch from `main`
2. Make your changes
3. Add tests if applicable
4. Ensure tests pass: `pytest`
5. Follow the existing code style
6. Write clear commit messages
7. Submit your PR!

## Development Setup

```bash
# Clone your fork
git clone https://github.com/yourusername/roastbuddy.git
cd roastbuddy

# Create virtual environment
python3 -m venv venv
source venv/bin/activate

# Install in development mode with dev dependencies
pip install -e ".[dev]"

# Run tests
pytest

# Run tests with coverage
pytest --cov=roastbuddy
```

## Code Style

- Follow PEP 8
- Use type hints where appropriate
- Write docstrings for functions and classes
- Keep functions focused and single-purpose
- Add comments for complex logic only

## Testing

- Write tests for new features
- Ensure all tests pass before submitting PR
- Aim for good test coverage on critical paths

## Questions?

Feel free to open an issue with your question!

## Code of Conduct

Be respectful, inclusive, and supportive. We're here to have fun and build cool stuff together!

---

**Thank you for contributing to RoastBuddy! 🔥**
