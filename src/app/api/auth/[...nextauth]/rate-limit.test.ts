import { beforeEach, describe, expect, it, vi } from "vitest";
import { NextRequest } from "next/server";

vi.mock("next-auth", () => ({ default: () => vi.fn(async () => new Response("{}")) }));
vi.mock("@/lib/auth", () => ({ authOptions: {} }));

import { GET, POST } from "./route";

const request = (path: string, method: string, ip: string) =>
  new NextRequest(`http://localhost${path}`, { method, headers: { "x-forwarded-for": ip } });

async function statuses(handler: typeof GET, path: string, method: string, ip: string, times: number) {
  const out: number[] = [];
  for (let i = 0; i < times; i++) out.push((await handler(request(path, method, ip))).status);
  return out;
}

describe("auth rate limits", () => {
  beforeEach(() => vi.clearAllMocks());

  it("lets a visitor load many pages in a minute", async () => {
    const result = await statuses(GET, "/api/auth/session", "GET", "10.0.0.1", 60);
    expect(result.every((s) => s === 200)).toBe(true);
  });

  it("still blocks repeated sign-in attempts", async () => {
    const result = await statuses(POST, "/api/auth/callback/credentials", "POST", "10.0.0.2", 11);
    expect(result.slice(0, 10).every((s) => s === 200)).toBe(true);
    expect(result[10]).toBe(429);
  });
});
