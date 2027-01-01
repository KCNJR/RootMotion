// Makes the app work offline. The page is fetched fresh when there is a connection.
// The recordings are large, so they come from the cache: raise VERSION whenever a samples file changes.
const VERSION = 'jazz-roots-3';
const FILES = ['./', 'manifest.webmanifest', 'samples-rhythm.js', 'samples-keys.js', 'icons/icon-180.png', 'icons/icon-192.png',
  ...['accidentals', 'bodoni-moda-latin-500-normal', 'bodoni-moda-latin-600-normal', 'bodoni-moda-latin-500-italic', 'figtree-latin-400-normal', 'figtree-latin-500-normal', 'figtree-latin-600-normal', 'figtree-latin-700-normal'].map(f => `fonts/${f}.woff2`)];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(VERSION).then(c => c.addAll(FILES.map(f => new Request(f, { cache: 'reload' })))).then(() => self.skipWaiting()));
});
self.addEventListener('activate', e => {
  e.waitUntil(caches.keys().then(ks => Promise.all(ks.filter(k => k.startsWith('jazz-roots-') && k !== VERSION).map(k => caches.delete(k)))).then(() => self.clients.claim()));
});
self.addEventListener('fetch', e => {
  const url = new URL(e.request.url);
  if (e.request.method !== 'GET') return;
  if (url.origin !== location.origin) return;
  const keep = res => { if (res.ok) { const copy = res.clone(); e.waitUntil(caches.open(VERSION).then(c => c.put(e.request, copy))); } return res; };
  if (e.request.mode === 'navigate') e.respondWith(fetch(e.request).then(keep).catch(() => caches.match(e.request, { ignoreSearch: true }).then(r => r || caches.match('./'))));
  else e.respondWith(caches.match(e.request).then(r => r || fetch(e.request).then(keep)));
});
