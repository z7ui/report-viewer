// 本地离线查看器 Service Worker：把导入的原始文件映射到同源相对路径
// 这样 krpano 读到的是普通 xml/NN.xml 与 report/panorama/... 地址，而不是 blob:/data: URI
let FILES = new Map();

self.addEventListener('install', () => self.skipWaiting());
self.addEventListener('activate', e => e.waitUntil(self.clients.claim()));

self.addEventListener('message', e => {
  const d = e.data || {};
  if (d.type === 'set') {
    FILES = new Map(d.files || []);
  } else if (d.type === 'clear') {
    FILES = new Map();
  }
});

self.addEventListener('fetch', e => {
  const u = new URL(e.request.url);
  if (u.origin !== self.location.origin) return;
  let path = decodeURIComponent(u.pathname).replace(/^\/+/, '');
  let hit = FILES.get(path);
  if (!hit) {
    for (const [k, v] of FILES) {
      if (k.endsWith('/' + path) || path.endsWith('/' + k)) { hit = v; break; }
    }
  }
  if (hit) {
    const blob = hit.blob || hit;
    const type = hit.type || blob.type || guessType(path);
    e.respondWith(new Response(blob, { headers: { 'Content-Type': type } }));
  }
});

function guessType(p) {
  if (/\.xml$/i.test(p)) return 'text/xml';
  if (/\.json$/i.test(p)) return 'application/json';
  if (/\.jpg|\.jpeg$/i.test(p)) return 'image/jpeg';
  if (/\.png$/i.test(p)) return 'image/png';
  return 'application/octet-stream';
}
