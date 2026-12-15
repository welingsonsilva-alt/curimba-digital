import { supabase } from "@/lib/supabase";
import {
  gravarFavoritos,
  gravarListaGira,
  lerFavoritos,
  lerListaGira,
} from "@/lib/biblioteca-local";

function unir(remotos: string[], locais: string[]): string[] {
  return [...remotos, ...locais.filter((item) => !remotos.includes(item))];
}

export interface BibliotecaSincronizada {
  favoritos: string[];
  listaGira: string[];
  email: string;
}

export async function sincronizarBiblioteca(): Promise<BibliotecaSincronizada | null> {
  const {
    data: { session },
  } = await supabase.auth.getSession();
  if (!session) return null;

  const { data } = await supabase
    .from("biblioteca_usuario")
    .select("favoritos, lista_gira")
    .eq("user_id", session.user.id)
    .maybeSingle();

  const favoritos = unir(data?.favoritos || [], lerFavoritos());
  const listaGira = unir(data?.lista_gira || [], lerListaGira());

  await supabase.from("biblioteca_usuario").upsert({
    user_id: session.user.id,
    favoritos,
    lista_gira: listaGira,
    updated_at: new Date().toISOString(),
  });

  gravarFavoritos(favoritos);
  gravarListaGira(listaGira);

  return { favoritos, listaGira, email: session.user.email || "" };
}

export async function enviarBiblioteca(favoritos: string[], listaGira: string[]) {
  const {
    data: { session },
  } = await supabase.auth.getSession();
  if (!session) return;

  await supabase.from("biblioteca_usuario").upsert({
    user_id: session.user.id,
    favoritos,
    lista_gira: listaGira,
    updated_at: new Date().toISOString(),
  });
}
