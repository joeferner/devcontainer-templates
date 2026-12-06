# Create New Project

```
npm init -y
npm install --save-dev typescript@~6.0.3 @types/node@^22 vitest eslint @eslint/js typescript-eslint \
  eslint-config-prettier eslint-plugin-unused-imports prettier
# copy tsconfig.json, tsconfig.build.json, eslint.config.js, .prettierrc.json, .prettierignore
```

# Run

```
npm run build
npm start -- someone
```

# Test

```
npm test
# npm run test:watch
```

# Lint / Format

```
npm run lint
npm run format
npm run typecheck
# or all of the above plus tests
npm run pre-commit
```

# Build

```
npm run build
# ./dist/index.js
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
