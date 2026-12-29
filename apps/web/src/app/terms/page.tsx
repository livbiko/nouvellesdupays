import type { Metadata } from 'next';
import Link from 'next/link';

export const metadata: Metadata = {
  title: 'Conditions d’utilisation — NouvellesDuPays',
  description: 'Les règles d’utilisation du site et de l’application NouvellesDuPays. Terms of Service in French and English.',
  alternates: { canonical: '/terms' },
};

interface Section { title: string; body: string[] }

const FR: Section[] = [
  { title: '1. Qui nous sommes', body: ['NouvellesDuPays est édité par LIVBIKO LIMITED, société immatriculée en Angleterre et au pays de Galles sous le numéro 15146574 (6 Chichester Wharf, Erith, DA8 1SF, Royaume-Uni). « Nous » désigne cette société.'] },
  { title: '2. Le service', body: [
    'NouvellesDuPays rassemble, pays par pays, des titres, des extraits et des liens d’articles publiés par des médias, ainsi que des vidéos et des pages publiques de créateurs. Pour lire un article complet, vous ouvrez le site du média qui l’a publié.',
    'Le service est gratuit. Il peut changer, être interrompu ou contenir des erreurs : nous ne garantissons pas qu’il soit toujours disponible ou complet.',
  ] },
  { title: '3. Les contenus des médias', body: [
    'Les articles, vidéos, images, noms et logos appartiennent à leurs auteurs et aux médias concernés. Leur présence ici ne signifie ni un partenariat, ni que nous partageons leurs opinions.',
    'Chaque média est responsable de ce qu’il publie. Vérifiez une information importante à la source.',
    'Les sites et services extérieurs, comme YouTube et Facebook, ont leurs propres conditions.',
  ] },
  { title: '4. Demander une correction ou un retrait', body: ['Si un contenu vous appartient, vous concerne ou vous semble illégal ou inexact, écrivez à contact@nouvellesdupays.com avec le lien de la page et la raison de votre demande. Nous l’examinerons et retirerons le contenu si la demande est fondée. Un média peut aussi demander à ne plus apparaître.'] },
  { title: '5. Proposer un média, une chaîne ou une vidéo', body: [
    'En envoyant une proposition, vous confirmez que vous avez le droit de la faire et que vos informations sont exactes. Vous nous autorisez, gratuitement, à afficher le titre, un extrait ou une description, l’image et le lien du contenu proposé. Vous gardez tous vos droits et pouvez demander le retrait à tout moment.',
    'Nous choisissons ce que nous publions et pouvons refuser ou retirer une proposition.',
  ] },
  { title: '6. Ce qui est interdit', body: ['Il est interdit de proposer des contenus illégaux, haineux, trompeurs ou qui portent atteinte aux droits d’autrui, de se faire passer pour un média ou une autre personne, de perturber le service, ou de copier massivement ses contenus de façon automatisée sans notre accord écrit.'] },
  { title: '7. Données personnelles', body: ['La page « Confidentialité et cookies » explique quelles données nous utilisons et pourquoi.'] },
  { title: '8. Responsabilité', body: [
    'Nous apportons un soin raisonnable au service, mais nous ne sommes pas responsables des contenus publiés par les médias ni des sites extérieurs.',
    'Rien dans ces conditions ne limite une responsabilité que la loi interdit de limiter.',
  ] },
  { title: '9. Modification des conditions', body: ['Nous pouvons modifier ces conditions. La nouvelle version est publiée sur cette page avec sa date.'] },
  { title: '10. Droit applicable', body: ['Ces conditions sont soumises au droit de l’Angleterre et du pays de Galles. Si vous êtes un consommateur, vous gardez les droits que la loi de votre pays vous accorde et pouvez y saisir les tribunaux compétents.'] },
  { title: '11. Nous contacter', body: ['Pour toute question ou réclamation : contact@nouvellesdupays.com.'] },
];

const EN: Section[] = [
  { title: '1. Who we are', body: ['NouvellesDuPays is published by LIVBIKO LIMITED, a company registered in England and Wales under number 15146574 (6 Chichester Wharf, Erith, DA8 1SF, United Kingdom). “We” and “us” mean this company.'] },
  { title: '2. The service', body: [
    'NouvellesDuPays gathers, country by country, headlines, excerpts and links to articles published by news outlets, along with creators’ videos and public pages. To read a full article, you open the website of the outlet that published it.',
    'The service is free. It may change, be interrupted or contain errors: we do not guarantee that it is always available or complete.',
  ] },
  { title: '3. Content from the media', body: [
    'Articles, videos, images, names and logos belong to their authors and the outlets concerned. Their presence here does not mean a partnership, or that we share their opinions.',
    'Each outlet is responsible for what it publishes. Check important information at the source.',
    'External websites and services, such as YouTube and Facebook, have their own terms.',
  ] },
  { title: '4. Asking for a correction or removal', body: ['If content belongs to you, is about you, or seems illegal or inaccurate, write to contact@nouvellesdupays.com with the page link and the reason for your request. We will review it and remove the content if the request is justified. An outlet can also ask to stop appearing.'] },
  { title: '5. Suggesting an outlet, a channel or a video', body: [
    'By sending a suggestion, you confirm that you have the right to do so and that your information is accurate. You allow us, free of charge, to show the title, an excerpt or description, the image and the link of the suggested content. You keep all your rights and can ask for removal at any time.',
    'We choose what we publish and may refuse or remove a suggestion.',
  ] },
  { title: '6. What is not allowed', body: ['You must not suggest content that is illegal, hateful, misleading or that infringes other people’s rights, impersonate an outlet or another person, disrupt the service, or copy its content in bulk by automated means without our written agreement.'] },
  { title: '7. Personal data', body: ['The “Confidentialité et cookies” page (in French) explains which data we use and why.'] },
  { title: '8. Liability', body: [
    'We run the service with reasonable care, but we are not responsible for content published by the outlets or for external websites.',
    'Nothing in these terms limits a liability that the law does not allow us to limit.',
  ] },
  { title: '9. Changes to these terms', body: ['We may change these terms. The new version is published on this page with its date.'] },
  { title: '10. Governing law', body: ['These terms are governed by the law of England and Wales. If you are a consumer, you keep the rights that the law of your country gives you and can bring a claim in the competent courts there.'] },
  { title: '11. Contact us', body: ['For any question or complaint: contact@nouvellesdupays.com.'] },
];

function Terms({ sections }: { sections: Section[] }) {
  return sections.map((s) => (
    <section key={s.title} className="space-y-2">
      <h3 className="text-lg font-semibold text-neutral-100">{s.title}</h3>
      {s.body.map((p) => <p key={p}>{p}</p>)}
    </section>
  ));
}

export default function TermsPage() {
  return (
    <main className="min-h-screen px-4 sm:px-6 py-10">
      <article className="max-w-2xl mx-auto text-sm leading-relaxed text-neutral-300 space-y-5">
        <Link href="/" className="text-neutral-400 hover:text-neutral-200">← Retour</Link>
        <h1 className="text-2xl font-bold text-neutral-100">Conditions d’utilisation</h1>
        <p className="text-neutral-400">
          Dernière mise à jour : décembre 2026 · <a href="#english" className="underline">Read in English</a>
        </p>
        <p>En utilisant le site ou l’application NouvellesDuPays, vous acceptez ces conditions. Voir aussi : <Link href="/privacy" className="underline">Confidentialité et cookies</Link>.</p>
        <Terms sections={FR} />
        <div id="english" lang="en" className="space-y-5 border-t border-neutral-800 pt-8">
          <h2 className="text-2xl font-bold text-neutral-100">Terms of Service</h2>
          <p className="text-neutral-400">Last updated: December 2026</p>
          <p>By using the NouvellesDuPays website or app, you accept these terms. See also: <Link href="/privacy" className="underline">Privacy and cookies (in French)</Link>.</p>
          <Terms sections={EN} />
        </div>
      </article>
    </main>
  );
}
