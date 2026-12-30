import { vi } from "vitest"; (globalThis as any).jest = Object.assign(vi, { requireActual: vi.importActual });
