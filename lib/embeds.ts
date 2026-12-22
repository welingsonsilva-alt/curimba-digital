export function idYoutube(url?: string | null): string | null {
  if (!url) return null;
  const texto = url.trim();
  const padroes = [
    /youtu\.be\/([\w-]{6,})/,
    /youtube\.com\/watch\?[^#]*v=([\w-]{6,})/,
    /youtube\.com\/(?:shorts|embed|live)\/([\w-]{6,})/,
  ];
  for (const padrao of padroes) {
    const achado = texto.match(padrao);
    if (achado) return achado[1];
  }
  return null;
}

export function idSpotify(url?: string | null): string | null {
  if (!url) return null;
  const achado = url.trim().match(/open\.spotify\.com\/(?:intl-[a-z]+\/)?track\/([\w]+)/);
  return achado ? achado[1] : null;
}

export function urlEmbedYoutube(url?: string | null): string | null {
  const id = idYoutube(url);
  return id ? `https://www.youtube.com/embed/${id}?autoplay=1&rel=0` : null;
}

export function urlEmbedSpotify(url?: string | null): string | null {
  const id = idSpotify(url);
  return id ? `https://open.spotify.com/embed/track/${id}?utm_source=generator` : null;
}

// Playlist oficial do Curimba Digital no Spotify. O botao do site abre a
// faixa ja dentro dela, para a pessoa continuar ouvindo os outros pontos.
export const PLAYLIST_SPOTIFY_CURIMBA = "49xdmNGfBV7TtYtjHYiZaJ";

export function urlSpotifyNaPlaylist(url?: string | null): string | null {
  const id = idSpotify(url);
  if (!id) return url?.trim() ? url.trim() : null;
  const contexto = encodeURIComponent(`spotify:playlist:${PLAYLIST_SPOTIFY_CURIMBA}`);
  return `https://open.spotify.com/track/${id}?context=${contexto}`;
}
