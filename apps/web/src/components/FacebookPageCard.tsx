import Link from 'next/link';
import { countryName, translator, type Locale } from '@/i18n';
import type { FacebookPage } from '@/lib/types';

// 2026-12-02: one media's Facebook page on /facebook, in the look of the /youtube channel card (DirectoryCard). No
// numbers: nothing is read from Facebook. The link was found on the media's own website; the card says so unless our
// team verified it. "Fiche du média" goes to its /source page.
export default function FacebookPageCard({ p, locale = 'fr', className = '' }: { p: FacebookPage; locale?: Locale; className?: string }) {
  const { t } = translator(locale);
  const handle = p.url.replace(/^https:\/\/(www\.facebook\.com|fb\.watch)\//, '').replace(/\/$/, '');
  return (
    <li className={`flex h-full flex-col gap-3 rounded-xl border border-neutral-800 bg-neutral-900 p-4 transition-colors hover:border-neutral-600 ${className}`}>
      <div className="flex items-start gap-3">
        <span aria-hidden="true" className="flex h-11 w-11 flex-shrink-0 items-center justify-center rounded-full bg-[#1877f2]/15 text-lg font-bold text-[#4a90e2]">
          {p.name.charAt(0).toUpperCase()}
        </span>
        <div className="min-w-0 flex-1">
          {p.source_path
            ? <Link href={p.source_path} className="block truncate text-sm font-semibold leading-tight hover:text-orange-400">{p.name}</Link>
            : <span className="block truncate text-sm font-semibold leading-tight">{p.name}</span>}
          <span className="mt-0.5 block truncate text-xs text-neutral-400">
            {p.flag_url && <img src={p.flag_url} alt="" width={14} height={10} loading="lazy" className="me-1 inline align-baseline" />}
            {p.country_iso ? countryName(locale, p.country_iso, p.country_name) : p.country_name}
          </span>
        </div>
      </div>
      <p className="truncate text-xs text-neutral-500" dir="ltr">facebook.com/{handle}</p>
      {p.verification !== 'verified' && <p className="text-[11px] leading-snug text-neutral-500">{t('facebook.pages.unverified')}</p>}
      <div className="mt-auto flex items-center justify-between gap-2 border-t border-neutral-800 pt-2 text-xs">
        {p.source_path ? <Link href={p.source_path} className="text-neutral-300 hover:text-white">{t('facebook.pages.source')}</Link> : <span />}
        {/* A plain link: TrackedChannelLink fires YouTubeClick, which the analytics count as outbound YouTube. */}
        <a href={p.url} target="_blank" rel="noopener noreferrer nofollow" className="flex-shrink-0 font-medium text-orange-400 hover:text-orange-300">
          {t('facebook.pages.open')}
        </a>
      </div>
    </li>
  );
}
