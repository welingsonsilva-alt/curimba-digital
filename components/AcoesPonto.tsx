"use client";

import { useEffect, useState } from "react";
import {
  alternarFavorito,
  alternarListaGira,
  lerFavoritos,
  lerListaGira,
} from "@/lib/biblioteca-local";
import { linkWhatsApp } from "@/lib/cores";

interface AcoesPontoProps {
  titulo: string;
  letra: string;
  slug?: string;
  linha?: string | null;
}

export default function AcoesPonto({ titulo, letra, slug, linha }: AcoesPontoProps) {
  const [copiado, setCopiado] = useState(false);
  const [linkCopiado, setLinkCopiado] = useState(false);
  const [favorito, setFavorito] = useState(false);
  const [naLista, setNaLista] = useState(false);

  useEffect(() => {
    if (!slug) return;
    setFavorito(lerFavoritos().includes(slug));
    setNaLista(lerListaGira().includes(slug));
  }, [slug]);

  async function copiarLetra() {
    try {
      await navigator.clipboard.writeText(`${titulo}\n\n${letra}`);
      setCopiado(true);
      setTimeout(() => setCopiado(false), 2500);
    } catch {
      setCopiado(false);
    }
  }

  async function compartilhar() {
    const url = window.location.href;
    try {
      if (navigator.share) {
        await navigator.share({ title: titulo, text: titulo, url });
      } else {
        await navigator.clipboard.writeText(url);
        setLinkCopiado(true);
        setTimeout(() => setLinkCopiado(false), 2500);
      }
    } catch {
      // Compartilhamento cancelado pela pessoa nao e erro.
    }
  }

  return (
    <div className="flex flex-wrap justify-center gap-3">
      <button
        onClick={copiarLetra}
        className="bg-white/5 border border-white/10 inline-flex items-center justify-center min-h-12 md:min-h-0 px-5 py-3 rounded-xl text-[11px] md:text-[10px] font-black uppercase tracking-widest text-slate-200"
      >
        {copiado ? "Letra copiada" : "Copiar letra"}
      </button>
      {slug && (
        <>
          <button
            onClick={() => setFavorito(alternarFavorito(slug).includes(slug))}
            className={`inline-flex items-center justify-center min-h-12 md:min-h-0 px-5 py-3 rounded-xl text-[11px] md:text-[10px] font-black uppercase tracking-widest border ${favorito ? "bg-amber-500/20 border-amber-500/40 text-amber-300" : "bg-white/5 border-white/10 text-slate-200"}`}
          >
            {favorito ? "★ Favorito" : "☆ Favoritar"}
          </button>
          <button
            onClick={() => setNaLista(alternarListaGira(slug).includes(slug))}
            className={`inline-flex items-center justify-center min-h-12 md:min-h-0 px-5 py-3 rounded-xl text-[11px] md:text-[10px] font-black uppercase tracking-widest border ${naLista ? "bg-emerald-600 border-emerald-600 text-white" : "bg-white/5 border-white/10 text-slate-200"}`}
          >
            {naLista ? "Na lista da gira ✓" : "+ Lista da gira"}
          </button>
        </>
      )}
      <a
        href={linkWhatsApp(titulo, linha, slug)}
        target="_blank"
        rel="noreferrer"
        className="bg-[#25D366] inline-flex items-center justify-center min-h-12 md:min-h-0 px-5 py-3 rounded-xl text-[11px] md:text-[10px] font-black uppercase tracking-widest text-black"
      >
        WhatsApp
      </a>
      <button
        onClick={compartilhar}
        className="bg-indigo-600 inline-flex items-center justify-center min-h-12 md:min-h-0 px-5 py-3 rounded-xl text-[11px] md:text-[10px] font-black uppercase tracking-widest text-white"
      >
        {linkCopiado ? "Link copiado" : "Compartilhar"}
      </button>
    </div>
  );
}
