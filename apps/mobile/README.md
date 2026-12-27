# NouvellesDuPays mobile app

Expo (React Native) app for Android and iOS. It reads the public API of nouvellesdupays.com; there is no account, no
analytics, and the reader's country, language and saved articles stay on the phone.

- `npm install`, then `npx expo start --android` to run it in Expo Go.
- `npm test` and `npm run typecheck` before committing.
- Screens are in `src/app`, shared code in `src/lib` and `src/components`. Texts (French and English) are in `src/lib/i18n.ts`.
- Not an npm workspace of the root package, like `apps/web`: it has its own `package-lock.json`.
- The globe (`src/components/Globe.tsx`, `src/lib/globe.ts`) draws `src/lib/world.json`, and the lighter `worldCoarse.json`
  while it turns. Both come from world-atlas 2 `countries-110m` (Natural Earth, public domain), with ISO codes added.
