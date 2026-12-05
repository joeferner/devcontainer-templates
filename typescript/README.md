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
