"use client";
import { useEffect, useState } from "react";
import { supabase } from "@/lib/supabase";

interface Usuario {
  id: string;
  email: string | null;
  nome_completo: string | null;
  tipo_acesso: string | null;
  created_at: string | null;
}

interface FavoritoContado {
  slug: string;
  total: number;
  titulo: string;
  linha: string;
}

interface AcessoDia {
  data: string;
  contador: number;
}

function formatarData(iso: string | null) {
  if (!iso) return "sem data";
  const d = new Date(iso);
  if (Number.isNaN(d.getTime())) return iso;
  return d.toLocaleDateString("pt-BR", { timeZone: "America/Sao_Paulo" });
}

function formatarDia(data: string) {
  const [ano, mes, dia] = data.split("-");
  return dia && mes && ano ? `${dia}/${mes}/${ano}` : data;
}

export default function UsuariosEAcessos() {
  const [usuarios, setUsuarios] = useState<Usuario[]>([]);
  const [acessos, setAcessos] = useState<AcessoDia[]>([]);
  const [favoritos, setFavoritos] = useState<FavoritoContado[]>([]);
  const [loading, setLoading] = useState(true);
  const [erro, setErro] = useState<string | null>(null);

  useEffect(() => {
    async function carregar() {
      const [perfis, historico, favs, pontos] = await Promise.all([
        supabase
          .from("profiles")
          .select("id, email, nome_completo, tipo_acesso, created_at")
          .order("created_at", { ascending: false }),
        supabase
          .from("acessos")
          .select("data, contador")
          .order("data", { ascending: false })
          .limit(30),
        supabase.rpc("favoritos_por_ponto"),
        supabase.from("pontos").select("slug, titulo, linha").eq("aprovado", true),
      ]);
      if (perfis.error || historico.error) {
        setErro("Não consegui carregar usuários e acessos. Tente recarregar a página.");
      } else {
        setUsuarios(perfis.data ?? []);
        setAcessos(historico.data ?? []);
        const porSlug = new Map((pontos.data ?? []).map((p) => [p.slug, p]));
        setFavoritos(
          (favs.data ?? []).slice(0, 15).map((f: { slug: string; total: number }) => ({
            slug: f.slug,
            total: Number(f.total),
            titulo: porSlug.get(f.slug)?.titulo ?? f.slug,
            linha: porSlug.get(f.slug)?.linha ?? "",
          }))
        );
      }
      setLoading(false);
    }
    carregar();
  }, []);

  const hoje = new Date().toLocaleDateString("en-CA", { timeZone: "America/Sao_Paulo" });
  const somaDesde = (dias: number) => {
    const limite = new Date(`${hoje}T00:00:00-03:00`);
    limite.setDate(limite.getDate() - (dias - 1));
    return acessos
      .filter((a) => new Date(`${a.data}T00:00:00-03:00`) >= limite)
      .reduce((soma, a) => soma + (a.contador || 0), 0);
  };
  const acessosHoje = acessos.find((a) => a.data === hoje)?.contador ?? 0;
  const maiorDia = Math.max(1, ...acessos.map((a) => a.contador || 0));
  const maiorFavorito = Math.max(1, ...favoritos.map((f) => f.total));

  if (loading) {
    return <div className="text-[10px] font-black uppercase text-slate-500 animate-pulse">Carregando usuários e acessos...</div>;
  }

  return (
    <div className="space-y-10 animate-in fade-in duration-700">
      {erro && (
        <p className="bg-red-500/10 border border-red-500/30 text-red-300 rounded-2xl px-5 py-4 text-sm font-bold">{erro}</p>
      )}

      <div className="grid grid-cols-2 md:grid-cols-4 gap-4 md:gap-6">
        {[
          { rotulo: "Contas criadas", valor: usuarios.length, icone: "👥" },
          { rotulo: "Acessos hoje", valor: acessosHoje, icone: "📈" },
          { rotulo: "Últimos 7 dias", valor: somaDesde(7), icone: "🗓️" },
          { rotulo: "Últimos 30 dias", valor: somaDesde(30), icone: "🌙" },
        ].map((cartao) => (
          <div key={cartao.rotulo} className="bg-white/5 border border-white/5 rounded-[32px] p-6 md:p-8 flex justify-between items-start">
            <div>
              <span className="text-[10px] font-black uppercase text-slate-500 tracking-widest">{cartao.rotulo}</span>
              <h4 className="text-4xl font-black mt-2 tracking-tighter text-white">{cartao.valor}</h4>
            </div>
            <div className="bg-indigo-600/10 p-3 rounded-xl text-indigo-400">{cartao.icone}</div>
          </div>
        ))}
      </div>

      <section className="bg-white/[0.02] border border-white/5 rounded-[40px] p-6 md:p-10">
        <h3 className="text-sm font-black uppercase tracking-[0.3em] text-slate-500 mb-6">Contas criadas</h3>
        {usuarios.length === 0 ? (
          <p className="text-sm text-slate-400">Nenhuma conta criada ainda.</p>
        ) : (
          <ul className="divide-y divide-white/5">
            {usuarios.map((u) => (
              <li key={u.id} className="py-4 flex flex-wrap items-center gap-x-4 gap-y-1">
                <span className="w-10 h-10 rounded-full bg-indigo-600/20 text-indigo-300 font-black flex items-center justify-center uppercase">
                  {(u.nome_completo || u.email || "?").charAt(0)}
                </span>
                <div className="min-w-0 flex-1">
                  <p className="font-bold text-white truncate">{u.nome_completo || "Sem nome"}</p>
                  <p className="text-xs text-slate-400 truncate">{u.email || "sem email"}</p>
                </div>
                <span className="text-[10px] font-black uppercase tracking-widest bg-white/5 border border-white/10 rounded-lg px-3 py-1 text-slate-300">
                  {u.tipo_acesso || "terreiro"}
                </span>
                <span className="text-xs text-slate-500">desde {formatarData(u.created_at)}</span>
              </li>
            ))}
          </ul>
        )}
      </section>

      <section className="bg-white/[0.02] border border-white/5 rounded-[40px] p-6 md:p-10">
        <h3 className="text-sm font-black uppercase tracking-[0.3em] text-slate-500 mb-2">Pontos mais favoritados</h3>
        <p className="text-xs text-slate-500 mb-6">Contagem das contas com sincronização. Quem usa sem conta guarda os favoritos só no aparelho e não entra aqui.</p>
        {favoritos.length === 0 ? (
          <p className="text-sm text-slate-400">Nenhum favorito sincronizado ainda. Conforme o pessoal criar conta e favoritar, o gráfico aparece aqui.</p>
        ) : (
          <ul className="space-y-3">
            {favoritos.map((f) => (
              <li key={f.slug} className="flex items-center gap-4">
                <div className="w-48 shrink-0 min-w-0">
                  <p className="text-sm font-bold text-white truncate">{f.titulo}</p>
                  <p className="text-[10px] font-black uppercase tracking-widest text-amber-400">{f.linha}</p>
                </div>
                <div className="flex-1 bg-white/5 rounded-full h-4 overflow-hidden">
                  <div className="h-full bg-gradient-to-r from-amber-500 to-amber-300 rounded-full" style={{ width: `${Math.max(3, (f.total / maiorFavorito) * 100)}%` }} />
                </div>
                <span className="text-sm font-black text-white w-10 text-right">★ {f.total}</span>
              </li>
            ))}
          </ul>
        )}
      </section>

      <section className="bg-white/[0.02] border border-white/5 rounded-[40px] p-6 md:p-10">
        <h3 className="text-sm font-black uppercase tracking-[0.3em] text-slate-500 mb-2">Histórico de acessos</h3>
        <p className="text-xs text-slate-500 mb-6">Aberturas da página inicial, uma vez por sessão do navegador. Inclui os testes do administrador.</p>
        {acessos.length === 0 ? (
          <p className="text-sm text-slate-400">Nenhum acesso registrado ainda.</p>
        ) : (
          <ul className="space-y-2">
            {acessos.map((a) => (
              <li key={a.data} className="flex items-center gap-4">
                <span className="text-xs font-bold text-slate-400 w-24 shrink-0">{formatarDia(a.data)}</span>
                <div className="flex-1 bg-white/5 rounded-full h-3 overflow-hidden">
                  <div
                    className="h-full bg-indigo-500 rounded-full"
                    style={{ width: `${Math.max(2, ((a.contador || 0) / maiorDia) * 100)}%` }}
                  />
                </div>
                <span className="text-sm font-black text-white w-10 text-right">{a.contador}</span>
              </li>
            ))}
          </ul>
        )}
      </section>
    </div>
  );
}
