export interface Ponto {
  id: string;
  titulo: string;
  letra: string;
  linha: string;
  entidade?: string | null;
  linha_id?: string | null;
  slug?: string;
  created_at?: string;
  ritmo?: string | null;
  link_youtube?: string | null;
  aprovado?: boolean | null;
  autor?: string | null;
  categoria?: string | null;
  tags?: string | null;
  imagem_url?: string | null;
  link_spotify?: string | null;
  audio_path?: string | null;
}

export interface LinhaTrabalho {
  id: string;
  nome: string;
  slug: string;
  cor?: string | null;
  created_at?: string;
  icone?: string | null;
  ordem?: number | null;
  categoria?: string | null;
}

export interface SugestaoPonto {
  id: string;
  titulo: string;
  linha: string;
  entidade?: string | null;
  letra: string;
  sugerido_por?: string | null;
  criado_em?: string;
  link_spotify?: string | null;
  link_youtube?: string | null;
  autor?: string | null;
  aprovado?: boolean | null;
  slug?: string;
  audio_path?: string | null;
  user_id?: string | null;
  status?: "pendente" | "aprovada" | "recusada";
  ponto_slug?: string | null;
}

export interface SugestaoExtra {
  id: string;
  created_at?: string;
  usuario?: string | null;
  mensagem: string;
  lida?: boolean;
}

export type PontoEditavel = Ponto | SugestaoPonto;
