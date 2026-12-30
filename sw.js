const CACHE='pdf-editor-v3',CDN='https://cdn.jsdelivr.net/npm/';
const CORE=['./','index.html','manifest.webmanifest','icon-192.png','icon-512.png'];
const LIBS=['mammoth@1.8.0/mammoth.browser.min.js','xlsx@0.18.5/dist/xlsx.full.min.js','docx@8.5.0/build/index.umd.js','jszip@3.10.1/dist/jszip.min.js','tesseract.js@5.1.1/dist/tesseract.min.js','@neslinesli93/qpdf-wasm@0.3.1/dist/qpdf.js','@neslinesli93/qpdf-wasm@0.3.1/dist/qpdf.wasm','qrcode-generator@1.4.4/qrcode.js','onnxruntime-web@1.17.3/dist/ort.wasm.min.js','onnxruntime-web@1.17.3/dist/ort-wasm-simd.wasm'].map(p=>CDN+p);
self.addEventListener('install',e=>{self.skipWaiting();e.waitUntil(caches.open(CACHE).then(async c=>{await c.addAll(CORE);await Promise.allSettled([...LIBS,'u2netp.onnx'].map(u=>c.add(u)))}))});
self.addEventListener('activate',e=>e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(n=>n.startsWith('pdf-editor-')&&n!==CACHE).map(n=>caches.delete(n)))).then(()=>self.clients.claim())));
self.addEventListener('fetch',e=>{
  const u=new URL(e.request.url);if(e.request.method!=='GET')return;
  const own=u.origin===location.origin&&u.pathname.startsWith(new URL('./',location).pathname),lib=u.hostname==='cdn.jsdelivr.net';
  if(!own&&!lib)return;
  const save=r=>{if(r.ok){const copy=r.clone();caches.open(CACHE).then(c=>c.put(e.request,copy))}return r};
  e.respondWith(lib?caches.match(e.request).then(h=>h||fetch(e.request).then(save))
    :fetch(e.request).then(save).catch(()=>caches.match(e.request,{ignoreSearch:true})));
});
