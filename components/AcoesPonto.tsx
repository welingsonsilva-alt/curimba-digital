"use client";

import { useState } from "react";

interface AcoesPontoProps {
  titulo: string;
  letra: string;
}

export default function AcoesPonto({ titulo, letra }: AcoesPontoProps) {
  const [copiado, setCopiado] = useState(false);
  const [linkCopiado, setLinkCopiado] = useState(false);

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
        className="bg-white/5 border border-white/10 px-5 py-3 rounded-xl text-[10px] font-black uppercase tracking-widest text-slate-200"
      >
        {copiado ? "Letra copiada" : "Copiar letra"}
      </button>
      <button
        onClick={compartilhar}
        className="bg-indigo-600 px-5 py-3 rounded-xl text-[10px] font-black uppercase tracking-widest text-white"
      >
        {linkCopiado ? "Link copiado" : "Compartilhar"}
      </button>
    </div>
  );
}
