export function normalizarTexto(valor: string): string {
  return valor
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/\s+/g, " ")
    .trim();
}

export function gerarSlug(valor: string): string {
  const slug = normalizarTexto(valor)
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "");
  return slug || "ponto";
}

export function trechoDaLetra(letra: string, busca: string): string | null {
  const termo = normalizarTexto(busca);
  if (!termo) return null;

  const linha = letra
    .split("\n")
    .map((parte) => parte.trim())
    .find((parte) => parte && normalizarTexto(parte).includes(termo));

  return linha || null;
}
