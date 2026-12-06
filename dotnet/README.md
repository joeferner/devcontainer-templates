
# Create New Project

```
dotnet new console --name test-cli --output .
# Delete test-dotnet.sln
```

# Run

```
dotnet run
```

# Build

```
dotnet build --self-contained
# ./bin/Debug/net9.0/linux-x64/test-cli
```

# Docker Compose Services

Before the dev container starts, `.devcontainer/initialize.sh` creates a Docker
network on the host named `<folder>-dev`, and the dev container joins it. Put
compose services on the same network to reach them from inside the container by
service name (e.g. `postgres:5432`) without publishing a port:

```yaml
services:
  postgres:
    image: postgres:17
    # optional: expose to host-side tools, bound to localhost only
    ports:
      - '127.0.0.1:${PORT:-5432}:5432'

networks:
  default:
    name: <folder>-dev
    external: true
```
