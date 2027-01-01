# Django Boilerplate

A reusable Django project template powered by [Cookiecutter](https://cookiecutter.readthedocs.io/).

This repository provides a standardized Django development environment with automated testing, linting, formatting, containerization, and security scanning.

For more documentation on commands, go to the directory: [{{ cookiecutter.project_slug }}/README.md](https://github.com/rosecakebyte/boilerplate-django/blob/master/%7B%7B%20cookiecutter.project_slug%20%7D%7D/README.md)

## Prerequisites

Make sure you have the following installed:

- Python 3.12+
- [uv](https://docs.astral.sh/uv/)
- Git
- Docker (optional)
- [Cookiecutter](https://cookiecutter.readthedocs.io/)

## Installation

Install Cookiecutter:

```bash
pipx install cookiecutter
```

Alternatively, use uv:

```bash
uv tool install cookiecutter
```

## Generate a Django Project

Generate a new project directly from this GitHub repository:

```bash
cookiecutter https://github.com/rosecakebyte/boilerplate-django.git
```

Cookiecutter will prompt you to configure your project.

### Configuration Options

| Variable | Description | Default |
|---|---|---|
| `project_name` | Name of your Django project | My Django Project |
| `project_slug` | Project directory name | my_django_project |
| `author_name` | Project author's name | Your Name |
| `description` | Project description | A Django application |
| `python_version` | Python version | 3.12 |

Enter your preferred values when prompted.

## Project Setup

Navigate into your newly generated project:

```bash
cd my_django_project
```

Install dependencies:

```bash
uv sync
```

Run Django system checks:

```bash
uv run python manage.py check
```

Run database migrations:

```bash
uv run python manage.py migrate
```

Start the development server:

```bash
uv run python manage.py runserver
```

## Development Commands

This boilerplate includes a Makefile for common development tasks.

| Command | Description |
|---|---|
| `make install` | Install dependencies |
| `make test` | Run automated tests |
| `make lint` | Run Ruff linting |
| `make format` | Format Python files |
| `make sbom` | Generate a software bill of materials |
| `make security` | Scan for vulnerabilities with Grype |

## Security

The template supports software supply chain security tools:

- **Syft:** Generates a Software Bill of Materials (SBOM).
- **Grype:** Scans project dependencies and packages for known vulnerabilities.

## Project Structure

```text
my_django_project/
├── config/
├── core/
├── tests/
├── .github/
├── hooks/
├── manage.py
├── pyproject.toml
├── uv.lock
├── Makefile
├── Dockerfile
└── README.md
```

## License

See [LICENSE](LICENSE) for licensing information.
