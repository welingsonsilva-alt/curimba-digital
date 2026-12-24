"use client";

import { useEffect, useState } from "react";
import Link from "next/link";
import { supabase } from "@/lib/supabase";
import { urlPublicaAudio } from "@/lib/audio";
import type { SugestaoPonto } from "@/lib/tipos";

const ROTULOS = {
  pendente: { texto: "Em análise", classe: "bg-amber-500/15 text-amber-300 border-amber-500/30" },
  aprovada: { texto: "Aprovado ✓", classe: "bg-emerald-500/15 text-emerald-300 border-emerald-500/30" },
  recusada: { texto: "Não aprovado", classe: "bg-red-500/15 text-red-300 border-red-500/30" },
} as const;

export default function MeusPontosPage() {
  const [pontos, setPontos] = useState<SugestaoPonto[]>([]);
  const [carregando, setCarregando] = useState(true);
  const [logado, setLogado] = useState<boolean | null>(null);

  useEffect(() => {
    async function carregar() {
      const {
        data: { session },
      } = await supabase.auth.getSession();
      setLogado(Boolean(session));
      if (session) {
        const { data } = await supabase
          .from("sugestoes_pontos")
          .select("*")
          .eq("user_id", session.user.id)
          .order("criado_em", { ascending: false });
        setPontos(data || []);
      }
      setCarregando(false);
    }
    carregar();
  }, []);

  return (
    <main className="min-h-screen bg-[#020617] text-slate-200 px-3 md:px-4 py-6 md:py-8 pb-28 md:pb-8">
      <div className="max-w-2xl mx-auto">
        <Link href="/" className="text-[10px] font-black uppercase tracking-widest text-indigo-400">
          ← Biblioteca
        </Link>

        <header className="mt-10 mb-8">
          <h1 className="text-3xl font-black italic uppercase tracking-tighter text-white">
            Meus pontos
          </h1>
          <p className="text-slate-400 text-sm mt-2">
            Os pontos que você indicou e o andamento de cada um.
          </p>
        </header>

        {carregando && (
          <p className="text-center text-slate-400 text-sm py-16 animate-pulse">
            Carregando seus pontos...
          </p>
        )}

        {!carregando && logado === false && (
          <div className="text-center bg-white/[0.03] border border-white/10 rounded-[2rem] p-10 space-y-5">
            <p className="text-slate-300">
              Para indicar um ponto e acompanhar a aprovação, entre na sua conta.
            </p>
            <Link
              href="/conta"
              className="inline-block bg-indigo-600 px-8 py-4 rounded-xl text-white font-black uppercase text-[10px] tracking-widest transition-all hover:scale-105 hover:bg-indigo-500"
            >
              Entrar ou criar conta
            </Link>
          </div>
        )}

        {!carregando && logado && pontos.length === 0 && (
          <div className="text-center bg-white/[0.03] border border-white/10 rounded-[2rem] p-10 space-y-5">
            <p className="text-slate-300">Você ainda não indicou nenhum ponto.</p>
            <Link
              href="/"
              className="inline-block bg-indigo-600 px-8 py-4 rounded-xl text-white font-black uppercase text-[10px] tracking-widest transition-all hover:scale-105 hover:bg-indigo-500"
            >
              Indicar o primeiro
            </Link>
          </div>
        )}

        <div className="grid gap-3">
          {pontos.map((ponto) => {
            const rotulo = ROTULOS[ponto.status || "pendente"];
            const audio = urlPublicaAudio(ponto.audio_path);
            return (
              <article
                key={ponto.id}
                className="bg-white/[0.02] border border-white/5 rounded-2xl p-5"
              >
                <div className="flex items-start justify-between gap-4">
                  <div className="min-w-0">
                    <span className="text-indigo-500 text-[8px] font-black uppercase tracking-widest block mb-1">
                      {ponto.linha}
                      {ponto.criado_em
                        ? ` · ${new Date(ponto.criado_em).toLocaleDateString("pt-BR")}`
                        : ""}
                    </span>
                    <h2 className="font-bold text-slate-100 text-lg leading-tight">
                      {ponto.titulo}
                    </h2>
                  </div>
                  <span
                    className={`shrink-0 px-3 py-1.5 rounded-full border text-[9px] font-black uppercase tracking-widest ${rotulo.classe}`}
                  >
                    {rotulo.texto}
                  </span>
                </div>

                <p className="text-slate-400 text-sm italic font-serif mt-3 line-clamp-3 whitespace-pre-line">
                  {ponto.letra}
                </p>

                {audio && <audio controls src={audio} className="w-full mt-4" />}

                {ponto.status === "aprovada" && ponto.ponto_slug && (
                  <Link
                    href={`/ponto/${ponto.ponto_slug}`}
                    className="inline-block mt-4 bg-emerald-600 px-5 py-3 rounded-xl text-white text-[10px] font-black uppercase tracking-widest transition-all hover:scale-105 hover:bg-emerald-500"
                  >
                    Ver na biblioteca
                  </Link>
                )}
                {ponto.status === "pendente" && (
                  <p className="text-slate-500 text-xs mt-4">
                    Aguardando a análise da curimba. Assim que for aprovado, aparece aqui e na biblioteca.
                  </p>
                )}
              </article>
            );
          })}
        </div>
      </div>
    </main>
  );
}
