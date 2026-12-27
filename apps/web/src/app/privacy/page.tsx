import type { Metadata } from 'next';
import Link from 'next/link';
import ConsentSettingsButton from '@/components/ConsentSettingsButton';

export const metadata: Metadata = {
  title: 'Confidentialité et cookies — NouvellesDuPays',
  description: 'Quelles données NouvellesDuPays collecte, pourquoi, et comment gérer votre consentement.',
  alternates: { canonical: '/privacy' },
};

// NOTE FOR THE OPERATOR: this page describes what the code actually does.
// It is not legal advice -- have it reviewed (controller identity, contact
// address, retention periods, lawful bases) before running paid campaigns.
export default function PrivacyPage() {
  return (
    <main className="min-h-screen px-4 sm:px-6 py-10">
      <article className="max-w-2xl mx-auto text-sm leading-relaxed text-neutral-300 space-y-5">
        <Link href="/" className="text-neutral-400 hover:text-neutral-200">← Retour</Link>
        <h1 className="text-2xl font-bold text-neutral-100">Confidentialité et cookies</h1>

        <section className="space-y-2">
          <h2 className="text-lg font-semibold text-neutral-100">Responsable</h2>
          <p>
            LIVBIKO LIMITED est responsable du site nouvellesdupays.com, de l’application NouvellesDuPays et des données
            décrites sur cette page. Pour nous écrire :{' '}
            <a href="mailto:contact@nouvellesdupays.com" className="underline">contact@nouvellesdupays.com</a>
            {' '}ou la <Link href="/contact" className="underline">page contact</Link>.
          </p>
        </section>

        <section className="space-y-2">
          <h2 className="text-lg font-semibold text-neutral-100">Votre choix</h2>
          <p>
            Aucune mesure d’audience ni aucun pixel publicitaire n’est activé avant votre choix dans le bandeau de
            consentement. Vous pouvez modifier ce choix à tout moment :
          </p>
          <ConsentSettingsButton />
        </section>

        <section className="space-y-2">
          <h2 className="text-lg font-semibold text-neutral-100">Mesure d’audience (si vous l’acceptez)</h2>
          <ul className="list-disc pl-5 space-y-1">
            <li>Un identifiant aléatoire de visiteur et de session, stocké dans votre navigateur (localStorage).</li>
            <li>Les pages vues, les clics sur des articles ou vidéos, le démarrage et la fin d’une inscription.</li>
            <li>La provenance de la visite : paramètres de campagne (utm_*), identifiant de clic Facebook (fbclid), page d’arrivée et site référent (sans paramètres).</li>
            <li>Le type d’appareil (mobile, tablette, ordinateur). Votre adresse IP et votre navigateur exact ne sont <strong>pas</strong> enregistrés.</li>
          </ul>
          <p>Ces données sont hébergées par NouvellesDuPays et servent uniquement à mesurer et améliorer le site.</p>
        </section>

        <section className="space-y-2">
          <h2 className="text-lg font-semibold text-neutral-100">Publicité Meta (si vous l’acceptez)</h2>
          <p>
            Le Meta Pixel (Facebook/Instagram) et l’API Conversions de Meta nous permettent de savoir si nos publicités
            amènent des visites et des inscriptions. Dans ce cas, Meta reçoit l’événement (par ex. « inscription »), votre
            adresse IP et votre navigateur au moment de l’événement, l’identifiant de clic publicitaire et, pour une
            inscription, votre email <em>haché</em> (jamais en clair). Meta traite ces données selon sa propre politique.
          </p>
        </section>

        <section className="space-y-2">
          <h2 className="text-lg font-semibold text-neutral-100">Formulaires</h2>
          <p>
            Lorsque vous vous inscrivez, soumettez un média ou une vidéo, ou nous contactez, nous conservons les
            informations saisies (dont votre email) pour traiter votre demande. Votre email n’est jamais affiché
            publiquement ni revendu. Pour toute demande d’accès, de rectification ou de suppression, utilisez la{' '}
            <Link href="/contact" className="underline">page contact</Link>.
          </p>
        </section>

        <section className="space-y-2">
          <h2 className="text-lg font-semibold text-neutral-100">Autres services</h2>
          <p>
            Les vidéos YouTube ne sont chargées qu’au clic, via youtube-nocookie.com. Pour vous proposer votre pays au
            premier chargement du globe, le site interroge un service de géolocalisation par IP (ipapi.co).
          </p>
        </section>

        <section id="application" className="space-y-2">
          <h2 className="text-lg font-semibold text-neutral-100">Application mobile (Android et iPhone)</h2>
          <p>
            L’application ne demande aucun compte et ne contient ni publicité, ni mesure d’audience, ni pixel. Elle ne
            demande pas l’accès à votre position, à vos contacts, à vos photos ou à votre micro.
          </p>
          <ul className="list-disc pl-5 space-y-1">
            <li>Votre pays, votre langue, vos articles enregistrés et les dernières listes consultées sont gardés sur votre téléphone. Désinstaller l’application les efface.</li>
            <li>Au premier lancement, le pays proposé vient de la région réglée sur votre téléphone, pas de votre position.</li>
            <li>Pour afficher les actualités, l’application demande à nos serveurs celles du pays que vous consultez. Comme pour tout service en ligne, ils reçoivent votre adresse IP, qui peut figurer dans leurs journaux techniques. Les plus anciens sont effacés automatiquement, en général après une dizaine de jours.</li>
            <li>Les drapeaux (flagcdn.com), les photos des articles (sites des médias) et les images des vidéos (YouTube) sont chargés depuis ces services, qui reçoivent aussi votre adresse IP.</li>
            <li>Les articles, les vidéos et les pages de notre site s’ouvrent dans votre navigateur ou dans l’application YouTube, avec leurs propres règles de confidentialité.</li>
          </ul>
        </section>

        <section id="app" lang="en" className="space-y-2">
          <h2 className="text-lg font-semibold text-neutral-100">Mobile app (Android and iPhone)</h2>
          <p>
            The app needs no account and contains no advertising, analytics or tracking pixel. It does not ask for access
            to your location, contacts, photos or microphone.
          </p>
          <ul className="list-disc pl-5 space-y-1">
            <li>Your country, language, saved articles and the last lists you viewed are kept on your phone. Uninstalling the app erases them.</li>
            <li>On first launch, the suggested country comes from the region set on your phone, not from your location.</li>
            <li>To show the news, the app asks our servers for the country you are viewing. As with any online service, they receive your IP address, which may appear in their technical logs. The oldest logs are erased automatically, usually after about ten days.</li>
            <li>Flags (flagcdn.com), article photos (the outlets’ websites) and video pictures (YouTube) are loaded from those services, which also receive your IP address.</li>
            <li>Articles, videos and pages of our website open in your browser or the YouTube app, under their own privacy rules.</li>
          </ul>
          <p>
            LIVBIKO LIMITED is responsible for the app and for this data. For any request about your data, write to{' '}
            <a href="mailto:contact@nouvellesdupays.com" className="underline">contact@nouvellesdupays.com</a>
            {' '}or use the <Link href="/contact" className="underline">contact page</Link>.
          </p>
        </section>
      </article>
    </main>
  );
}
