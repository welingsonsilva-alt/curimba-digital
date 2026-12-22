"use client";
import { useEffect, useState } from "react";
import { supabase } from "@/lib/supabase";
import type { SugestaoExtra } from "@/lib/tipos";

export default function ListaExtras() {
  const [extras, setExtras] = useState<SugestaoExtra[]>([]);
  const [loading, setLoading] = useState(true);
  const [erro, setErro] = useState("");

  useEffect(() => {
    carregar();
  }, []);

  async function carregar() {
    const { data, error } = await supabase
      .from("sugestoes_extras")
      .select("*")
      .order("lida", { ascending: true })
      .order("created_at", { ascending: false });
    if (error) setErro("Não consegui carregar as sugestões. Tente recarregar a página.");
    else if (data) setExtras(data);
    setLoading(false);
  }

  async function alternarLida(extra: SugestaoExtra) {
    const novoValor = !extra.lida;
    const { error } = await supabase
      .from("sugestoes_extras")
      .update({ lida: novoValor })
      .eq("id", extra.id);
    if (error) {
      setErro("Não consegui salvar o check. Tente de novo.");
      return;
    }
    setErro("");
    setExtras((atuais) =>
      atuais
        .map((e) => (e.id === extra.id ? { ...e, lida: novoValor } : e))
        .sort((a, b) =>
          Number(a.lida ?? false) - Number(b.lida ?? false) ||
          String(b.created_at ?? "").localeCompare(String(a.created_at ?? ""))
        )
    );
  }

  if (loading) return <p className="text-[10px] font-black uppercase text-slate-500">Buscando feedbacks...</p>;

  const pendentes = extras.filter((e) => !e.lida).length;

  return (
    <div className="space-y-4">
      <h3 className="text-xl font-black uppercase italic mb-2">Sugestões de Melhoria</h3>
      <p className="text-xs text-slate-500 mb-8">
        {pendentes > 0
          ? `${pendentes} aguardando verificação. As verificadas ficam guardadas como histórico.`
          : "Tudo verificado. O histórico fica guardado aqui."}
      </p>
      {erro && (
        <p className="bg-red-500/10 border border-red-500/30 text-red-300 rounded-2xl px-5 py-4 text-sm font-bold">{erro}</p>
      )}
      {extras.map((e) => (
        <div
          key={e.id}
          className={`border p-8 rounded-[32px] flex justify-between items-start gap-4 transition-all ${
            e.lida
              ? "bg-white/[0.02] border-white/5 opacity-60"
              : "bg-white/5 border-indigo-500/30"
          }`}
        >
          <div className="flex-1">
            <span className="text-[9px] font-black text-indigo-500 uppercase tracking-widest block mb-2">
              Recebido em: {e.created_at ? new Date(e.created_at).toLocaleString("pt-BR") : "data não registrada"}
              {e.lida ? " · verificada ✓" : " · aguardando verificação"}
            </span>
            <p className="text-slate-200 text-lg italic font-serif leading-relaxed pr-10">
              “{e.mensagem}”
            </p>
          </div>
          <button
            onClick={() => alternarLida(e)}
            title={e.lida ? "Desmarcar verificação" : "Marcar como verificada"}
            aria-label={e.lida ? "Desmarcar verificação" : "Marcar como verificada"}
            className={`shrink-0 w-11 h-11 rounded-xl font-black text-lg transition-all hover:scale-105 cursor-pointer ${
              e.lida
                ? "bg-emerald-500 text-white shadow-lg shadow-emerald-600/30"
                : "bg-white/5 border border-white/15 text-slate-500 hover:border-emerald-500/50 hover:text-emerald-400"
            }`}
          >
            ✓
          </button>
        </div>
      ))}
      {extras.length === 0 && <p className="text-slate-500 italic">Nenhuma sugestão extra por enquanto.</p>}
    </div>
  );
}
