import type { Metadata } from "next";
import Link from "next/link";
import { corDaLinha } from "@/lib/cores";
import {
  FUNDAMENTOS,
  GLOSSARIO,
  LINHAS_CONHECIMENTO,
  TOQUES,
  urlDaApostila,
  type ConhecimentoItem,
} from "@/lib/conhecimento";
import { supabase } from "@/lib/supabase";

// Apostilas, livros e informações vêm do banco e mudam pelo painel,
// então a página é montada a cada visita.
export const dynamic = "force-dynamic";

export const metadata: Metadata = {
  title: "Área de Conhecimento | Curimba Digital",
  description:
    "Fundamentos da curimba, orixás e entidades, toques e ritmos, livros indicados, apostilas de estudo e glossário.",
};

async function carregarItens(): Promise<ConhecimentoItem[]> {
  const { data, error } = await supabase
    .from("conhecimento_itens")
    .select("*")
    .eq("publicado", true)
    .order("ordem", { ascending: true })
    .order("criado_em", { ascending: true });
  if (error || !data) return [];
  return data as ConhecimentoItem[];
}

function TituloSecao({ children }: { children: React.ReactNode }) {
  return (
    <h2 className="text-lg md:text-xl font-black uppercase italic tracking-tight text-white">
      <span className="text-amber-400">◆</span> {children}
    </h2>
  );
}

export default async function Conhecimento() {
  const itens = await carregarItens();
  const livros = itens.filter((i) => i.tipo === "livro");
  const apostilas = itens.filter((i) => i.tipo === "apostila");
  const informacoes = itens.filter((i) => i.tipo === "informacao");
  // Textos editáveis no painel: seção Fundamentos, Toques ou Glossário.
  // Sem itens da seção no banco, valem os textos estáticos de reserva.
  const porSecao = (secao: string) =>
    informacoes.filter((i) => (i.secao ?? "").trim() === secao);
  const fundamentosBanco = porSecao("Fundamentos");
  const toquesBanco = porSecao("Toques");
  const glossarioBanco = porSecao("Glossário");
  const outrasInformacoes = informacoes.filter(
    (i) => !["Fundamentos", "Toques", "Glossário"].includes((i.secao ?? "").trim())
  );
  const fundamentos =
    fundamentosBanco.length > 0
      ? fundamentosBanco.map((i) => ({
          titulo: i.titulo,
          paragrafos: (i.descricao ?? "").split(/\n\s*\n/).filter(Boolean),
          imagem_url: i.imagem_url,
        }))
      : FUNDAMENTOS.map((f) => ({ ...f, imagem_url: null as string | null }));
  const toques =
    toquesBanco.length > 0
      ? toquesBanco.map((i) => ({ nome: i.titulo, descricao: i.descricao ?? "" }))
      : TOQUES;
  const glossario =
    glossarioBanco.length > 0
      ? glossarioBanco.map((i) => ({ termo: i.titulo, explicacao: i.descricao ?? "" }))
      : GLOSSARIO;

  const secoes = [
    { href: "#fundamentos", rotulo: "Fundamentos" },
    { href: "#linhas", rotulo: "Orixás e entidades" },
    { href: "#toques", rotulo: "Toques e ritmos" },
    ...(livros.length > 0 ? [{ href: "#livros", rotulo: "Livros indicados" }] : []),
    ...(apostilas.length > 0 ? [{ href: "#apostilas", rotulo: "Apostilas" }] : []),
    { href: "#glossario", rotulo: "Glossário" },
  ];
  return (
    <div className="min-h-screen bg-[#020617] text-slate-200 font-sans pb-28 md:pb-12">
      <header className="sticky top-0 z-[80] bg-[#020617]/95 backdrop-blur-xl border-b border-white/5 px-3 py-3 md:px-6 md:py-6">
        <div className="max-w-3xl mx-auto flex items-center justify-between gap-3">
          <div className="flex items-center gap-3 min-w-0">
            {/* eslint-disable-next-line @next/next/no-img-element */}
            <img src="/logo.png" className="w-10 h-10 md:w-14 md:h-14 object-contain shrink-0" alt="Logo" />
            <div className="min-w-0">
              <p className="text-[10px] font-black uppercase tracking-[0.3em] text-amber-400 leading-none mb-1">
                Curimba Digital
              </p>
              <h1 className="text-xl md:text-2xl font-black uppercase italic tracking-tighter leading-none bg-gradient-to-r from-amber-200 via-amber-400 to-amber-600 bg-clip-text text-transparent">
                Conhecimento
              </h1>
            </div>
          </div>
          <Link
            href="/"
            className="shrink-0 inline-flex items-center min-h-11 bg-white/5 border border-white/10 px-3 py-2 rounded-xl text-[10px] font-black uppercase text-slate-300 transition-all duration-200 hover:bg-white/10 hover:text-white"
          >
            📚 Biblioteca
          </Link>
        </div>
      </header>

      <main className="max-w-3xl mx-auto px-3 md:px-4 mt-4 md:mt-6 space-y-10">
        <div className="space-y-4">
          <p className="text-sm md:text-base leading-relaxed text-slate-300">
            Um espaço para estudar a curimba com calma: fundamentos, linhas de
            trabalho, toques e livros indicados. Tudo simples, para quem está
            começando e para quem já toca e quer revisar.
          </p>
          <p className="text-xs leading-relaxed text-amber-200 bg-amber-500/10 border border-amber-500/25 rounded-2xl px-4 py-3">
            <strong>Textos em rascunho.</strong> Esta área ainda está em
            revisão de fundamento. Nada aqui substitui o ensinamento da sua
            casa e dos seus mais velhos: cada terreiro tem o seu fundamento, e
            é ele que deve ser seguido.
          </p>
          <nav
            aria-label="Seções do conhecimento"
            className="sem-scrollbar flex flex-nowrap md:flex-wrap gap-1.5 overflow-x-auto md:overflow-visible -mx-3 px-3 md:mx-0 md:px-0 pb-1 md:pb-0"
          >
            {secoes.map((secao) => (
              <a
                key={secao.href}
                href={secao.href}
                className="shrink-0 whitespace-nowrap inline-flex items-center min-h-11 md:min-h-0 px-4 md:px-3 py-1.5 rounded-full border bg-white/[0.04] border-white/10 text-slate-300 text-[11px] md:text-[10px] font-black uppercase tracking-widest transition-all duration-200 hover:bg-white/10 hover:text-white"
              >
                {secao.rotulo}
              </a>
            ))}
          </nav>
        </div>

        <section id="fundamentos" className="space-y-3 scroll-mt-28">
          <TituloSecao>Fundamentos da curimba</TituloSecao>
          <div className="grid gap-3">
            {fundamentos.map((texto) => (
              <article
                key={texto.titulo}
                className="bg-white/[0.02] border border-white/5 border-l-[3px] border-l-amber-500/70 rounded-2xl p-4 md:p-5"
              >
                {texto.imagem_url && (
                  // eslint-disable-next-line @next/next/no-img-element
                  <img
                    src={texto.imagem_url}
                    alt={`Imagem de ${texto.titulo}`}
                    loading="lazy"
                    className="w-full max-h-64 object-cover rounded-xl mb-3 border border-white/10"
                  />
                )}
                <h3 className="font-black text-white text-base mb-2">{texto.titulo}</h3>
                {texto.paragrafos.map((paragrafo) => (
                  <p key={paragrafo.slice(0, 32)} className="text-sm leading-relaxed text-slate-300 mb-2 last:mb-0">
                    {paragrafo}
                  </p>
                ))}
              </article>
            ))}
            {outrasInformacoes.map((info) => (
              <article
                key={info.id}
                className="bg-white/[0.02] border border-white/5 border-l-[3px] border-l-indigo-500/70 rounded-2xl p-4 md:p-5"
              >
                {info.imagem_url && (
                  // eslint-disable-next-line @next/next/no-img-element
                  <img
                    src={info.imagem_url}
                    alt={`Imagem de ${info.titulo}`}
                    loading="lazy"
                    className="w-full max-h-64 object-cover rounded-xl mb-3 border border-white/10"
                  />
                )}
                <h3 className="font-black text-white text-base mb-2">{info.titulo}</h3>
                {info.secao && (
                  <p className="text-[10px] font-black uppercase tracking-widest text-indigo-300 mb-2">{info.secao}</p>
                )}
                {info.descricao &&
                  info.descricao.split(/\n\s*\n/).map((paragrafo) => (
                    <p key={paragrafo.slice(0, 32)} className="text-sm leading-relaxed text-slate-300 mb-2 last:mb-0 whitespace-pre-line">
                      {paragrafo}
                    </p>
                  ))}
                {info.link_url && (
                  <a
                    href={info.link_url}
                    target="_blank"
                    rel="noreferrer"
                    className="inline-block mt-3 text-[11px] font-black uppercase tracking-widest text-amber-400"
                  >
                    Saiba mais ›
                  </a>
                )}
              </article>
            ))}
          </div>
        </section>

        <section id="linhas" className="space-y-3 scroll-mt-28">
          <TituloSecao>Orixás e entidades</TituloSecao>
          <p className="text-sm leading-relaxed text-slate-400">
            As linhas que já estão na biblioteca. Toque em uma linha para abrir
            a biblioteca e escolher a pasta dela no topo.
          </p>
          <div className="grid grid-cols-2 sm:grid-cols-3 gap-2">
            {LINHAS_CONHECIMENTO.map((linha) => (
              <Link
                key={linha}
                href="/"
                style={{ borderLeft: `3px solid ${corDaLinha(linha)}` }}
                className="flex items-center gap-2 min-h-12 bg-white/[0.02] border border-white/5 rounded-2xl px-3 py-3 transition-all duration-200 hover:bg-white/[0.05]"
              >
                <span
                  aria-hidden="true"
                  style={{ backgroundColor: corDaLinha(linha) }}
                  className="w-2.5 h-2.5 rounded-full shrink-0"
                />
                <span className="text-sm font-bold text-slate-100 leading-tight">{linha}</span>
                <span aria-hidden="true" className="ml-auto text-slate-500 text-sm">›</span>
              </Link>
            ))}
          </div>
        </section>

        <section id="toques" className="space-y-3 scroll-mt-28">
          <TituloSecao>Toques e ritmos</TituloSecao>
          <p className="text-sm leading-relaxed text-slate-400">
            Os toques mais conhecidos, em resumo. O nome e o jeito de tocar
            cada um variam conforme a casa, então trate esta parte como um
            mapa inicial, em revisão.
          </p>
          <div className="grid gap-2">
            {toques.map((toque) => (
              <article
                key={toque.nome}
                className="bg-white/[0.02] border border-white/5 rounded-2xl p-4 flex gap-3"
              >
                <span aria-hidden="true" className="text-xl leading-none">🪘</span>
                <div>
                  <h3 className="font-black text-amber-300 text-sm uppercase tracking-wide">{toque.nome}</h3>
                  <p className="text-sm leading-relaxed text-slate-300 mt-1">{toque.descricao}</p>
                </div>
              </article>
            ))}
          </div>
        </section>

        {livros.length > 0 && (
        <section id="livros" className="space-y-3 scroll-mt-28">
          <TituloSecao>Livros indicados</TituloSecao>
          <div className="grid gap-3">
            {livros.map((livro) => (
              <article
                key={livro.id}
                className="bg-white/[0.02] border border-white/5 border-l-[3px] border-l-amber-500/70 rounded-2xl p-4 md:p-5"
              >
                <div className="flex gap-4">
                  {livro.imagem_url ? (
                    // eslint-disable-next-line @next/next/no-img-element
                    <img
                      src={livro.imagem_url}
                      alt={`Capa do livro ${livro.titulo}`}
                      loading="lazy"
                      className="w-24 sm:w-32 shrink-0 aspect-[2/3] object-cover rounded-lg border border-white/10 shadow-lg shadow-black/40"
                    />
                  ) : (
                    <p aria-hidden="true" className="text-2xl shrink-0">📖</p>
                  )}
                  <div className="min-w-0">
                    <h3 className="font-black text-white text-base leading-snug">{livro.titulo}</h3>
                    {livro.autor && <p className="text-xs text-slate-400 mt-1">{livro.autor}</p>}
                    {livro.descricao && (
                      <p className="text-sm leading-relaxed text-slate-300 mt-3 whitespace-pre-line">{livro.descricao}</p>
                    )}
                  </div>
                </div>
                {livro.link_url ? (
                  <a
                    href={livro.link_url}
                    target="_blank"
                    rel="sponsored noopener noreferrer"
                    className="mt-4 inline-flex items-center justify-center min-h-12 w-full sm:w-auto bg-amber-500 px-5 py-3 rounded-xl text-[11px] font-black uppercase tracking-widest text-black transition-all duration-200 hover:bg-amber-400"
                  >
                    Comprar o livro
                  </a>
                ) : (
                  <div className="mt-4">
                    <button
                      type="button"
                      disabled
                      className="inline-flex items-center justify-center min-h-12 w-full sm:w-auto bg-white/5 border border-white/10 px-5 py-3 rounded-xl text-[11px] font-black uppercase tracking-widest text-slate-500 cursor-not-allowed"
                    >
                      Comprar o livro
                    </button>
                    <p className="text-[11px] text-slate-500 mt-2">Link de compra em breve.</p>
                  </div>
                )}
              </article>
            ))}
          </div>
          <p className="text-[11px] leading-relaxed text-slate-500">
            Transparência: quando o botão de compra estiver ativo, ele usa um
            link de afiliado. Comprando por ele, o Curimba Digital pode ganhar
            uma comissão, sem nenhum custo extra para você. Os livros são de
            suas editoras, com direitos reservados, por isso não hospedamos o
            PDF deles aqui.
          </p>
        </section>
        )}

        {apostilas.length > 0 && (
        <section id="apostilas" className="space-y-3 scroll-mt-28">
          <TituloSecao>Apostilas e materiais de estudo</TituloSecao>
          <div className="grid gap-2">
            {apostilas.map((apostila) => {
              const url = urlDaApostila(apostila);
              return (
              <article
                key={apostila.id}
                className="bg-white/[0.02] border border-white/5 rounded-2xl p-4"
              >
                <div className="flex items-start gap-3">
                  {apostila.imagem_url ? (
                    // eslint-disable-next-line @next/next/no-img-element
                    <img
                      src={apostila.imagem_url}
                      alt={`Capa de ${apostila.titulo}`}
                      loading="lazy"
                      className="w-16 sm:w-20 shrink-0 aspect-[2/3] object-cover rounded-lg border border-white/10"
                    />
                  ) : (
                    <span aria-hidden="true" className="text-xl leading-none">📄</span>
                  )}
                  <div className="min-w-0">
                    <h3 className="font-black text-white text-sm">{apostila.titulo}</h3>
                    {apostila.autor && <p className="text-xs text-slate-500 mt-0.5">{apostila.autor}</p>}
                    {apostila.descricao && (
                      <p className="text-sm leading-relaxed text-slate-300 mt-2 whitespace-pre-line">{apostila.descricao}</p>
                    )}
                  </div>
                </div>
                {url && (
                <div className="flex gap-2 mt-3">
                  <a
                    href={url}
                    target="_blank"
                    rel="noreferrer"
                    className="flex-1 inline-flex items-center justify-center min-h-12 bg-indigo-600 px-4 py-3 rounded-xl text-[11px] font-black uppercase tracking-widest text-white transition-all duration-200 hover:bg-indigo-500"
                  >
                    Ler
                  </a>
                  <a
                    href={url}
                    download
                    className="flex-1 inline-flex items-center justify-center min-h-12 bg-white/5 border border-white/10 px-4 py-3 rounded-xl text-[11px] font-black uppercase tracking-widest text-slate-200 transition-all duration-200 hover:bg-white/10"
                  >
                    Baixar
                  </a>
                </div>
                )}
              </article>
              );
            })}
          </div>
        </section>
        )}

        <section id="glossario" className="space-y-3 scroll-mt-28">
          <TituloSecao>Glossário</TituloSecao>
          <p className="text-sm leading-relaxed text-slate-400">
            Palavras que aparecem na gira, explicadas em uma linha. Também em
            revisão de fundamento.
          </p>
          <dl className="grid sm:grid-cols-2 gap-2">
            {glossario.map((item) => (
              <div key={item.termo} className="bg-white/[0.02] border border-white/5 rounded-2xl p-4">
                <dt className="font-black text-amber-300 text-sm">{item.termo}</dt>
                <dd className="text-sm leading-relaxed text-slate-300 mt-1">{item.explicacao}</dd>
              </div>
            ))}
          </dl>
        </section>

        <footer className="text-center pt-2 pb-4">
          <p className="text-xs text-slate-500">Saravá! Estude com calma e respeito. 🕯️</p>
          <Link href="/" className="inline-block mt-3 text-[11px] font-black uppercase tracking-widest text-amber-400">
            Voltar para a biblioteca
          </Link>
        </footer>
      </main>
    </div>
  );
}
