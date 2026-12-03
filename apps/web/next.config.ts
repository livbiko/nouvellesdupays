import type { NextConfig } from "next";

// 2026-12-03: security headers on every page (HSTS is already set by the ingress). The CSP only carries the rules that
// cannot break the site's third-party content - framing, plugins, <base>, form targets; it deliberately does not limit
// script/img/media/connect sources: pages embed YouTube and Facebook players, HLS streams from several CDNs and article
// images from hundreds of publishers, so a source allow-list needs a Report-Only trial first.
const SECURITY_HEADERS = [
  {
    key: "Content-Security-Policy",
    value: "frame-ancestors 'self'; base-uri 'self'; object-src 'none'; form-action 'self'",
  },
  { key: "X-Frame-Options", value: "SAMEORIGIN" },
  { key: "X-Content-Type-Options", value: "nosniff" },
  { key: "Referrer-Policy", value: "strict-origin-when-cross-origin" },
  // The site asks for none of these (the visitor's country comes from an IP lookup, not the browser's location).
  { key: "Permissions-Policy", value: "camera=(), microphone=(), geolocation=(), payment=(), usb=()" },
  // 2026-12-03: Report-Only trial of a source allow-list - blocks nothing; browsers send what it WOULD block to
  // /api/csp-report (apps/api/src/cspReport.js; read with `kubectl logs deploy/nouvellesdupays-api | grep
  // csp-violation`). After a few days of reports, the sources really used go into the enforced policy above.
  // 'unsafe-inline' for scripts: Next.js inline bootstrap scripts (no nonces yet); it still limits script hosts.
  {
    key: "Content-Security-Policy-Report-Only",
    value: [
      "default-src 'self'",
      "script-src 'self' 'unsafe-inline' https://www.youtube.com https://s.ytimg.com https://connect.facebook.net",
      "style-src 'self' 'unsafe-inline'",
      "img-src 'self' data: blob: https:",
      "font-src 'self' data:",
      "connect-src 'self' https://ipapi.co https://www.facebook.com",
      "media-src 'self' blob:",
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
