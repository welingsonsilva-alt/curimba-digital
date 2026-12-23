"use client";
import { useEffect, useState } from "react";
import Link from "next/link";
import { supabase } from "@/lib/supabase";
import { enviarAudioSugerido } from "@/lib/audio";
import GravadorAudio from "@/components/GravadorAudio";

interface Props {
  slug: string;
  titulo: string;
  linha: string;
  letra: string;
  temYoutube: boolean;
  temSpotify: boolean;
  temAudio: boolean;
}

function linkValido(tipo: "youtube" | "spotify", url: string): boolean {
  try {
    const u = new URL(url.trim());
    if (u.protocol !== "https:") return false;
    if (tipo === "youtube") {
      return ["youtube.com", "www.youtube.com", "m.youtube.com", "youtu.be", "music.youtube.com"].includes(u.hostname);
    }
    return u.hostname === "open.spotify.com" && u.pathname.includes("/track/");
  } catch {
    return false;
  }
}

export default function ContribuirPonto({ slug, titulo, linha, letra, temYoutube, temSpotify, temAudio }: Props) {
  const [logado, setLogado] = useState<boolean | null>(null);
  const [userId, setUserId] = useState<string | null>(null);
  const [youtube, setYoutube] = useState("");
  const [spotify, setSpotify] = useState("");
  const [salvouYoutube, setSalvouYoutube] = useState(temYoutube);
  const [salvouSpotify, setSalvouSpotify] = useState(temSpotify);
  const [audio, setAudio] = useState<Blob | null>(null);
  const [audioEnviado, setAudioEnviado] = useState(false);
  const [mensagem, setMensagem] = useState("");
  const [erro, setErro] = useState("");
  const [salvando, setSalvando] = useState(false);

  useEffect(() => {
    supabase.auth.getSession().then(({ data }) => {
      setLogado(Boolean(data.session));
      setUserId(data.session?.user.id || null);
    });
  }, []);

  if (salvouYoutube && salvouSpotify && temAudio) return null;
  if (logado === null) return null;

  async function salvarLink(tipo: "youtube" | "spotify") {
    const url = (tipo === "youtube" ? youtube : spotify).trim();
    setErro("");
    setMensagem("");
    if (!linkValido(tipo, url)) {
      setErro(tipo === "youtube" ? "Cole um link válido do YouTube." : "Cole um link válido de faixa do Spotify.");
      return;
    }
    setSalvando(true);
    const { data, error } = await supabase.rpc("preencher_link_ponto", {
      p_slug: slug,
      p_tipo: tipo,
      p_url: url,
    });
    setSalvando(false);
    if (error) {
      setErro("Não consegui salvar agora. Tente de novo.");
      return;
    }
    if (data === true) {
      if (tipo === "youtube") setSalvouYoutube(true);
      else setSalvouSpotify(true);
      setMensagem("Link salvo. Obrigado por ajudar a curimba!");
    } else {
      setErro("Esse link já foi preenchido por outra pessoa.");
      if (tipo === "youtube") setSalvouYoutube(true);
      else setSalvouSpotify(true);
    }
  }

  async function enviarGravacao() {
    if (!audio || !userId) return;
    setErro("");
    setMensagem("");
    setSalvando(true);
    try {
      const caminho = await enviarAudioSugerido(audio);
      const { error } = await supabase.from("sugestoes_pontos").insert({
        titulo,
        linha,
        letra,
        audio_path: caminho,
        ponto_slug: slug,
        sugerido_por: "Gravação para ponto existente",
        status: "pendente",
        user_id: userId,
      });
      if (error) throw error;
      setAudioEnviado(true);
      setMensagem("Gravação enviada. Ela aparece no ponto depois da aprovação do administrador.");
    } catch {
      setErro("Não consegui enviar a gravação agora. Tente de novo.");
    } finally {
      setSalvando(false);
    }
  }

  return (
    <section className="mt-8 bg-white/[0.03] border border-white/10 rounded-[2rem] p-6 text-left">
      <h2 className="text-sm font-black uppercase tracking-widest text-amber-400">
        Ajude a completar este ponto
      </h2>
      <p className="text-slate-400 text-sm mt-2">
        Falta link ou gravação aqui. Quem está logado pode adicionar o que falta.
        Link já salvo não pode ser alterado nem apagado.
      </p>

      {!logado ? (
        <Link
          href="/conta"
          className="inline-block mt-4 bg-indigo-600 px-5 py-3 rounded-xl text-[10px] font-black uppercase tracking-widest text-white"
        >
          Entrar para ajudar
        </Link>
      ) : (
        <div className="mt-4 space-y-4">
          {!salvouYoutube && (
            <div className="flex flex-col sm:flex-row gap-2">
              <input
                value={youtube}
                onChange={(e) => setYoutube(e.target.value)}
                placeholder="Cole o link do YouTube"
                className="flex-1 bg-[#080E1E] border border-white/10 p-3 rounded-xl text-white text-sm outline-none focus:border-red-500"
              />
              <button
                onClick={() => salvarLink("youtube")}
                disabled={salvando}
                className="bg-red-600 px-4 py-3 rounded-xl text-[10px] font-black uppercase tracking-widest text-white disabled:opacity-50"
              >
                Salvar YouTube
              </button>
            </div>
          )}
          {!salvouSpotify && (
            <div className="flex flex-col sm:flex-row gap-2">
              <input
                value={spotify}
                onChange={(e) => setSpotify(e.target.value)}
                placeholder="Cole o link da faixa no Spotify"
                className="flex-1 bg-[#080E1E] border border-white/10 p-3 rounded-xl text-white text-sm outline-none focus:border-green-500"
              />
              <button
                onClick={() => salvarLink("spotify")}
                disabled={salvando}
                className="bg-[#1DB954] px-4 py-3 rounded-xl text-[10px] font-black uppercase tracking-widest text-white disabled:opacity-50"
              >
                Salvar Spotify
              </button>
            </div>
          )}
          {!temAudio && !audioEnviado && (
            <div>
              <p className="text-slate-400 text-sm mb-2">
                Não achou link? Grave o ponto com a sua voz.
              </p>
              <GravadorAudio audio={audio} onChange={setAudio} />
              {audio && (
                <button
                  onClick={enviarGravacao}
                  disabled={salvando}
                  className="mt-3 bg-amber-500 px-4 py-3 rounded-xl text-[10px] font-black uppercase tracking-widest text-black disabled:opacity-50"
                >
                  Enviar gravação
                </button>
              )}
            </div>
          )}
        </div>
      )}

      {mensagem && <p className="text-green-400 text-sm mt-4">{mensagem}</p>}
      {erro && <p className="text-red-400 text-sm mt-4">{erro}</p>}
    </section>
  );
}
