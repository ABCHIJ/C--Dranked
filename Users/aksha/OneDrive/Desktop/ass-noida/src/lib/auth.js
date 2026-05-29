import crypto from "crypto";
import { cookies } from "next/headers";

const COOKIE_NAME = "ass_admin_session";
const MAX_AGE = 60 * 60 * 8; // 8 hours

function secret() {
  return process.env.ADMIN_SESSION_SECRET || "dev-insecure-secret";
}

// Create a signed token: base64(payload).hmac
export function createSessionToken() {
  const payload = JSON.stringify({ role: "admin", iat: Date.now() });
  const data = Buffer.from(payload).toString("base64url");
  const sig = crypto.createHmac("sha256", secret()).update(data).digest("base64url");
  return `${data}.${sig}`;
}

export function verifySessionToken(token) {
  if (!token || !token.includes(".")) return false;
  const [data, sig] = token.split(".");
  const expected = crypto.createHmac("sha256", secret()).update(data).digest("base64url");
  try {
    const ok = crypto.timingSafeEqual(Buffer.from(sig), Buffer.from(expected));
    if (!ok) return false;
    const payload = JSON.parse(Buffer.from(data, "base64url").toString());
    return Date.now() - payload.iat < MAX_AGE * 1000;
  } catch {
    return false;
  }
}

export function isValidPassword(input) {
  const expected = process.env.ADMIN_PASSWORD || "";
  if (!expected || !input) return false;
  const a = Buffer.from(String(input));
  const b = Buffer.from(expected);
  if (a.length !== b.length) return false;
  return crypto.timingSafeEqual(a, b);
}

export function setSessionCookie() {
  cookies().set(COOKIE_NAME, createSessionToken(), {
    httpOnly: true,
    secure: process.env.NODE_ENV === "production",
    sameSite: "lax",
    path: "/",
    maxAge: MAX_AGE,
  });
}

export function clearSessionCookie() {
  cookies().set(COOKIE_NAME, "", { path: "/", maxAge: 0 });
}

export function isAuthenticated() {
  const token = cookies().get(COOKIE_NAME)?.value;
  return verifySessionToken(token);
}

export { COOKIE_NAME };
