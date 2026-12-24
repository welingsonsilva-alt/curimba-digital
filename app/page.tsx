"use client";
import { useEffect, useState } from "react";
import { supabase } from "@/lib/supabase";
import { normalizarTexto, trechoDaLetra } from "@/lib/texto";
import GravadorAudio from "@/components/GravadorAudio";
import { enviarAudioSugerido, urlPublicaAudio } from "@/lib/audio";
import { urlEmbedSpotify, urlEmbedYoutube, urlSpotifyNaPlaylist } from "@/lib/embeds";
import { enviarBiblioteca, sincronizarBiblioteca } from "@/lib/sincronizacao";
import {
  alternarFavorito,
  alternarListaGira,
  lerCacheBiblioteca,
  lerFavoritos,
  lerListaGira,
  limparListaGira,
  moverNaListaGira,
  salvarCacheBiblioteca,
} from "@/lib/biblioteca-local";
import type { LinhaTrabalho, Ponto } from "@/lib/tipos";
import { corDaLinha, linkWhatsApp } from "@/lib/cores";

export default function Home() {
  const [pontos, setPontos] = useState<Ponto[]>([]);
  const [linhas, setLinhas] = useState<LinhaTrabalho[]>([]);
  const [busca, setBusca] = useState("");
  const [filtroLinha, setFiltroLinha] = useState("TODOS");
  const [filtroEntidade, setFiltroEntidade] = useState("TODAS");
  const [pontoAberto, setPontoAberto] = useState<Ponto | null>(null);
  
  const [carregando, setCarregando] = useState(true);
  const [erroCarregar, setErroCarregar] = useState("");
  const [erroEnvio, setErroEnvio] = useState("");
  const [mostrarSugestao, setMostrarSugestao] = useState(false);
  const [mostrarExtra, setMostrarExtra] = useState(false);
  
  const [extraMsg, setExtraMsg] = useState("");
  const [novaSugestao, setNovaSugestao] = useState({ titulo: "", linha: "", letra: "", link_spotify: "", sugerido_por: "" });
  const [enviando, setEnviando] = useState(false);
  const [favoritos, setFavoritos] = useState<string[]>([]);
  const [listaGira, setListaGira] = useState<string[]>([]);
  const [vista, setVista] = useState<"todos" | "favoritos" | "lista">("todos");
  const [avisoOffline, setAvisoOffline] = useState("");
  const [audioSugerido, setAudioSugerido] = useState<Blob | null>(null);
  const [usuario, setUsuario] = useState<{ nome: string; email: string; admin: boolean } | null>(null);
  const [menuAberto, setMenuAberto] = useState(false);

  async function inicializar() {
    setCarregando(true);
    setErroCarregar("");
    const [{ data: pts, error: erroPontos }, { data: lns, error: erroLinhas }] = await Promise.all([
      supabase.from("pontos").select("*").eq("aprovado", true).order("titulo"),
      supabase.from("linhas_trabalho").select("*").order("nome"),
    ]);

    if (erroPontos || erroLinhas) {
      const cache = lerCacheBiblioteca();
      if (cache && cache.pontos.length > 0) {
        setPontos(cache.pontos);
        setLinhas(cache.linhas);
        const quando = new Date(cache.salvoEm).toLocaleString("pt-BR");
        setAvisoOffline(`Sem internet agora. Mostrando a biblioteca salva neste aparelho em ${quando}.`);
      } else {
        setErroCarregar("Não consegui carregar a biblioteca agora. Confira sua internet e tente de novo.");
      }
    } else {
      setPontos(pts || []);
      setLinhas(lns || []);
      setAvisoOffline("");
      salvarCacheBiblioteca(pts || [], lns || []);
    }
    setCarregando(false);
  }

  useEffect(() => {
    setFavoritos(lerFavoritos());
    setListaGira(lerListaGira());
    supabase.auth.getSession().then(async ({ data: { session } }) => {
      if (!session) return;
      const { data: perfil } = await supabase
        .from("profiles")
        .select("nome_completo, tipo_acesso")
        .eq("id", session.user.id)
        .maybeSingle();
      const nome =
        perfil?.nome_completo?.trim() ||
        session.user.user_metadata?.nome ||
        session.user.email?.split("@")[0] ||
        "Curimbeiro";
      setUsuario({ nome, email: session.user.email || "", admin: !!perfil && ["master", "admin"].includes(perfil.tipo_acesso) });
    });
    sincronizarBiblioteca().then((resultado) => {
      if (resultado) {
        setFavoritos(resultado.favoritos);
        setListaGira(resultado.listaGira);
      }
    });
    inicializar();

    // Conta no maximo uma visita por sessao do navegador.
    if (!sessionStorage.getItem("curimba-acesso-contado")) {
      sessionStorage.setItem("curimba-acesso-contado", "1");
      const hoje = new Date().toLocaleDateString("en-CA", { timeZone: "America/Sao_Paulo" });
      supabase.rpc("incrementar_acesso", { dia_atual: hoje }).then(() => undefined);
    }
  }, []);

  const abrirLink = (url?: string | null) => {
    if (!url) return;
    const target = url.startsWith("http") ? url : "https://" + url;
    window.open(target, "_blank", "noopener,noreferrer");
  };

  const enviarExtra = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!extraMsg.trim()) return;
    setEnviando(true);
    setErroEnvio("");
    const { error } = await supabase
      .from("sugestoes_extras")
      .insert([{ mensagem: extraMsg.trim() }]);
    if (error) {
      setErroEnvio("Não consegui enviar agora. Seu texto continua aqui, tente de novo em instantes.");
    } else {
      alert("Saravá! Sugestão enviada.");
      setExtraMsg("");
      setMostrarExtra(false);
    }
    setEnviando(false);
  };

  const enviarSugestao = async (e: React.FormEvent) => {
    e.preventDefault();
    const { data: { session } } = await supabase.auth.getSession();
    if (!session) {
      window.location.href = "/conta";
      return;
    }
    setEnviando(true);
    setErroEnvio("");
    let audioPath: string | null = null;
    if (audioSugerido) {
      try {
        audioPath = await enviarAudioSugerido(audioSugerido);
      } catch {
        setErroEnvio("Não consegui enviar o áudio agora. Sua gravação continua aqui, tente de novo.");
        setEnviando(false);
        return;
      }
    }
    const { error } = await supabase.from("sugestoes_pontos").insert([{
      titulo: novaSugestao.titulo.trim(),
      linha: novaSugestao.linha,
      letra: novaSugestao.letra.trim(),
      link_spotify: novaSugestao.link_spotify.trim() || null,
      sugerido_por: novaSugestao.sugerido_por.trim() || null,
      audio_path: audioPath,
      user_id: session.user.id,
    }]);
    if (error) {
      setErroEnvio("Não consegui enviar agora. Seus dados continuam aqui, tente de novo em instantes.");
    } else {
      alert("Ponto enviado para análise!");
      setNovaSugestao({ titulo: "", linha: "", letra: "", link_spotify: "", sugerido_por: "" });
      setAudioSugerido(null);
      setMostrarSugestao(false);
    }
    setEnviando(false);
  };

  const termoBusca = normalizarTexto(busca);
  const filtrados = pontos
    .filter(p => (
      (vista === "todos" ||
        (vista === "favoritos" && p.slug !== undefined && favoritos.includes(p.slug)) ||
        (vista === "lista" && p.slug !== undefined && listaGira.includes(p.slug))) &&
      (filtroLinha === "TODOS" || p.linha === filtroLinha) &&
      (filtroEntidade === "TODAS" || (p.entidade || "") === filtroEntidade) &&
      (!termoBusca ||
        normalizarTexto(p.titulo || "").includes(termoBusca) ||
        normalizarTexto(p.linha || "").includes(termoBusca) ||
        normalizarTexto(p.entidade || "").includes(termoBusca) ||
        normalizarTexto(p.letra || "").includes(termoBusca))
    ))
    .sort((a, b) => {
      if (vista === "lista" && !termoBusca) {
        return listaGira.indexOf(a.slug || "") - listaGira.indexOf(b.slug || "");
      }
      if (!termoBusca) return 0;
      const peso = (p: Ponto) =>
        normalizarTexto(p.titulo || "").includes(termoBusca) ? 0 :
        normalizarTexto(p.linha || "").includes(termoBusca) ? 1 : 2;
      return peso(a) - peso(b);
    });

  const contagemPorLinha = new Map<string, number>();
  pontos.forEach(p => contagemPorLinha.set(p.linha, (contagemPorLinha.get(p.linha) || 0) + 1));
  const contagemPorEntidade = new Map<string, number>();
  pontos.filter(p => p.linha === filtroLinha && p.entidade).forEach(p => contagemPorEntidade.set(p.entidade as string, (contagemPorEntidade.get(p.entidade as string) || 0) + 1));
  const subpastas = [...contagemPorEntidade.entries()].sort((a, b) => a[0].localeCompare(b[0]));
  const pastas = linhas
    .filter(l => (contagemPorLinha.get(l.nome) || 0) > 0)
    .sort((a, b) => (a.ordem ?? 999) - (b.ordem ?? 999) || a.nome.localeCompare(b.nome));

  return (
    <div className="min-h-screen bg-[#020617] text-slate-200 font-sans pb-28 md:pb-10">
      
      <header className="sticky top-0 z-[80] bg-[#020617]/95 backdrop-blur-xl border-b border-white/5 px-3 py-3 md:px-6 md:py-6">
         <div className="max-w-3xl mx-auto space-y-3 md:space-y-4">
            <div className="flex justify-between items-center">
              <div className="flex items-center gap-3">
                <img src="/logo.png" className="w-10 h-10 md:w-16 md:h-16 object-contain shrink-0" alt="Logo" />
                <div>
                  <h1 className="text-[10px] font-black uppercase tracking-[0.3em] text-amber-400 leading-none mb-1">Curimba</h1>
                  <h2 className="text-xl md:text-2xl font-black uppercase italic tracking-tighter leading-none bg-gradient-to-r from-amber-200 via-amber-400 to-amber-600 bg-clip-text text-transparent">Digital</h2>
                <p className="hidden sm:block text-[9px] text-slate-500 uppercase tracking-widest mt-1">Biblioteca de pontos de Umbanda</p>
                </div>
              </div>
              <div className="flex gap-2 items-center relative">
                {usuario ? (
                  <>
                    <button
                      onClick={() => setMenuAberto((atual) => !atual)}
                      className="flex items-center gap-2 min-h-11 bg-white/5 border border-white/10 pl-1.5 pr-3 py-1.5 rounded-full transition-all duration-200 hover:scale-105 hover:bg-white/10"
                    >
                      <span className="w-7 h-7 rounded-full bg-indigo-600 text-white flex items-center justify-center text-xs font-black uppercase">
                        {usuario.nome.charAt(0)}
                      </span>
                      <span className="text-left leading-none hidden sm:block">
                        <span className="block text-[10px] font-black text-white max-w-[110px] truncate">{usuario.nome}</span>
                        <span className="block text-[8px] text-emerald-400 font-bold mt-0.5">● logado</span>
                      </span>
                      <span className="text-slate-400 text-xs">▾</span>
                    </button>
                    {menuAberto && (
                      <div className="absolute right-0 top-full mt-2 w-64 bg-[#0B1120] border border-white/10 rounded-2xl shadow-2xl p-2 z-[90]">
                        <div className="px-4 py-3 border-b border-white/5 mb-1">
                          <p className="text-sm font-black text-white truncate">{usuario.nome}</p>
                          <p className="text-xs text-slate-500 truncate">{usuario.email}</p>
                          <p className="text-[10px] text-slate-500 mt-1">
                            ★ {favoritos.length} favorito(s) · ♫ {listaGira.length} na lista da gira
                          </p>
                        </div>
                        {usuario.admin && (
                          <a href="/admin" className="block px-4 py-3 rounded-xl text-sm font-bold text-amber-300 transition-all hover:bg-amber-500/10 hover:translate-x-1">🛡️ Painel do administrador</a>
                        )}
                        <a href="/meus-pontos" className="block px-4 py-3 rounded-xl text-sm text-slate-200 transition-all hover:bg-white/5 hover:translate-x-1">📚 Meus pontos</a>
                        <button onClick={() => { setVista("favoritos"); setMenuAberto(false); }} className="w-full text-left px-4 py-3 rounded-xl text-sm text-slate-200 transition-all hover:bg-white/5 hover:translate-x-1">★ Pontos favoritos</button>
                        <a href="/playlist?fonte=favoritos" className="block px-4 py-3 rounded-xl text-sm text-slate-200 transition-all hover:bg-white/5 hover:translate-x-1">♫ Playlist dos favoritos</a>
                        <a href="/playlist?fonte=lista" className="block px-4 py-3 rounded-xl text-sm text-slate-200 transition-all hover:bg-white/5 hover:translate-x-1">▶ Playlist da gira</a>
                        <a href="/gira?fonte=lista" className="block px-4 py-3 rounded-xl text-sm text-slate-200 transition-all hover:bg-white/5 hover:translate-x-1">🕯️ Modo gira</a>
                        <a href="/conta" className="block px-4 py-3 rounded-xl text-sm text-slate-200 transition-all hover:bg-white/5 hover:translate-x-1">⚙️ Minha conta</a>
                        <button
                          onClick={async () => {
                            await supabase.auth.signOut();
                            setUsuario(null);
                            setMenuAberto(false);
                          }}
                          className="w-full text-left px-4 py-3 rounded-xl text-sm text-red-400 transition-all hover:bg-red-500/10 hover:translate-x-1"
                        >
                          🚪 Sair
                        </button>
                      </div>
                    )}
                  </>
                ) : (
                  <a href="/conta" className="inline-flex items-center min-h-11 bg-white/5 border border-white/10 px-3 py-2 rounded-xl text-[10px] font-black uppercase text-slate-300 transition-all duration-200 hover:scale-105 hover:bg-white/10 hover:text-white">Entrar</a>
                )}
                <a href="/conhecimento" className="hidden md:inline-flex items-center min-h-11 bg-amber-500/10 border border-amber-500/30 px-3 py-2 rounded-xl text-[9px] font-black uppercase text-amber-300 transition-all duration-200 hover:scale-105 hover:bg-amber-500/20">🪘 Conhecimento</a>
                <button onClick={() => { setErroEnvio(""); setMostrarExtra(true); }} className="hidden md:inline-flex items-center min-h-11 bg-white/5 border border-white/10 px-3 py-2 rounded-xl text-[9px] font-black uppercase text-slate-400">Melhorias</button>
                <button onClick={async () => {
                  const { data: { session } } = await supabase.auth.getSession();
                  if (!session) { window.location.href = "/conta"; return; }
                  setErroEnvio(""); setMostrarSugestao(true);
                }} className="min-h-11 bg-indigo-600 px-3 md:px-4 py-2 rounded-xl text-[10px] md:text-[9px] font-black uppercase text-white shadow-lg shadow-indigo-600/20 transition-all duration-200 hover:scale-105 hover:bg-indigo-500">Indicar Ponto +</button>
              </div>
            </div>
            <div className="flex gap-2 h-12 md:h-11">
               <input placeholder="Procurar ponto ou trecho da letra..." value={busca} onChange={e => setBusca(e.target.value)} className="flex-1 min-w-0 bg-white/[0.04] border border-white/10 px-4 rounded-2xl md:rounded-xl outline-none text-base md:text-sm focus:border-indigo-500/50" />
            </div>
            <nav aria-label="Pastas por orixá e entidade" className="sem-scrollbar flex flex-nowrap md:flex-wrap gap-1.5 overflow-x-auto md:overflow-visible -mx-3 px-3 md:mx-0 md:px-0 pb-1 md:pb-0">
              <button onClick={() => { setFiltroLinha("TODOS"); setFiltroEntidade("TODAS"); setVista("todos"); }} className={`flex shrink-0 items-center gap-1.5 min-h-11 md:min-h-0 px-4 md:px-3 py-1.5 rounded-full border transition-all duration-200 hover:scale-105 cursor-pointer ${filtroLinha === "TODOS" ? "bg-indigo-600 border-indigo-500 text-white shadow-lg shadow-indigo-600/30" : "bg-white/[0.04] border-white/10 text-slate-300 hover:bg-white/10"}`}>
                <span className="text-[11px] md:text-[10px] font-black uppercase tracking-widest whitespace-nowrap">Todos</span>
                <span className={`text-[9px] font-bold ${filtroLinha === "TODOS" ? "text-indigo-200" : "text-slate-500"}`}>({pontos.length})</span>
              </button>
              {pastas.map(l => (
                <button key={l.id} onClick={() => { setFiltroLinha(l.nome); setFiltroEntidade("TODAS"); setVista("todos"); }} className={`flex shrink-0 items-center gap-1.5 min-h-11 md:min-h-0 px-4 md:px-3 py-1.5 rounded-full border transition-all duration-200 hover:scale-105 cursor-pointer ${filtroLinha === l.nome ? "bg-indigo-600 border-indigo-500 text-white shadow-lg shadow-indigo-600/30" : "bg-white/[0.04] border-white/10 text-slate-300 hover:bg-white/10"}`}>
                  <span className="text-[11px] md:text-[10px] font-black uppercase tracking-widest whitespace-nowrap">{l.nome}</span>
                  <span className={`text-[9px] font-bold ${filtroLinha === l.nome ? "text-indigo-200" : "text-slate-500"}`}>({contagemPorLinha.get(l.nome)})</span>
                </button>
              ))}
            </nav>
            {filtroLinha !== "TODOS" && subpastas.length > 0 && (
              <div className="ml-2 pl-4 border-l-2 border-dashed border-amber-500/50 bg-amber-500/[0.04] rounded-r-2xl py-2 pr-2">
                <p className="text-[9px] font-black uppercase tracking-[0.25em] text-amber-400/80 mb-1.5">↳ Entidades de {filtroLinha}</p>
                <nav aria-label="Subpastas por entidade" className="sem-scrollbar flex flex-nowrap md:flex-wrap gap-1.5 overflow-x-auto md:overflow-visible pb-1 md:pb-0">
                  <button onClick={() => setFiltroEntidade("TODAS")} className={`shrink-0 whitespace-nowrap inline-flex items-center min-h-11 md:min-h-0 px-3 md:px-2.5 py-1 rounded-lg border text-[11px] md:text-[10px] font-bold transition-all duration-200 hover:scale-105 cursor-pointer ${filtroEntidade === "TODAS" ? "bg-amber-500 border-amber-400 text-black" : "bg-transparent border-dashed border-amber-500/50 text-amber-200 hover:bg-amber-500/10"}`}>Todas</button>
                  {subpastas.map(([nome, qtd]) => (
                    <button key={nome} onClick={() => setFiltroEntidade(nome)} className={`shrink-0 whitespace-nowrap inline-flex items-center min-h-11 md:min-h-0 px-3 md:px-2.5 py-1 rounded-lg border text-[11px] md:text-[10px] font-bold transition-all duration-200 hover:scale-105 cursor-pointer ${filtroEntidade === nome ? "bg-amber-500 border-amber-400 text-black" : "bg-transparent border-dashed border-amber-500/50 text-amber-200 hover:bg-amber-500/10"}`}>{nome} <span className="opacity-60">({qtd})</span></button>
                  ))}
                </nav>
              </div>
            )}
            <div className="sem-scrollbar flex flex-nowrap md:flex-wrap gap-2 overflow-x-auto md:overflow-visible -mx-3 px-3 md:mx-0 md:px-0 pb-1 md:pb-0">
              <button onClick={() => setVista("todos")} className={`shrink-0 whitespace-nowrap inline-flex items-center min-h-11 md:min-h-0 px-4 py-2 rounded-xl text-[10px] md:text-[9px] font-black uppercase transition-all duration-200 hover:scale-105 hover:brightness-125 cursor-pointer ${vista === "todos" ? "bg-indigo-600 text-white" : "bg-white/5 border border-white/10 text-slate-400"}`}>Todos</button>
              <button onClick={() => setVista("favoritos")} className={`shrink-0 whitespace-nowrap inline-flex items-center min-h-11 md:min-h-0 px-4 py-2 rounded-xl text-[10px] md:text-[9px] font-black uppercase transition-all duration-200 hover:scale-105 hover:brightness-125 cursor-pointer ${vista === "favoritos" ? "bg-indigo-600 text-white" : "bg-white/5 border border-white/10 text-slate-400"}`}>★ Favoritos ({favoritos.length})</button>
              <button onClick={() => setVista("lista")} className={`shrink-0 whitespace-nowrap inline-flex items-center min-h-11 md:min-h-0 px-4 py-2 rounded-xl text-[10px] md:text-[9px] font-black uppercase transition-all duration-200 hover:scale-105 hover:brightness-125 cursor-pointer ${vista === "lista" ? "bg-indigo-600 text-white" : "bg-white/5 border border-white/10 text-slate-400"}`}>Lista da gira ({listaGira.length})</button>
              {listaGira.length > 0 && (
                <>
                  <a href="/gira?fonte=lista" className="shrink-0 whitespace-nowrap inline-flex items-center min-h-11 md:min-h-0 px-4 py-2 rounded-xl text-[10px] md:text-[9px] font-black uppercase bg-emerald-600 text-white transition-all duration-200 hover:scale-105 hover:bg-emerald-500 hover:shadow-lg hover:shadow-emerald-600/40">▶ Modo gira</a>
                  <a href="/playlist?fonte=lista" className="shrink-0 whitespace-nowrap inline-flex items-center min-h-11 md:min-h-0 px-4 py-2 rounded-xl text-[10px] md:text-[9px] font-black uppercase bg-red-600 text-white transition-all duration-200 hover:scale-105 hover:bg-red-500 hover:shadow-lg hover:shadow-red-600/40">♫ Ouvir playlist</a>
                </>
              )}
              <button onClick={() => { setErroEnvio(""); setMostrarExtra(true); }} className="md:hidden shrink-0 whitespace-nowrap inline-flex items-center min-h-11 px-4 py-2 rounded-xl text-[10px] font-black uppercase bg-white/5 border border-white/10 text-slate-400">Melhorias</button>
              {favoritos.length > 0 && (
                <a href="/playlist?fonte=favoritos" className="shrink-0 whitespace-nowrap inline-flex items-center min-h-11 md:min-h-0 px-4 py-2 rounded-xl text-[10px] md:text-[9px] font-black uppercase bg-white/5 border border-white/10 text-slate-300">♫ Playlist dos favoritos</a>
              )}
            </div>
         </div>
      </header>

      <main className="max-w-3xl mx-auto px-3 md:px-4 mt-4 md:mt-6 grid gap-2">
        {avisoOffline && (
          <p className="text-center text-amber-300 text-xs bg-amber-500/10 border border-amber-500/20 rounded-xl px-4 py-3">{avisoOffline}</p>
        )}
        {vista === "lista" && listaGira.length > 0 && (
          <div className="flex justify-between items-center px-1 py-2">
            <p className="text-slate-400 text-xs">Ordem da gira. Use as setas para ajustar.</p>
            <button onClick={() => {
              const proximos = limparListaGira();
              setListaGira(proximos);
              enviarBiblioteca(favoritos, proximos);
            }} className="text-red-400 text-[10px] font-black uppercase min-h-11 px-2">Limpar lista</button>
          </div>
        )}
        {carregando && (
          <p className="text-center text-slate-400 text-sm py-16 animate-pulse">Carregando a biblioteca...</p>
        )}
        {!carregando && erroCarregar && (
          <div className="text-center py-16 space-y-4">
            <p className="text-slate-300 text-sm">{erroCarregar}</p>
            <button onClick={inicializar} className="bg-indigo-600 px-5 py-3 rounded-xl text-[10px] font-black uppercase text-white">Tentar de novo</button>
          </div>
        )}
        {!carregando && !erroCarregar && filtrados.length === 0 && (
          <p className="text-center text-slate-400 text-sm py-16">
            {vista === "favoritos" ? "Nenhum favorito ainda. Toque na estrela de um ponto para guardar aqui." :
             vista === "lista" ? "Sua lista da gira está vazia. Toque em + Gira nos pontos do trabalho." :
             "Nenhum ponto encontrado para essa busca."}
          </p>
        )}
        {!carregando && !erroCarregar && filtrados.map(p => (
          <div key={p.id} style={{ borderLeft: `3px solid ${corDaLinha(p.linha)}` }} className="group bg-white/[0.02] border border-white/5 p-3 md:p-4 rounded-2xl hover:bg-white/[0.04] hover:shadow-lg hover:shadow-black/40 transition-all flex justify-between items-center gap-3">
            <button onClick={() => setPontoAberto(p)} className="flex-1 text-left min-w-0 min-h-11 py-1">
              <span style={{ color: corDaLinha(p.linha) }} className="text-[9px] md:text-[8px] font-black uppercase tracking-widest block mb-1">{p.linha}{p.entidade ? ` · ${p.entidade}` : ""}</span>
              <h3 className="font-bold text-slate-100 text-base md:text-[15px] leading-snug">{p.titulo}</h3>
              {termoBusca && trechoDaLetra(p.letra || "", busca) && (
                <p className="text-slate-400 text-xs italic mt-1">“{trechoDaLetra(p.letra || "", busca)}”</p>
              )}
            </button>
            <div className="flex items-center gap-1 md:gap-2 shrink-0">
              {vista === "lista" && (
                <>
                  <button aria-label="Subir na lista" onClick={() => {
                    const proximos = moverNaListaGira(p.slug || "", -1);
                    setListaGira(proximos);
                    enviarBiblioteca(favoritos, proximos);
                  }} className="text-slate-300 w-11 h-11 grid place-items-center text-lg">↑</button>
                  <button aria-label="Descer na lista" onClick={() => {
                    const proximos = moverNaListaGira(p.slug || "", 1);
                    setListaGira(proximos);
                    enviarBiblioteca(favoritos, proximos);
                  }} className="text-slate-300 w-11 h-11 grid place-items-center text-lg">↓</button>
                </>
              )}
              <button
                aria-label={p.slug !== undefined && favoritos.includes(p.slug) ? "Remover dos favoritos" : "Favoritar"}
                onClick={() => {
                  const proximos = alternarFavorito(p.slug || "");
                  setFavoritos(proximos);
                  enviarBiblioteca(proximos, listaGira);
                }}
                className={`text-xl md:text-lg leading-none w-11 h-11 md:w-auto md:h-auto grid place-items-center p-1 rounded-full transition-all duration-200 hover:scale-125 hover:bg-amber-400/10 cursor-pointer ${p.slug !== undefined && favoritos.includes(p.slug) ? "text-amber-400" : "text-slate-600 hover:text-amber-300"}`}
              >★</button>
              <button
                onClick={() => {
                  const proximos = alternarListaGira(p.slug || "");
                  setListaGira(proximos);
                  enviarBiblioteca(favoritos, proximos);
                }}
                className={`min-h-11 md:min-h-0 px-3 md:px-2.5 py-1.5 rounded-lg text-[9px] md:text-[8px] font-black uppercase whitespace-nowrap transition-all duration-200 hover:scale-105 hover:brightness-150 cursor-pointer ${p.slug !== undefined && listaGira.includes(p.slug) ? "bg-emerald-600 text-white" : "bg-white/5 border border-white/10 text-slate-400"}`}
              >{p.slug !== undefined && listaGira.includes(p.slug) ? "Na gira ✓" : "+ Gira"}</button>
            <div className="flex gap-1 md:gap-2.5 items-center">
              {p.audio_path && <span title="Tem áudio gravado" className="text-base">🎙️</span>}
              {p.link_youtube && <button aria-label="Ouvir no YouTube" title="Ouvir no YouTube" onClick={() => abrirLink(p.link_youtube)} className="w-11 h-11 md:w-auto md:h-auto grid place-items-center p-1.5 rounded-full transition-all duration-200 hover:bg-red-600/20 hover:scale-125 hover:shadow-lg hover:shadow-red-600/30 cursor-pointer"><svg className="w-6 h-6 md:w-5 md:h-5 text-red-600 fill-current opacity-80" viewBox="0 0 24 24"><path d="M19.615 3.184c-3.604-.246-11.631-.245-15.23 0-3.897.266-4.356 2.62-4.385 8.816.029 6.185.484 8.549 4.385 8.816 3.6.245 11.626.246 15.23 0 3.897-.266 4.356-2.62 4.385-8.816-.029-6.185-.484-8.549-4.385-8.816zm-10.615 12.816v-8l8 4-8 4z"/></svg></button>}
              {p.link_spotify && <button aria-label="Ouvir no Spotify" title="Ouvir no Spotify" onClick={() => abrirLink(urlSpotifyNaPlaylist(p.link_spotify))} className="w-11 h-11 md:w-auto md:h-auto grid place-items-center p-1.5 rounded-full transition-all duration-200 hover:bg-green-500/20 hover:scale-125 hover:shadow-lg hover:shadow-green-500/30 cursor-pointer"><svg className="w-6 h-6 md:w-5 md:h-5 text-green-500 fill-current opacity-80" viewBox="0 0 24 24"><path d="M12 0C5.373 0 0 5.373 0 12s5.373 12 12 12 12-5.373 12-12S18.627 0 12 0zm5.508 17.302c-.219.359-.687.474-1.046.255-2.898-1.771-6.547-2.171-10.843-1.187-.412.095-.824-.162-.919-.573-.094-.412.163-.824.573-.919 4.707-1.074 8.745-.614 12.02 1.39.359.22.474.688.255 1.046l-.04.089zm1.47-3.253c-.276.449-.863.593-1.312.317-3.317-2.039-8.373-2.634-12.298-1.442-.505.153-1.036-.133-1.189-.638-.153-.505.133-1.036.638-1.189 4.49-1.362 10.063-.699 13.884 1.649.449.276.593.863.317 1.312l-.04.091zm.126-3.41c-3.98-2.362-10.539-2.578-14.331-1.425-.61.185-1.251-.167-1.436-.777-.185-.61.167-1.251.777-1.436 4.354-1.321 11.583-1.066 16.155 1.646.549.326.73 1.039.404 1.588-.326.549-1.039.73-1.588.404l-.001-.001z"/></svg></button>}
            </div>
            </div>
          </div>
        ))}
      </main>

      {pontoAberto && (
        <div className="fixed inset-0 z-[100] bg-black/95 flex items-end sm:items-center justify-center sm:p-4">
          <div className="bg-[#0B1120] border-t sm:border border-white/10 rounded-t-[2.5rem] sm:rounded-[2.5rem] w-full max-w-lg max-h-[94dvh] sm:max-h-[90vh] overflow-hidden flex flex-col">
            <div className="p-5 md:p-6 border-b border-white/5 text-center relative">
              <button aria-label="Fechar" onClick={() => setPontoAberto(null)} className="absolute right-3 top-3 md:right-6 md:top-6 w-11 h-11 grid place-items-center rounded-full bg-white/5 text-slate-300 text-xl">✕</button>
              <span style={{ color: corDaLinha(pontoAberto.linha) }} className="text-[9px] font-black uppercase tracking-widest mb-1 block">{pontoAberto.linha}{pontoAberto.entidade ? ` · ${pontoAberto.entidade}` : ""}</span>
              <h2 translate="no" className="notranslate text-lg md:text-lg font-black italic uppercase text-white px-10">{pontoAberto.titulo}</h2>
            </div>
            <div className="p-5 md:p-8 overflow-y-auto flex-1 text-center bg-slate-950/20 pb-[max(1.25rem,env(safe-area-inset-bottom))] md:pb-8">
              
              <div className="flex justify-center gap-8 mb-10 mt-2">
                {pontoAberto.link_youtube && (
                  <button onClick={() => abrirLink(pontoAberto.link_youtube)} className="flex flex-col items-center gap-2 group bg-transparent border-none cursor-pointer">
                    <div className="w-14 h-14 bg-red-600 rounded-full flex items-center justify-center shadow-lg shadow-red-600/20 group-hover:scale-110 transition-transform">
                      <svg className="w-8 h-8 text-white fill-current" viewBox="0 0 24 24"><path d="M19.615 3.184c-3.604-.246-11.631-.245-15.23 0-3.897.266-4.356 2.62-4.385 8.816.029 6.185.484 8.549 4.385 8.816 3.6.245 11.626.246 15.23 0 3.897-.266 4.356-2.62 4.385-8.816-.029-6.185-.484-8.549-4.385-8.816zm-10.615 12.816v-8l8 4-8 4z"/></svg>
                    </div>
                    <span className="text-[8px] font-black text-slate-500 uppercase tracking-widest">YouTube</span>
                  </button>
                )}
                {pontoAberto.link_spotify && (
                  <button onClick={() => abrirLink(urlSpotifyNaPlaylist(pontoAberto.link_spotify))} className="flex flex-col items-center gap-2 group bg-transparent border-none cursor-pointer">
                    <div className="w-14 h-14 bg-[#1DB954] rounded-full flex items-center justify-center shadow-lg shadow-green-500/20 group-hover:scale-110 transition-transform">
                      <svg className="w-8 h-8 text-white fill-current" viewBox="0 0 24 24"><path d="M12 0C5.373 0 0 5.373 0 12s5.373 12 12 12 12-5.373 12-12S18.627 0 12 0zm5.508 17.302c-.219.359-.687.474-1.046.255-2.898-1.771-6.547-2.171-10.843-1.187-.412.095-.824-.162-.919-.573-.094-.412.163-.824.573-.919 4.707-1.074 8.745-.614 12.02 1.39.359.22.474.688.255 1.046l-.04.089zm1.47-3.253c-.276.449-.863.593-1.312.317-3.317-2.039-8.373-2.634-12.298-1.442-.505.153-1.036-.133-1.189-.638-.153-.505.133-1.036.638-1.189 4.49-1.362 10.063-.699 13.884 1.649.449.276.593.863.317 1.312l-.04.091zm.126-3.41c-3.98-2.362-10.539-2.578-14.331-1.425-.61.185-1.251-.167-1.436-.777-.185-.61.167-1.251.777-1.436 4.354-1.321 11.583-1.066 16.155 1.646.549.326.73 1.039.404 1.588-.326.549-1.039.73-1.588.404l-.001-.001z"/></svg>
                    </div>
                    <span className="text-[8px] font-black text-slate-500 uppercase tracking-widest">Spotify</span>
                  </button>
                )}
              </div>

              {urlEmbedYoutube(pontoAberto.link_youtube) && (
                <iframe
                  src={urlEmbedYoutube(pontoAberto.link_youtube) || undefined}
                  title={pontoAberto.titulo}
                  allow="accelerometer; autoplay; encrypted-media; picture-in-picture"
                  allowFullScreen
                  className="w-full aspect-video rounded-2xl border-0 mb-8"
                />
              )}
              {urlEmbedSpotify(pontoAberto.link_spotify) && (
                <iframe
                  src={urlEmbedSpotify(pontoAberto.link_spotify) || undefined}
                  title={pontoAberto.titulo}
                  allow="autoplay; clipboard-write; encrypted-media; fullscreen; picture-in-picture"
                  loading="lazy"
                  className="w-full h-[152px] rounded-2xl border-0 mb-8"
                />
              )}
              {urlPublicaAudio(pontoAberto.audio_path) && (
                <audio controls src={urlPublicaAudio(pontoAberto.audio_path) || undefined} className="w-full mb-8" />
              )}
              <pre translate="no" className="notranslate whitespace-pre-wrap font-serif text-xl md:text-lg italic leading-relaxed text-slate-100 pb-6">
                {pontoAberto.letra}
              </pre>
              <div className="flex flex-wrap justify-center gap-3 mb-10">
                <a href={linkWhatsApp(pontoAberto.titulo, pontoAberto.linha, pontoAberto.slug)} target="_blank" rel="noreferrer" className="inline-flex items-center min-h-12 bg-[#25D366] px-5 py-3 rounded-xl text-[11px] md:text-[10px] font-black uppercase tracking-widest text-black">
                  Enviar no WhatsApp
                </a>
                {pontoAberto.slug && (
                  <a href={`/ponto/${pontoAberto.slug}`} className="inline-flex items-center min-h-12 bg-white/5 border border-white/10 px-5 py-3 rounded-xl text-[11px] md:text-[10px] font-black uppercase tracking-widest text-slate-300">
                    Abrir página do ponto
                  </a>
                )}
              </div>
            </div>
          </div>
        </div>
      )}

      {mostrarExtra && (
        <div className="fixed inset-0 z-[110] bg-black/95 flex items-center justify-center p-4">
          <form onSubmit={enviarExtra} className="bg-[#0B1120] border border-white/10 rounded-[2rem] w-full max-w-md p-8 flex flex-col gap-6">
              <div className="flex justify-between items-center"><h2 className="text-lg font-black uppercase italic text-white tracking-tighter">Sugestão</h2><button type="button" onClick={() => setMostrarExtra(false)} className="text-slate-500 text-2xl">✕</button></div>
              <textarea required placeholder="Como podemos melhorar?" value={extraMsg} onChange={e => setExtraMsg(e.target.value)} className="w-full bg-white/5 border border-white/10 p-5 rounded-2xl text-white text-sm outline-none resize-none h-40" />
              {erroEnvio && <p className="text-red-400 text-sm">{erroEnvio}</p>}
              <button type="submit" disabled={enviando || !extraMsg.trim()} className="bg-indigo-600 py-4 rounded-xl text-white font-black uppercase text-[10px] tracking-widest disabled:opacity-50">{enviando ? "ENVIANDO..." : "ENVIAR FEEDBACK"}</button>
          </form>
        </div>
      )}

      {mostrarSugestao && (
        <div className="fixed inset-0 z-[110] bg-black/95 flex items-center justify-center p-4">
          <form onSubmit={enviarSugestao} className="bg-[#0B1120] border border-white/10 rounded-[2rem] w-full max-w-md p-8 flex flex-col gap-4 max-h-[92vh] overflow-y-auto">
            <div className="flex justify-between items-center"><h2 className="text-lg font-black uppercase italic text-white tracking-tighter">Indicar Ponto</h2><button type="button" onClick={() => setMostrarSugestao(false)} className="text-slate-500 text-2xl">✕</button></div>
            <input required placeholder="Título do Ponto" value={novaSugestao.titulo} onChange={e => setNovaSugestao({...novaSugestao, titulo: e.target.value})} className="w-full bg-white/5 border border-white/10 p-4 rounded-xl text-white text-sm outline-none" />
            <select required value={novaSugestao.linha} onChange={e => setNovaSugestao({...novaSugestao, linha: e.target.value})} className="w-full bg-white/5 border border-white/10 p-4 rounded-xl text-white text-[10px] font-black uppercase outline-none">
              <option value="">Selecione a Linha</option>
              {linhas.map(l => <option key={l.id} value={l.nome} className="bg-slate-900">{l.nome}</option>)}
            </select>
            <textarea required rows={5} placeholder="Letra do ponto..." value={novaSugestao.letra} onChange={e => setNovaSugestao({...novaSugestao, letra: e.target.value})} className="w-full bg-white/5 border border-white/10 p-5 rounded-2xl text-white text-sm outline-none resize-none" />
            <input placeholder="Link do Spotify (opcional)" value={novaSugestao.link_spotify} onChange={e => setNovaSugestao({...novaSugestao, link_spotify: e.target.value})} className="w-full bg-white/5 border border-white/10 p-4 rounded-xl text-white text-sm outline-none" />
            <GravadorAudio audio={audioSugerido} onChange={setAudioSugerido} />
            <input placeholder="Seu nome (opcional)" value={novaSugestao.sugerido_por} onChange={e => setNovaSugestao({...novaSugestao, sugerido_por: e.target.value})} className="w-full bg-white/5 border border-white/10 p-4 rounded-xl text-white text-sm outline-none" />
            {erroEnvio && <p className="text-red-400 text-sm">{erroEnvio}</p>}
            <button type="submit" disabled={enviando} className="bg-indigo-600 py-4 rounded-xl text-white font-black uppercase text-[10px] tracking-widest disabled:opacity-50">{enviando ? "ENVIANDO..." : "ENVIAR PONTO"}</button>
          </form>
        </div>
      )}

    </div>
  );
}