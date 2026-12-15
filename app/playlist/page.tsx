"use client";

import { Suspense, useEffect, useState } from "react";
import Link from "next/link";
import { useSearchParams } from "next/navigation";
import { supabase } from "@/lib/supabase";
import {
  lerCacheBiblioteca,
  lerFavoritos,
  lerListaGira,
  salvarCacheBiblioteca,
} from "@/lib/biblioteca-local";
import { urlPublicaAudio } from "@/lib/audio";
import { urlEmbedSpotify, urlEmbedYoutube } from "@/lib/embeds";
import type { Ponto } from "@/lib/tipos";

function temAudio(ponto: Ponto): boolean {
  return Boolean(
    ponto.audio_path ||
      urlEmbedYoutube(ponto.link_youtube) ||
      urlEmbedSpotify(ponto.link_spotify)
  );
}

function Playlist() {
  const params = useSearchParams();
  const fonte = params.get("fonte") || "lista";
  const pontosParam = params.get("pontos");
  const [linkCopiado, setLinkCopiado] = useState(false);
  const [pontos, setPontos] = useState<Ponto[]>([]);
  const [indice, setIndice] = useState(0);
  const [carregando, setCarregando] = useState(true);
  const [aviso, setAviso] = useState("");

  useEffect(() => {
    async function carregar() {
      const slugs = pontosParam
        ? pontosParam.split(",").filter(Boolean)
        : fonte === "favoritos" ? lerFavoritos() :
          fonte === "todos" ? null :
          lerListaGira();

      const { data, error } = await supabase
        .from("pontos")
        .select("*")
        .eq("aprovado", true)
        .order("titulo");

      let biblioteca: Ponto[] = [];
      if (error || !data) {
        const cache = lerCacheBiblioteca();
        if (cache) {
          biblioteca = cache.pontos;
          setAviso("Sem internet. Usando a biblioteca salva neste aparelho.");
        }
      } else {
        biblioteca = data;
        salvarCacheBiblioteca(data, lerCacheBiblioteca()?.linhas || []);
      }

      const selecionados = (
        slugs
          ? slugs
              .map((slug) => biblioteca.find((ponto) => ponto.slug === slug))
              .filter((ponto): ponto is Ponto => Boolean(ponto))
          : biblioteca
      ).filter(temAudio);

      setPontos(selecionados);
      setCarregando(false);
    }

    carregar();
  }, [fonte, pontosParam]);

  const ponto = pontos[indice];
  const proximo = () => setIndice((atual) => Math.min(pontos.length - 1, atual + 1));

  if (carregando) {
    return (
      <main className="min-h-screen bg-[#020617] text-slate-300 flex items-center justify-center">
        <p className="animate-pulse text-sm">Montando sua playlist...</p>
      </main>
    );
  }

  if (!ponto) {
    return (
      <main className="min-h-screen bg-[#020617] text-slate-200 flex flex-col items-center justify-center gap-5 px-6 text-center">
        <p className="text-lg">
          Nenhum ponto com áudio nessa seleção ainda.
        </p>
        <p className="text-slate-400 text-sm max-w-sm">
          Monte a lista da gira com pontos que tenham gravação, YouTube ou Spotify,
          ou grave um ponto cantado ao indicar.
        </p>
        <Link href="/" className="bg-indigo-600 px-6 py-3 rounded-xl text-[10px] font-black uppercase text-white">
          Voltar à biblioteca
        </Link>
      </main>
    );
  }

  const audioGravado = urlPublicaAudio(ponto.audio_path);
  const embedYoutube = !audioGravado ? urlEmbedYoutube(ponto.link_youtube) : null;
  const embedSpotify =
    !audioGravado && !embedYoutube ? urlEmbedSpotify(ponto.link_spotify) : null;

  return (
    <main className="min-h-screen bg-[#020617] text-slate-200 px-4 py-6">
      <div className="max-w-2xl mx-auto">
        <div className="flex items-center justify-between mb-8">
          <Link href="/" className="text-[10px] font-black uppercase tracking-widest text-indigo-400">
            ← Biblioteca
          </Link>
          <div className="flex items-center gap-3">
            <button
              onClick={async () => {
                const url = `${window.location.origin}/playlist?pontos=${pontos.map((item) => item.slug).filter(Boolean).join(",")}`;
                try {
                  if (navigator.share) {
                    await navigator.share({ title: "Playlist da gira", url });
                  } else {
                    await navigator.clipboard.writeText(url);
                    setLinkCopiado(true);
                    setTimeout(() => setLinkCopiado(false), 2500);
                  }
                } catch {
                  // Compartilhamento cancelado nao e erro.
                }
              }}
              className="bg-emerald-600 text-white px-4 py-2 rounded-xl text-[9px] font-black uppercase tracking-widest transition-all hover:scale-105 hover:bg-emerald-500"
            >
              {linkCopiado ? "Link copiado ✓" : "Compartilhar"}
            </button>
            <span className="text-[10px] font-black uppercase tracking-widest text-slate-500">
              {indice + 1} de {pontos.length}
            </span>
          </div>
        </div>

        <header className="text-center mb-6">
          <span className="text-indigo-500 text-[10px] font-black uppercase tracking-[0.3em] block mb-2">
            {ponto.linha}
          </span>
          <h1 className="text-2xl md:text-3xl font-black italic uppercase tracking-tighter text-white">
            {ponto.titulo}
          </h1>
        </header>

        {aviso && (
          <p className="text-center text-amber-300 text-xs bg-amber-500/10 border border-amber-500/20 rounded-xl px-4 py-3 mb-6">
            {aviso}
          </p>
        )}

        <section className="bg-white/[0.02] border border-white/5 rounded-[2rem] p-4 md:p-6">
          {audioGravado && (
            <div className="text-center">
              <p className="text-[10px] font-black uppercase tracking-widest text-slate-400 mb-4">
                🎙️ Áudio gravado da curimba
              </p>
              <audio
                key={ponto.id}
                controls
                autoPlay
                src={audioGravado}
                onEnded={() => indice < pontos.length - 1 && proximo()}
                className="w-full"
              />
              <p className="text-slate-500 text-xs mt-3">
                Quando terminar, o próximo ponto começa sozinho.
              </p>
            </div>
          )}

          {embedYoutube && (
            <iframe
              key={ponto.id}
              src={embedYoutube}
              title={ponto.titulo}
              allow="accelerometer; autoplay; encrypted-media; picture-in-picture"
              allowFullScreen
              className="w-full aspect-video rounded-2xl border-0"
            />
          )}

          {embedSpotify && (
            <iframe
              key={ponto.id}
              src={embedSpotify}
              title={ponto.titulo}
              allow="autoplay; clipboard-write; encrypted-media; fullscreen; picture-in-picture"
              loading="lazy"
              className="w-full h-[152px] rounded-2xl border-0"
            />
          )}
        </section>

        <div className="grid grid-cols-2 gap-3 mt-6">
          <button
            disabled={indice === 0}
            onClick={() => setIndice((atual) => Math.max(0, atual - 1))}
            className="bg-white/5 border border-white/10 py-4 rounded-2xl font-black uppercase text-xs disabled:opacity-30"
          >
            ← Anterior
          </button>
          <button
            disabled={indice >= pontos.length - 1}
            onClick={proximo}
            className="bg-indigo-600 py-4 rounded-2xl font-black uppercase text-xs text-white disabled:opacity-30"
          >
            Próximo →
          </button>
        </div>

        <nav className="mt-8 grid gap-2">
          <p className="text-[10px] font-black uppercase tracking-widest text-slate-500 mb-1">
            {pontosParam ? "Playlist compartilhada" : "Sua playlist"}
          </p>
          {pontos.map((item, posicao) => (
            <button
              key={item.id}
              onClick={() => setIndice(posicao)}
              className={`text-left px-4 py-3 rounded-xl text-sm flex justify-between gap-3 ${posicao === indice ? "bg-indigo-600 text-white" : "bg-white/[0.03] text-slate-300"}`}
            >
              <span>
                {posicao + 1}. {item.titulo}
                <span className="block text-[9px] font-black uppercase opacity-60">{item.linha}</span>
              </span>
              <span>{item.audio_path ? "🎙️" : urlEmbedYoutube(item.link_youtube) ? "▶" : "♫"}</span>
            </button>
          ))}
        </nav>
      </div>
    </main>
  );
}

export default function PlaylistPage() {
  return (
    <Suspense
      fallback={
        <main className="min-h-screen bg-[#020617] text-slate-300 flex items-center justify-center">
          <p className="animate-pulse text-sm">Montando sua playlist...</p>
        </main>
      }
    >
      <Playlist />
    </Suspense>
  );
}
