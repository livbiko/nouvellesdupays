# NouvellesDuPays mobile app

Expo (React Native) app for Android and iOS. It reads the public API of nouvellesdupays.com; there is no account, no
analytics, and the reader's country, language and saved articles stay on the phone.

- `npm install`, then `npx expo start --android` to run it in Expo Go.
- `npm test` and `npm run typecheck` before committing.
- Screens are in `src/app`, shared code in `src/lib` and `src/components`. Texts (French and English) are in `src/lib/i18n.ts`.
- Not an npm workspace of the root package, like `apps/web`: it has its own `package-lock.json`.
- The globe (`src/components/Globe.tsx`) is the website's own, react-globe.gl, run in a web view as an Expo DOM component. Keep
  its version and look in step with `apps/web/src/components/Globe.tsx`. In Expo Go it needs development mode: with `--no-dev`
  the page is only found inside a real build.
