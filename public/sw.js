const CACHE = "curimba-digital-v1";
const ESSENCIAIS = ["/", "/gira", "/logo.png", "/manifest.webmanifest"];

self.addEventListener("install", (event) => {
  event.waitUntil(
    caches
      .open(CACHE)
      .then((cache) => cache.addAll(ESSENCIAIS).catch(() => undefined))
      .then(() => self.skipWaiting())
  );
});

self.addEventListener("activate", (event) => {
  event.waitUntil(
    caches
      .keys()
      .then((chaves) =>
        Promise.all(chaves.filter((chave) => chave !== CACHE).map((chave) => caches.delete(chave)))
      )
      .then(() => self.clients.claim())
  );
});

self.addEventListener("fetch", (event) => {
  const url = new URL(event.request.url);

  // So cuida do proprio site. Supabase e links externos passam direto;
  // os dados dos pontos ficam salvos pela biblioteca no aparelho.
  if (url.origin !== self.location.origin || event.request.method !== "GET") {
    return;
  }

  if (event.request.mode === "navigate") {
    event.respondWith(
      fetch(event.request)
        .then((resposta) => {
          const copia = resposta.clone();
          caches.open(CACHE).then((cache) => cache.put(event.request, copia));
          return resposta;
        })
        .catch(async () => {
          const cache = await caches.open(CACHE);
          return (
            (await cache.match(event.request)) ||
            (await cache.match("/")) ||
            Response.error()
          );
        })
    );
    return;
  }

  event.respondWith(
    caches.match(event.request).then((emCache) => {
      const rede = fetch(event.request)
        .then((resposta) => {
          if (resposta.ok) {
            const copia = resposta.clone();
            caches.open(CACHE).then((cache) => cache.put(event.request, copia));
          }
          return resposta;
        })
        .catch(() => emCache);
      return emCache || rede;
    })
  );
});
