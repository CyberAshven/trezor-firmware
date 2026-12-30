import { fileURLToPath } from 'node:url';
const p = f => fileURLToPath(new URL(f, import.meta.url));
// Suite uses jest: map its hoisted module mocks to vitest
const jestMock = { name: 'jest-mock', enforce: 'pre', transform(code, id) {
  if (!id.endsWith('.test.ts')) return;
  return code.replace('require(`./__fixtures__/${p}`)', '(import.meta as any).glob("./__fixtures__/*.ts", { eager: true })[`./__fixtures__/${p}.ts`]'.replace('(import.meta as any)', 'import.meta')).replace(/jest\.mock\(([^,]+), \(\) =>/g, 'vi.mock($1, async () =>')
    .replace(/jest\.requireActual\(/g, 'await vi.importActual(').replace(/jest\.(fn|spyOn|clearAllMocks|resetAllMocks)\b/g, 'vi.$1');
} };
export default {
  plugins: [jestMock],
  root: p('.'),
  resolve: { alias: {
    '@trezor/utils': p('./utils-index.ts'),
    '@trezor/network-module-suite-common-types': p('./types-stub.ts'),
  } },
  test: { globals: true, setupFiles: [p('./setup.ts')], include: ['suite/**/*.test.ts'], cache: false },
};
