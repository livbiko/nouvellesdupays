import type { NextConfig } from "next";

// Security headers on every page (HSTS is already set by the ingress).
// CSP history: 2026-12-03 only framing/plugins/<base>/form-target rules were enforced, plus a Report-Only trial of a
// full source allow-list. 2026-12-25 review of the trial's reports (apps/api/src/cspReport.js) found exactly one
// violation - the home-page live TV fetching HLS segments from its stream CDN (e.g. rt-glb.rttv.com) - so the trial
// list is now ENFORCED with connect-src/media-src widened to any https: origin. Stream hosts come from the database
// (many CDNs, added over time), so a host list would break each new channel. media-src needs https: because Safari
// plays HLS natively (VideoSequence.tsx sets video.src to the stream URL) instead of going through hls.js + blob:.
const SECURITY_HEADERS = [
  { key: "X-Frame-Options", value: "SAMEORIGIN" },
  { key: "X-Content-Type-Options", value: "nosniff" },
  { key: "Referrer-Policy", value: "strict-origin-when-cross-origin" },
  // The site asks for none of these (the visitor's country comes from an IP lookup, not the browser's location).
  { key: "Permissions-Policy", value: "camera=(), microphone=(), geolocation=(), payment=(), usb=()" },
  // Violations are still reported to /api/csp-report and logged as "csp-violation"; read them with
  // `kubectl -n nouvellesdupays logs -l app=nouvellesdupays-api --tail=-1 | grep csp-violation` (logs reset on each
  // nightly rollout). 'unsafe-inline' for scripts: Next.js inline bootstrap scripts (no nonces yet); it still limits
  // script hosts.
  {
    key: "Content-Security-Policy",
    value: [
      "default-src 'self'",
      "script-src 'self' 'unsafe-inline' https://www.youtube.com https://s.ytimg.com https://connect.facebook.net",
      "style-src 'self' 'unsafe-inline'",
      "img-src 'self' data: blob: https:",
      "font-src 'self' data:",
      "connect-src 'self' https:",
      "media-src 'self' blob: https:",
      "frame-src https://www.youtube.com https://www.youtube-nocookie.com https://www.facebook.com",
      "worker-src 'self' blob:",
      "object-src 'none'",
      "base-uri 'self'",
      "frame-ancestors 'self'",
      "form-action 'self'",
      "report-uri /api/csp-report",
    ].join("; "),
  },
];

const nextConfig: NextConfig = {
  output: "standalone",
  poweredByHeader: false,
  async headers() {
    return [{ source: "/:path*", headers: SECURITY_HEADERS }];
  },
  images: {
    remotePatterns: [
      { protocol: "https", hostname: "flagcdn.com" },
    ],
  },
  turbopack: {
    // apps/web is deliberately its own standalone project (own lockfile),
    // not part of the root npm workspace -- see the Dockerfile/README for why.
    // Without this, Next.js gets confused by the root repo's separate lockfile.
    root: __dirname,
  },
};

export default nextConfig;
