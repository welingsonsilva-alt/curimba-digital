import type { LinhaTrabalho, Ponto } from "@/lib/tipos";
const CHAVE_FAVORITOS = "curimba-favoritos";
const CHAVE_LISTA_GIRA = "curimba-lista-gira";
const CHAVE_CACHE = "curimba-biblioteca-cache";

function lerLista(chave: string): string[] {
  try {
    const bruto = localStorage.getItem(chave);
    const valor = bruto ? JSON.parse(bruto) : [];
    return Array.isArray(valor) ? valor.filter((item) => typeof item === "string") : [];
  } catch {
    return [];
  }
}

function gravarLista(chave: string, lista: string[]) {
  try {
    localStorage.setItem(chave, JSON.stringify(lista));
  } catch {
    // Aparelho sem espaco ou navegador restrito: a tela continua usavel.
  }
}

export function lerFavoritos(): string[] {
  return lerLista(CHAVE_FAVORITOS);
}

export function alternarFavorito(slug: string): string[] {
  const atuais = lerFavoritos();
  const proximos = atuais.includes(slug)
    ? atuais.filter((item) => item !== slug)
    : [...atuais, slug];
  gravarLista(CHAVE_FAVORITOS, proximos);
  return proximos;
}

export function lerListaGira(): string[] {
  return lerLista(CHAVE_LISTA_GIRA);
}

export function alternarListaGira(slug: string): string[] {
  const atuais = lerListaGira();
  const proximos = atuais.includes(slug)
    ? atuais.filter((item) => item !== slug)
    : [...atuais, slug];
  gravarLista(CHAVE_LISTA_GIRA, proximos);
  return proximos;
}

export function moverNaListaGira(slug: string, direcao: -1 | 1): string[] {
  const lista = lerListaGira();
  const indice = lista.indexOf(slug);
  const destino = indice + direcao;
  if (indice < 0 || destino < 0 || destino >= lista.length) return lista;
  const proximos = [...lista];
  [proximos[indice], proximos[destino]] = [proximos[destino], proximos[indice]];
  gravarLista(CHAVE_LISTA_GIRA, proximos);
  return proximos;
}

export function limparListaGira(): string[] {
  gravarLista(CHAVE_LISTA_GIRA, []);
  return [];
}

export interface CacheBiblioteca {
  pontos: Ponto[];
  linhas: LinhaTrabalho[];
  salvoEm: string;
}

export function salvarCacheBiblioteca(pontos: Ponto[], linhas: LinhaTrabalho[]) {
  try {
    const cache: CacheBiblioteca = {
      pontos,
      linhas,
      salvoEm: new Date().toISOString(),
    };
    localStorage.setItem(CHAVE_CACHE, JSON.stringify(cache));
  } catch {
    // Sem cache, o site segue funcionando online.
  }
}

export function lerCacheBiblioteca(): CacheBiblioteca | null {
  try {
    const bruto = localStorage.getItem(CHAVE_CACHE);
    if (!bruto) return null;
    const cache = JSON.parse(bruto);
    if (!Array.isArray(cache?.pontos) || !Array.isArray(cache?.linhas)) return null;
    return cache as CacheBiblioteca;
  } catch {
    return null;
  }
}

export function gravarFavoritos(favoritos: string[]) {
  gravarLista(CHAVE_FAVORITOS, favoritos);
}

export function gravarListaGira(lista: string[]) {
  gravarLista(CHAVE_LISTA_GIRA, lista);
}
