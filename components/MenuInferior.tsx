"use client";

import { useEffect, useState } from "react";
import { usePathname } from "next/navigation";
import { supabase } from "@/lib/supabase";

// Menu inferior tipo aplicativo, só no celular.
// Some nas telas imersivas ou de trabalho: modo gira, admin e login.
export default function MenuInferior() {
  const caminho = usePathname();
  const [logado, setLogado] = useState(false);

  useEffect(() => {
    supabase.auth.getSession().then(({ data: { session } }) => {
      setLogado(Boolean(session));
    });
    const { data: assinatura } = supabase.auth.onAuthStateChange((_evento, session) => {
      setLogado(Boolean(session));
    });
    return () => assinatura.subscription.unsubscribe();
  }, []);

  if (
    caminho.startsWith("/admin") ||
    caminho.startsWith("/gira") ||
    caminho.startsWith("/login") ||
    caminho.startsWith("/redefinir-senha")
  ) {
    return null;
  }

  const itens = [
    { href: "/", rotulo: "Biblioteca", icone: "📚", ativo: caminho === "/" },
    {
      href: "/conhecimento",
      rotulo: "Conhecimento",
      icone: "🪘",
      ativo: caminho.startsWith("/conhecimento"),
    },
    { href: "/gira?fonte=lista", rotulo: "Modo Gira", icone: "🕯️", ativo: false },
    { href: "/playlist?fonte=lista", rotulo: "Playlist", icone: "♫", ativo: caminho.startsWith("/playlist") },
    {
      href: "/conta",
      rotulo: logado ? "Conta" : "Entrar",
      icone: "👤",
      ativo: caminho.startsWith("/conta") || caminho.startsWith("/meus-pontos"),
    },
  ];

  return (
    <nav
      aria-label="Menu principal"
      className="md:hidden fixed bottom-0 inset-x-0 z-[70] bg-[#020617]/95 backdrop-blur-xl border-t border-white/10 pb-[env(safe-area-inset-bottom)]"
    >
      <div className="grid grid-cols-5">
        {itens.map((item) => (
          <a
            key={item.rotulo}
            href={item.href}
            aria-current={item.ativo ? "page" : undefined}
            className={`flex flex-col items-center justify-center gap-0.5 min-h-16 px-0.5 py-2 text-center text-[8px] min-[380px]:text-[9px] font-black uppercase tracking-normal leading-tight ${
              item.ativo ? "text-amber-400" : "text-slate-400"
            }`}
          >
            <span className="text-lg min-[380px]:text-xl leading-none" aria-hidden="true">
              {item.icone}
            </span>
            <span className="max-w-full truncate">{item.rotulo}</span>
          </a>
        ))}
      </div>
    </nav>
  );
}
