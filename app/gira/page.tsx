"use client";

import { Suspense, useEffect, useRef, useState } from "react";
import Link from "next/link";
import { useSearchParams } from "next/navigation";
import { supabase } from "@/lib/supabase";
import {
  lerCacheBiblioteca,
  lerFavoritos,
  lerListaGira,
  salvarCacheBiblioteca,
} from "@/lib/biblioteca-local";
import type { Ponto } from "@/lib/tipos";

function ModoGira() {
  const params = useSearchParams();
  const fonte = params.get("fonte") || "lista";
  const [pontos, setPontos] = useState<Ponto[]>([]);
  const [indice, setIndice] = useState(0);
  const [fonteLetra, setFonteLetra] = useState(28);
  const [carregando, setCarregando] = useState(true);
  const [aviso, setAviso] = useState("");
  const [mostrarLista, setMostrarLista] = useState(false);
  const wakeLockRef = useRef<{ release?: () => Promise<void> } | null>(null);

  useEffect(() => {
    async function carregar() {
      const slugs =
        fonte === "favoritos" ? lerFavoritos() :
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

      const selecionados = slugs
        ? slugs
            .map((slug) => biblioteca.find((ponto) => ponto.slug === slug))
            .filter((ponto): ponto is Ponto => Boolean(ponto))
        : biblioteca;

      setPontos(selecionados);
      setCarregando(false);
    }

    carregar();
  }, [fonte]);

  useEffect(() => {
    let ativo = true;

    async function manterTelaAcesa() {
      try {
        if ("wakeLock" in navigator) {
          wakeLockRef.current = await (navigator as Navigator & { wakeLock: { request: (tipo: string) => Promise<{ release?: () => Promise<void> }> } }).wakeLock.request("screen");
        }
      } catch {
        // Alguns aparelhos nao permitem. O modo gira segue sem isso.
      }
    }

    manterTelaAcesa();

    function aoVoltar() {
      if (ativo && document.visibilityState === "visible") manterTelaAcesa();
    }
    document.addEventListener("visibilitychange", aoVoltar);

    return () => {
      ativo = false;
      document.removeEventListener("visibilitychange", aoVoltar);
      wakeLockRef.current?.release?.().catch(() => undefined);
    };
  }, []);

  const ponto = pontos[indice];

  if (carregando) {
    return (
      <main className="min-h-screen bg-black text-slate-300 flex items-center justify-center">
        <p className="animate-pulse text-sm">Preparando a gira...</p>
      </main>
    );
  }

  if (!ponto) {
    return (
      <main className="min-h-screen bg-black text-slate-200 flex flex-col items-center justify-center gap-5 px-6 text-center">
        <p className="text-lg">
          {fonte === "favoritos"
            ? "Você ainda não tem favoritos neste aparelho."
            : "Sua lista da gira está vazia neste aparelho."}
        </p>
        <Link href="/" className="bg-indigo-600 px-6 py-3 rounded-xl text-[10px] font-black uppercase text-white">
          Montar na biblioteca
        </Link>
      </main>
    );
  }

  return (
    <main className="min-h-screen bg-black text-white flex flex-col">
      <header className="flex items-center justify-between gap-3 px-4 py-4 border-b border-white/10">
        <Link href="/" className="text-[10px] font-black uppercase tracking-widest text-slate-400">
          ← Sair
        </Link>
        <span className="text-[10px] font-black uppercase tracking-widest text-slate-500">
          {indice + 1} de {pontos.length}
        </span>
        <div className="flex items-center gap-2">
          <button
            aria-label="Diminuir letra"
            onClick={() => setFonteLetra((atual) => Math.max(18, atual - 2))}
            className="bg-white/10 w-9 h-9 rounded-xl font-black"
          >
            A-
          </button>
          <button
            aria-label="Aumentar letra"
            onClick={() => setFonteLetra((atual) => Math.min(44, atual + 2))}
            className="bg-white/10 w-9 h-9 rounded-xl font-black"
          >
            A+
          </button>
          <button
            onClick={() => setMostrarLista((atual) => !atual)}
            className="bg-white/10 px-3 h-9 rounded-xl text-[9px] font-black uppercase"
          >
            Lista
          </button>
        </div>
      </header>

      {aviso && (
        <p className="text-center text-amber-300 text-xs bg-amber-500/10 px-4 py-2">{aviso}</p>
      )}

      {mostrarLista && (
        <nav className="max-h-64 overflow-y-auto border-b border-white/10 px-4 py-3 grid gap-1">
          {pontos.map((item, posicao) => (
            <button
              key={item.id}
              onClick={() => {
                setIndice(posicao);
                setMostrarLista(false);
              }}
              className={`text-left px-4 py-3 rounded-xl text-sm ${posicao === indice ? "bg-indigo-600 text-white" : "bg-white/5 text-slate-300"}`}
            >
              {posicao + 1}. {item.titulo}
              <span className="block text-[9px] font-black uppercase opacity-60">{item.linha}</span>
            </button>
          ))}
        </nav>
      )}

      <section className="flex-1 overflow-y-auto px-6 py-10 text-center">
        <span className="text-indigo-400 text-[10px] font-black uppercase tracking-[0.35em] block mb-3">
          {ponto.linha}
        </span>
        <h1
          translate="no"
          className="notranslate text-3xl md:text-5xl font-black italic uppercase tracking-tighter mb-10"
        >
          {ponto.titulo}
        </h1>
        <pre
          translate="no"
          className="notranslate whitespace-pre-wrap font-serif italic leading-relaxed text-slate-50"
          style={{ fontSize: fonteLetra, lineHeight: 1.55 }}
        >
          {ponto.letra}
        </pre>
      </section>

      <footer className="grid grid-cols-2 gap-3 px-4 py-4 border-t border-white/10">
        <button
          disabled={indice === 0}
          onClick={() => setIndice((atual) => Math.max(0, atual - 1))}
          className="bg-white/10 py-5 rounded-2xl font-black uppercase text-xs disabled:opacity-30"
        >
          ← Anterior
        </button>
        <button
          disabled={indice >= pontos.length - 1}
          onClick={() => setIndice((atual) => Math.min(pontos.length - 1, atual + 1))}
          className="bg-indigo-600 py-5 rounded-2xl font-black uppercase text-xs disabled:opacity-30"
        >
          Próximo →
        </button>
      </footer>
    </main>
  );
}

export default function GiraPage() {
  return (
    <Suspense
      fallback={
        <main className="min-h-screen bg-black text-slate-300 flex items-center justify-center">
          <p className="animate-pulse text-sm">Preparando a gira...</p>
        </main>
      }
    >
      <ModoGira />
    </Suspense>
  );
}
