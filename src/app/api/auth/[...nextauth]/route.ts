import { NextRequest, NextResponse } from "next/server";
import NextAuth from "next-auth";
import { authOptions } from "@/lib/auth";
import { checkRateLimit, getRateLimitKey } from "@/lib/rate-limit";

const authHandler = NextAuth(authOptions);

async function withRateLimit(request: NextRequest, ...args: unknown[]) {
  // Every page view reads the session, so GETs need far more room than sign-in attempts.
  // Sharing one budget of 10 locked visitors out after a few page views.
  const isRead = request.method === "GET";
  const rl = await checkRateLimit(
    `auth:${isRead ? "read" : "write"}:${getRateLimitKey(request)}`,
    { limit: isRead ? 120 : 10, windowSeconds: 60 },
  );
  if (!rl.success) {
    return NextResponse.json({ error: "Rate limit exceeded" }, { status: 429 });
  }
  return authHandler(request, ...args);
}

export { withRateLimit as GET, withRateLimit as POST };
