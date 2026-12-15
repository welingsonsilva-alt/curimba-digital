import { supabase } from "@/lib/supabase";

export const BUCKET_AUDIO = "audios-pontos";

function extensao(tipo: string): string {
  if (tipo.includes("mp4")) return "m4a";
  if (tipo.includes("ogg")) return "ogg";
  if (tipo.includes("mpeg")) return "mp3";
  return "webm";
}

export async function enviarAudioSugerido(audio: Blob): Promise<string> {
  const caminho = `sugestoes/${crypto.randomUUID()}.${extensao(audio.type)}`;
  const { error } = await supabase.storage
    .from(BUCKET_AUDIO)
    .upload(caminho, audio, { contentType: audio.type || "audio/webm" });
  if (error) throw error;
  return caminho;
}

export function urlPublicaAudio(caminho?: string | null): string | null {
  if (!caminho) return null;
  const { data } = supabase.storage.from(BUCKET_AUDIO).getPublicUrl(caminho);
  return data.publicUrl;
}
