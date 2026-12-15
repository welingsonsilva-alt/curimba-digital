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
