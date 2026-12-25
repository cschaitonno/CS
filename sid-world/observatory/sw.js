const CACHE="sid-observatory-v1";
const FILES=["./","./index.html","./manifest.webmanifest"];
self.addEventListener("install",event=>event.waitUntil(caches.open(CACHE).then(cache=>cache.addAll(FILES))));
self.addEventListener("activate",event=>event.waitUntil(caches.keys().then(keys=>Promise.all(keys.filter(key=>key!==CACHE).map(key=>caches.delete(key))))));
self.addEventListener("fetch",event=>{const url=new URL(event.request.url);if(url.origin===location.origin&&event.request.method==="GET"){event.respondWith(caches.match(event.request).then(cached=>cached||fetch(event.request)));}});
