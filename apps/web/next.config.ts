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
