import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { cache } from "react";
import AcoesPonto from "@/components/AcoesPonto";
import ContribuirPonto from "@/components/ContribuirPonto";
import { supabase } from "@/lib/supabase";
import { urlPublicaAudio } from "@/lib/audio";
import { urlSpotifyNaPlaylist } from "@/lib/embeds";

export const revalidate = 3600;

const buscarPonto = cache(async (slug: string) => {
  const { data } = await supabase
    .from("pontos")
    .select("*")
    .eq("slug", slug)
    .eq("aprovado", true)
    .maybeSingle();

  return data;
});

function resumo(letra: string): string {
  const texto = letra.replace(/\s+/g, " ").trim();
  return texto.length > 155 ? `${texto.slice(0, 152)}...` : texto;
}

export async function generateMetadata({
  params,
}: {
  params: Promise<{ slug: string }>;
}): Promise<Metadata> {
  const { slug } = await params;
  const ponto = await buscarPonto(slug);

  if (!ponto) {
    return { title: "Ponto não encontrado | Curimba Digital" };
  }

  const descricao = resumo(ponto.letra || "");
  return {
    title: `${ponto.titulo} | Curimba Digital`,
    description: descricao,
    openGraph: {
      title: ponto.titulo,
      description: descricao,
      type: "article",
      images: ["/logo.png"],
    },
  };
}

export default async function PontoPage({
  params,
}: {
  params: Promise<{ slug: string }>;
}) {
  const { slug } = await params;
  const ponto = await buscarPonto(slug);

  if (!ponto) notFound();

  return (
    <main className="min-h-screen bg-[#020617] text-slate-200 font-sans px-3 md:px-4 py-5 md:py-8 pb-28 md:pb-8">
      <div className="max-w-2xl mx-auto">
        <Link
          href="/"
          className="inline-flex items-center min-h-11 text-[11px] md:text-[10px] font-black uppercase tracking-widest text-indigo-400"
        >
          ← Biblioteca de pontos
        </Link>

        <header className="text-center mt-4 md:mt-10 mb-8">
          <span className="text-indigo-500 text-[10px] font-black uppercase tracking-[0.3em] block mb-2">
            {ponto.linha}
          </span>
          <h1
            translate="no"
            className="notranslate text-2xl md:text-4xl font-black italic uppercase tracking-tighter text-white"
          >
            {ponto.titulo}
          </h1>
          {ponto.autor && (
            <p className="text-slate-500 text-sm mt-3">Autor: {ponto.autor}</p>
          )}
        </header>

        <div className="flex flex-wrap justify-center gap-3 mb-10">
          {ponto.link_youtube && (
            <a
              href={ponto.link_youtube}
              target="_blank"
              rel="noopener noreferrer"
              className="flex-1 sm:flex-none inline-flex items-center justify-center min-h-12 bg-red-600 px-5 py-3 rounded-xl text-[11px] md:text-[10px] font-black uppercase tracking-widest text-white"
            >
              Ouvir no YouTube
            </a>
          )}
          {ponto.link_spotify && (
            <a
              href={urlSpotifyNaPlaylist(ponto.link_spotify) || ponto.link_spotify}
              target="_blank"
              rel="noopener noreferrer"
              className="flex-1 sm:flex-none inline-flex items-center justify-center min-h-12 bg-[#1DB954] px-5 py-3 rounded-xl text-[11px] md:text-[10px] font-black uppercase tracking-widest text-white"
            >
              Ouvir no Spotify
            </a>
          )}
        </div>

        {urlPublicaAudio(ponto.audio_path) && (
          <div className="mb-8 text-center">
            <p className="text-[10px] font-black uppercase tracking-widest text-slate-400 mb-3">
              🎙️ Ponto cantado
            </p>
            <audio controls src={urlPublicaAudio(ponto.audio_path) || undefined} className="w-full" />
          </div>
        )}

        <pre
          translate="no"
          className="notranslate whitespace-pre-wrap text-center font-serif text-lg md:text-xl italic leading-relaxed text-slate-100 bg-white/[0.02] border border-white/5 rounded-[2rem] p-5 md:p-12"
        >
          {ponto.letra}
        </pre>

        <ContribuirPonto
          slug={ponto.slug}
          titulo={ponto.titulo}
          linha={ponto.linha}
          letra={ponto.letra}
          temYoutube={Boolean(ponto.link_youtube)}
          temSpotify={Boolean(ponto.link_spotify)}
          temAudio={Boolean(ponto.audio_path)}
        />

        <div className="mt-8">
          <AcoesPonto titulo={ponto.titulo} letra={ponto.letra} slug={ponto.slug} linha={ponto.linha} />
        </div>

        <footer className="text-center mt-14 opacity-60">
          <img src="/logo.png" alt="Curimba Digital" className="w-12 h-12 object-contain mx-auto" />
          <p className="text-[10px] font-black uppercase tracking-[0.3em] mt-2">
            Curimba Digital
          </p>
        </footer>
      </div>
    </main>
  );
}
