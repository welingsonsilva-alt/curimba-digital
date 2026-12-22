const CORES: Record<string, string> = {
  "Oxalá": "#E8E4D8", "Iemanjá": "#38BDF8", "Ogum": "#2563EB", "Oxóssi": "#22C55E",
  "Xangô": "#B45309", "Iansã": "#DC2626", "Obaluaê": "#A16207", "Oxum": "#EAB308",
  "Exu": "#7F1D1D", "Pombagira": "#DB2777", "Pretos Velhos": "#78716C", "Caboclos": "#16A34A",
  "ZÉ PILINTRA": "#F8FAFC", "ERÊ / BEIJADA": "#F472B6", "Ciganos": "#9333EA", "Baianos": "#F59E0B",
  "Marinheiros": "#0EA5E9", "Defumação": "#A3A380", "Abertura": "#FACC15", "Outros": "#94A3B8",
};
export function corDaLinha(nome?: string | null): string {
  return (nome && CORES[nome]) || "#6366F1";
}
export function linkWhatsApp(titulo: string, linha?: string | null, slug?: string | null): string {
  const url = slug ? `https://curimba-digital.vercel.app/ponto/${slug}` : "https://curimba-digital.vercel.app";
  const texto = `🪘 *${titulo}*${linha ? ` (${linha})` : ""}\nPonto de Umbanda no Curimba Digital:\n${url}`;
  return `https://wa.me/?text=${encodeURIComponent(texto)}`;
}
