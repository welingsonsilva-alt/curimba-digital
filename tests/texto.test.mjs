import assert from "node:assert/strict";
import test from "node:test";
import { gerarSlug, normalizarTexto, trechoDaLetra } from "../lib/texto.ts";

test("normalizarTexto tira acento, caixa e espaco repetido", () => {
  assert.equal(normalizarTexto("  Aliança   com Ogum "), "alianca com ogum");
  assert.equal(normalizarTexto("AFOXÉ de Oxalá"), "afoxe de oxala");
});

test("gerarSlug cria endereco limpo", () => {
  assert.equal(gerarSlug("Aliança com Ogum"), "alianca-com-ogum");
  assert.equal(gerarSlug("Amarra os Inimigos e Dá um Nó"), "amarra-os-inimigos-e-da-um-no");
  assert.equal(gerarSlug("!!!"), "ponto");
});

test("trechoDaLetra acha a linha pelo trecho sem acento", () => {
  const letra = "Ogum, meu senhor São Jorge\nVamos fazer aliança";
  assert.equal(trechoDaLetra(letra, "alianca"), "Vamos fazer aliança");
  assert.equal(trechoDaLetra(letra, "iemanja"), null);
  assert.equal(trechoDaLetra(letra, ""), null);
});

import { idSpotify, idYoutube, urlSpotifyNaPlaylist } from "../lib/embeds.ts";

test("embeds reconhecem links de YouTube e Spotify", () => {
  assert.equal(idYoutube("https://youtu.be/abc123XYZ_-"), "abc123XYZ_-");
  assert.equal(idYoutube("https://www.youtube.com/watch?v=abc123XYZ_-&t=10"), "abc123XYZ_-");
  assert.equal(idYoutube("https://exemplo.com/video"), null);
  assert.equal(idSpotify("https://open.spotify.com/track/4uLU6hMCjMI75M1A2tKUQC?si=x"), "4uLU6hMCjMI75M1A2tKUQC");
  assert.equal(idSpotify(""), null);
});

test("urlSpotifyNaPlaylist abre a faixa dentro da playlist do Curimba", () => {
  assert.equal(
    urlSpotifyNaPlaylist("https://open.spotify.com/intl-pt/track/4uLU6hMCjMI75M1A2tKUQC?si=x"),
    "https://open.spotify.com/track/4uLU6hMCjMI75M1A2tKUQC?context=spotify%3Aplaylist%3A49xdmNGfBV7TtYtjHYiZaJ"
  );
  assert.equal(urlSpotifyNaPlaylist(""), null);
  assert.equal(urlSpotifyNaPlaylist(null), null);
});
