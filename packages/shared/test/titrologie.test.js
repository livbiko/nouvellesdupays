const test = require('node:test');
const assert = require('node:assert/strict');
const { clusterArticles, significantTokens } = require('../src/titrologie');

const pair = (a, b, tags = ['independent', 'public_state']) => clusterArticles([
  { publisher_id: 1, headline: a, classification_tags: [tags[0]] },
  { publisher_id: 2, headline: b, classification_tags: [tags[1]] },
]).length;

test('the same story matches in every alphabet', () => {
  assert.equal(pair('Ouattara et Doumbouya renforcent la coopération', 'Coopération : Ouattara et Doumbouya se rencontrent'), 1);
  assert.equal(pair('الرئيس السيسي يستقبل وزير الخارجية السعودي', 'السيسي يستقبل وزير الخارجية السعودي في القاهرة'), 1);
  assert.equal(pair('Президент подписал закон о бюджете', 'Закон о бюджете подписал президент Лукашенко'), 1);
  assert.equal(pair('Σεισμός στην Κρήτη σήμερα το πρωί', 'Ισχυρός σεισμός στην Κρήτη σήμερα'), 1);
  assert.equal(pair('東京で大規模停電が発生', '東京で大規模停電、原因調査'), 1);
  assert.equal(pair('서울 지하철 파업 시작', '서울 지하철 파업 오늘 시작'), 1);
});

test('unrelated headlines stay apart', () => {
  assert.equal(pair('Rentrée scolaire 2026-2027 : le lycée de Bouaké', 'Rentrée scolaire 2026-2027 : les kits de Korhogo distribués'), 0);
  assert.equal(pair('Президент подписал закон о бюджете', 'Футболисты выиграли матч в Минске'), 0);
  assert.equal(pair('東京で大規模停電が発生', '大阪で新しい駅が開業'), 0);
  assert.equal(pair('2027-ben új albumot ad ki a The Who', 'Mibe fektessünk 2027-ben?'), 0);
});

test('a story needs two publishers with different viewpoints', () => {
  assert.equal(pair('Séisme en Crète ce matin', 'Séisme en Crète ce matin', ['independent', 'independent']), 0);
});

test('accents, case, years and empty headlines', () => {
  assert.deepEqual([...significantTokens('Élections 2027 À ABIDJAN')], ['elections', 'abidjan']);
  assert.equal(significantTokens(null).size, 0);
});
