"use client";
import { useEffect, useRef, useState } from "react";
import { supabase } from "@/lib/supabase";
import type { ConhecimentoItem, TipoConhecimento } from "@/lib/conhecimento";

const ROTULOS: Record<TipoConhecimento, string> = {
  apostila: "Apostila",
  livro: "Livro para venda",
  informacao: "Informação",
};

const ICONES: Record<TipoConhecimento, string> = {
  apostila: "📄",
  livro: "📖",
  informacao: "🕯️",
};

const TAMANHO_MAX_PDF = 10 * 1024 * 1024;
const TAMANHO_MAX_IMAGEM = 5 * 1024 * 1024;
const TIPOS_IMAGEM: Record<string, string> = {
  "image/jpeg": "jpg",
  "image/png": "png",
  "image/webp": "webp",
};

interface Formulario {
  id: string | null;
  tipo: TipoConhecimento;
  titulo: string;
  autor: string;
  descricao: string;
  link_url: string;
  arquivo_path: string | null;
  imagem_url: string;
  secao: string;
  ordem: string;
  publicado: boolean;
}

const FORM_VAZIO: Formulario = {
  id: null,
  tipo: "apostila",
  titulo: "",
  autor: "",
  descricao: "",
  link_url: "",
  arquivo_path: null,
  imagem_url: "",
  secao: "",
  ordem: "0",
  publicado: true,
};

const classeCampo =
  "w-full bg-white/5 border border-white/10 rounded-2xl px-4 py-3 text-base md:text-sm text-white placeholder:text-slate-500 outline-none focus:border-indigo-500";
const classeRotulo =
  "block text-[10px] font-black uppercase tracking-widest text-slate-400 mb-2";

export default function ConhecimentoAdmin() {
  const [itens, setItens] = useState<ConhecimentoItem[]>([]);
  const [loading, setLoading] = useState(true);
  const [erro, setErro] = useState("");
  const [aviso, setAviso] = useState("");
  const [form, setForm] = useState<Formulario>(FORM_VAZIO);
  const [arquivo, setArquivo] = useState<File | null>(null);
  const [imagem, setImagem] = useState<File | null>(null);
  const [previaImagem, setPreviaImagem] = useState("");
  const [salvando, setSalvando] = useState(false);
  const [filtro, setFiltro] = useState<"todos" | TipoConhecimento>("todos");
  const inputArquivo = useRef<HTMLInputElement>(null);
  const inputImagem = useRef<HTMLInputElement>(null);
  const topoForm = useRef<HTMLDivElement>(null);

  useEffect(() => {
    carregar();
  }, []);

  useEffect(() => {
    if (!imagem) {
      setPreviaImagem("");
      return;
    }
    const url = URL.createObjectURL(imagem);
    setPreviaImagem(url);
    return () => URL.revokeObjectURL(url);
  }, [imagem]);

  async function carregar() {
    const { data, error } = await supabase
      .from("conhecimento_itens")
      .select("*")
      .order("tipo", { ascending: true })
      .order("ordem", { ascending: true })
      .order("criado_em", { ascending: true });
    if (error) setErro("Não consegui carregar os itens do conhecimento. Recarregue a página e tente de novo.");
    else if (data) setItens(data as ConhecimentoItem[]);
    setLoading(false);
  }

  function limparForm() {
    setForm(FORM_VAZIO);
    setArquivo(null);
    setImagem(null);
    if (inputArquivo.current) inputArquivo.current.value = "";
    if (inputImagem.current) inputImagem.current.value = "";
  }

  function editar(item: ConhecimentoItem) {
    setForm({
      id: item.id,
      tipo: item.tipo,
      titulo: item.titulo,
      autor: item.autor ?? "",
      descricao: item.descricao ?? "",
      link_url: item.link_url ?? "",
      arquivo_path: item.arquivo_path,
      imagem_url: item.imagem_url ?? "",
      secao: item.secao ?? "",
      ordem: String(item.ordem ?? 0),
      publicado: item.publicado,
    });
    setArquivo(null);
    setImagem(null);
    if (inputArquivo.current) inputArquivo.current.value = "";
    if (inputImagem.current) inputImagem.current.value = "";
    setErro("");
    setAviso("");
    topoForm.current?.scrollIntoView({ behavior: "smooth", block: "start" });
  }

  async function salvar() {
    setErro("");
    setAviso("");
    if (!form.titulo.trim()) {
      setErro("Dê um título para o item antes de salvar.");
      return;
    }
    if (form.link_url.trim() && !/^https?:\/\//i.test(form.link_url.trim())) {
      setErro("O link precisa começar com https:// . Confira e tente de novo.");
      return;
    }
    if (form.imagem_url.trim() && !/^https?:\/\//i.test(form.imagem_url.trim())) {
      setErro("O endereço da capa precisa começar com https:// . Confira e tente de novo.");
      return;
    }
    if (imagem) {
      if (!TIPOS_IMAGEM[imagem.type]) {
        setErro("A capa precisa ser uma imagem JPG, PNG ou WebP.");
        return;
      }
      if (imagem.size > TAMANHO_MAX_IMAGEM) {
        setErro("Essa imagem passa de 5 MB. Envie uma capa menor.");
        return;
      }
    }
    if (arquivo) {
      const ehPdf =
        arquivo.type === "application/pdf" || arquivo.name.toLowerCase().endsWith(".pdf");
      if (!ehPdf) {
        setErro("O arquivo da apostila precisa ser um PDF.");
        return;
      }
      if (arquivo.size > TAMANHO_MAX_PDF) {
        setErro("Esse PDF passa de 10 MB. Envie um arquivo menor.");
        return;
      }
    }

    setSalvando(true);
    try {
      let arquivoPath = form.arquivo_path;
      if (form.tipo === "apostila" && arquivo) {
        const nome = `${crypto.randomUUID()}.pdf`;
        const { error: erroUpload } = await supabase.storage
          .from("apostilas")
          .upload(nome, arquivo, { contentType: "application/pdf" });
        if (erroUpload) {
          setErro("Não consegui enviar o PDF. Confira sua conexão e tente de novo, o que você digitou continua aqui.");
          return;
        }
        arquivoPath = nome;
      }

      let imagemUrl = form.imagem_url.trim() || null;
      if (imagem) {
        const caminho = `capas/${crypto.randomUUID()}.${TIPOS_IMAGEM[imagem.type]}`;
        const { error: erroUploadImagem } = await supabase.storage
          .from("apostilas")
          .upload(caminho, imagem, { contentType: imagem.type });
        if (erroUploadImagem) {
          setErro("Não consegui enviar a capa. Confira sua conexão e tente de novo, o que você digitou continua aqui.");
          return;
        }
        imagemUrl = supabase.storage.from("apostilas").getPublicUrl(caminho).data.publicUrl;
      }

      const dados = {
        tipo: form.tipo,
        titulo: form.titulo.trim(),
        autor: form.autor.trim() || null,
        descricao: form.descricao.trim() || null,
        link_url: form.link_url.trim() || null,
        arquivo_path: form.tipo === "apostila" ? arquivoPath : null,
        imagem_url: imagemUrl,
        secao: form.secao.trim() || null,
        ordem: Number.parseInt(form.ordem, 10) || 0,
        publicado: form.publicado,
      };

      const { error } = form.id
        ? await supabase.from("conhecimento_itens").update(dados).eq("id", form.id)
        : await supabase.from("conhecimento_itens").insert(dados);

      if (error) {
        setErro("Não consegui salvar. Tente de novo, o que você digitou continua aqui.");
        return;
      }

      setAviso(
        form.id
          ? "Item atualizado. Já aparece assim na área de conhecimento."
          : "Item cadastrado. Já aparece na área de conhecimento, se estiver publicado."
      );
      limparForm();
      await carregar();
    } finally {
      setSalvando(false);
    }
  }

  async function alternarPublicado(item: ConhecimentoItem) {
    const { error } = await supabase
      .from("conhecimento_itens")
      .update({ publicado: !item.publicado })
      .eq("id", item.id);
    if (error) {
      setErro("Não consegui mudar a publicação desse item. Tente de novo.");
      return;
    }
    setErro("");
    setItens((atuais) =>
      atuais.map((i) => (i.id === item.id ? { ...i, publicado: !item.publicado } : i))
    );
  }

  async function excluir(item: ConhecimentoItem) {
    const confirmado = window.confirm(
      `Excluir "${item.titulo}" de vez? Ele sai da área de conhecimento e não dá para desfazer.`
    );
    if (!confirmado) return;
    const { error } = await supabase.from("conhecimento_itens").delete().eq("id", item.id);
    if (error) {
      setErro("Não consegui excluir esse item. Tente de novo.");
      return;
    }
    setErro("");
    if (form.id === item.id) limparForm();
    setItens((atuais) => atuais.filter((i) => i.id !== item.id));
  }

  const visiveis = filtro === "todos" ? itens : itens.filter((i) => i.tipo === filtro);

  return (
    <div className="space-y-8">
      <div ref={topoForm}>
        <h3 className="text-xl font-black uppercase italic mb-2">Área de Conhecimento</h3>
        <p className="text-xs text-slate-500">
          Cadastre apostilas em PDF, livros para venda com seu link de afiliado e
          novas informações. O que estiver publicado aparece na página Conhecimento do site.
        </p>
      </div>

      {erro && (
        <p className="bg-red-500/10 border border-red-500/30 text-red-300 rounded-2xl px-5 py-4 text-sm font-bold">{erro}</p>
      )}
      {aviso && (
        <p className="bg-emerald-500/10 border border-emerald-500/30 text-emerald-300 rounded-2xl px-5 py-4 text-sm font-bold">{aviso}</p>
      )}

      <section className="bg-white/[0.03] border border-white/10 rounded-[32px] p-5 md:p-8 space-y-5">
        <h4 className="font-black uppercase tracking-widest text-sm">
          {form.id ? "Editar item" : "Adicionar item"}
        </h4>

        <div>
          <span className={classeRotulo}>Tipo</span>
          <div className="flex flex-wrap gap-2">
            {(Object.keys(ROTULOS) as TipoConhecimento[]).map((tipo) => (
              <button
                key={tipo}
                type="button"
                onClick={() => setForm((f) => ({ ...f, tipo }))}
                className={`min-h-11 px-4 py-2 rounded-full text-[11px] font-black uppercase tracking-widest transition-all ${
                  form.tipo === tipo
                    ? "bg-indigo-600 text-white"
                    : "bg-white/5 border border-white/10 text-slate-400 hover:text-white"
                }`}
              >
                {ICONES[tipo]} {ROTULOS[tipo]}
              </button>
            ))}
          </div>
        </div>

        <div>
          <label htmlFor="conh-titulo" className={classeRotulo}>Título</label>
          <input
            id="conh-titulo"
            className={classeCampo}
            value={form.titulo}
            onChange={(e) => setForm((f) => ({ ...f, titulo: e.target.value }))}
            placeholder={
              form.tipo === "livro"
                ? "Nome do livro"
                : form.tipo === "apostila"
                  ? "Nome da apostila"
                  : "Título da informação"
            }
          />
        </div>

        {form.tipo !== "informacao" && (
          <div>
            <label htmlFor="conh-autor" className={classeRotulo}>
              {form.tipo === "livro" ? "Autor e editora" : "Autor (opcional)"}
            </label>
            <input
              id="conh-autor"
              className={classeCampo}
              value={form.autor}
              onChange={(e) => setForm((f) => ({ ...f, autor: e.target.value }))}
              placeholder={form.tipo === "livro" ? "Ex.: Severino Sena · Editora Madras" : "Quem escreveu, se souber"}
            />
          </div>
        )}

        <div>
          <label htmlFor="conh-descricao" className={classeRotulo}>
            {form.tipo === "livro"
              ? "Resumo do livro"
              : form.tipo === "apostila"
                ? "Descrição (opcional)"
                : "Texto da informação"}
          </label>
          <textarea
            id="conh-descricao"
            className={`${classeCampo} min-h-32`}
            value={form.descricao}
            onChange={(e) => setForm((f) => ({ ...f, descricao: e.target.value }))}
            placeholder={
              form.tipo === "informacao"
                ? "Escreva a informação aqui. Linha em branco separa os parágrafos."
                : "Um resumo simples para a pessoa saber do que se trata."
            }
          />
        </div>

        {form.tipo === "apostila" && (
          <div>
            <label htmlFor="conh-arquivo" className={classeRotulo}>Arquivo PDF da apostila (até 10 MB)</label>
            <input
              id="conh-arquivo"
              ref={inputArquivo}
              type="file"
              accept="application/pdf,.pdf"
              onChange={(e) => setArquivo(e.target.files?.[0] ?? null)}
              className="w-full bg-white/5 border border-white/10 rounded-2xl px-4 py-3 text-sm text-slate-300 file:mr-3 file:rounded-xl file:border-0 file:bg-indigo-600 file:px-4 file:py-2 file:text-[11px] file:font-black file:uppercase file:text-white"
            />
            {form.arquivo_path && !arquivo && (
              <p className="text-xs text-slate-500 mt-2">
                Já tem um PDF enviado. Escolha outro arquivo só se quiser trocar.
              </p>
            )}
            <p className="text-xs text-slate-500 mt-2">
              Sem arquivo? Cole um link externo no campo abaixo.
            </p>
          </div>
        )}

        <div>
          <label htmlFor="conh-imagem" className={classeRotulo}>
            {form.tipo === "livro" ? "Capa do livro (imagem até 5 MB)" : "Imagem (opcional, até 5 MB)"}
          </label>
          <div className="flex items-start gap-4">
            {(previaImagem || form.imagem_url.trim()) && (
              // eslint-disable-next-line @next/next/no-img-element
              <img
                src={previaImagem || form.imagem_url.trim()}
                alt="Prévia da capa"
                className="w-20 shrink-0 aspect-[2/3] object-cover rounded-lg border border-white/10"
              />
            )}
            <div className="flex-1 min-w-0 space-y-3">
              <input
                id="conh-imagem"
                ref={inputImagem}
                type="file"
                accept="image/jpeg,image/png,image/webp,.jpg,.jpeg,.png,.webp"
                onChange={(e) => setImagem(e.target.files?.[0] ?? null)}
                className="w-full bg-white/5 border border-white/10 rounded-2xl px-4 py-3 text-sm text-slate-300 file:mr-3 file:rounded-xl file:border-0 file:bg-indigo-600 file:px-4 file:py-2 file:text-[11px] file:font-black file:uppercase file:text-white"
              />
              <input
                id="conh-imagem-url"
                aria-label="Ou cole o endereço da imagem"
                className={classeCampo}
                value={form.imagem_url}
                onChange={(e) => setForm((f) => ({ ...f, imagem_url: e.target.value }))}
                placeholder="Ou cole o endereço da imagem: https://..."
                inputMode="url"
              />
              {(form.imagem_url.trim() || imagem) && (
                <button
                  type="button"
                  onClick={() => {
                    setImagem(null);
                    if (inputImagem.current) inputImagem.current.value = "";
                    setForm((f) => ({ ...f, imagem_url: "" }));
                  }}
                  className="min-h-11 px-4 py-2 rounded-xl bg-white/5 border border-white/10 text-[11px] font-black uppercase tracking-widest text-slate-300"
                >
                  Tirar a capa
                </button>
              )}
            </div>
          </div>
          <p className="text-xs text-slate-500 mt-2">
            Envie a foto da capa do celular ou cole um endereço de imagem. Sem capa, a ficha mostra só o ícone.
          </p>
        </div>

        <div>
          <label htmlFor="conh-link" className={classeRotulo}>
            {form.tipo === "livro"
              ? "Link de venda (seu link de afiliado)"
              : form.tipo === "apostila"
                ? "Link externo da apostila (opcional)"
                : "Link para saber mais (opcional)"}
          </label>
          <input
            id="conh-link"
            className={classeCampo}
            value={form.link_url}
            onChange={(e) => setForm((f) => ({ ...f, link_url: e.target.value }))}
            placeholder="https://..."
            inputMode="url"
          />
          {form.tipo === "livro" && (
            <p className="text-xs text-slate-500 mt-2">
              Sem link, o botão Comprar fica desabilitado com aviso de link em breve.
            </p>
          )}
        </div>

        <div className="grid grid-cols-2 gap-3">
          <div>
            <label htmlFor="conh-secao" className={classeRotulo}>Seção</label>
            <input
              id="conh-secao"
              className={classeCampo}
              value={form.secao}
              onChange={(e) => setForm((f) => ({ ...f, secao: e.target.value }))}
              placeholder="Ex.: Fundamentos"
              list="conh-secoes"
            />
            <datalist id="conh-secoes">
              <option value="Fundamentos" />
              <option value="Toques" />
              <option value="Glossário" />
            </datalist>
            {form.tipo === "informacao" && (
              <p className="text-xs text-slate-500 mt-2">
                Escolha Fundamentos, Toques ou Glossário para o texto entrar
                naquela parte da página. É aqui que você edita os textos
                dessas seções: filtre por Informação abaixo, toque em Editar
                no texto e salve.
              </p>
            )}
          </div>
          <div>
            <label htmlFor="conh-ordem" className={classeRotulo}>Ordem</label>
            <input
              id="conh-ordem"
              className={classeCampo}
              value={form.ordem}
              onChange={(e) => setForm((f) => ({ ...f, ordem: e.target.value }))}
              inputMode="numeric"
              placeholder="0"
            />
          </div>
        </div>

        <label className="flex items-center gap-3 min-h-11 cursor-pointer">
          <input
            type="checkbox"
            checked={form.publicado}
            onChange={(e) => setForm((f) => ({ ...f, publicado: e.target.checked }))}
            className="w-5 h-5 accent-indigo-600"
          />
          <span className="text-sm font-bold text-slate-200">Publicado no site</span>
        </label>

        <div className="flex flex-wrap gap-2">
          <button
            type="button"
            onClick={salvar}
            disabled={salvando}
            className="min-h-12 flex-1 sm:flex-none bg-indigo-600 px-6 py-3 rounded-2xl text-[11px] font-black uppercase tracking-widest text-white transition-all hover:bg-indigo-500 disabled:opacity-50"
          >
            {salvando ? "Salvando..." : form.id ? "Salvar alterações" : "Adicionar"}
          </button>
          {form.id && (
            <button
              type="button"
              onClick={limparForm}
              className="min-h-12 px-6 py-3 rounded-2xl bg-white/5 border border-white/10 text-[11px] font-black uppercase tracking-widest text-slate-300"
            >
              Cancelar edição
            </button>
          )}
        </div>
      </section>

      <section className="space-y-4">
        <div className="flex flex-wrap gap-2">
          {(["todos", "apostila", "livro", "informacao"] as const).map((opcao) => (
            <button
              key={opcao}
              type="button"
              onClick={() => setFiltro(opcao)}
              className={`min-h-11 px-4 py-2 rounded-full text-[11px] font-black uppercase tracking-widest transition-all ${
                filtro === opcao
                  ? "bg-white text-[#050A18]"
                  : "bg-white/5 border border-white/10 text-slate-400 hover:text-white"
              }`}
            >
              {opcao === "todos" ? `Todos (${itens.length})` : `${{ apostila: "Apostilas", livro: "Livros", informacao: "Informações" }[opcao]} (${itens.filter((i) => i.tipo === opcao).length})`}
            </button>
          ))}
        </div>

        {loading && <p className="text-[10px] font-black uppercase text-slate-500">Carregando itens...</p>}
        {!loading && visiveis.length === 0 && (
          <p className="text-slate-500 italic">Nenhum item aqui ainda. Use o formulário acima para adicionar.</p>
        )}

        {visiveis.map((item) => (
          <article
            key={item.id}
            className={`border rounded-[32px] p-5 md:p-6 space-y-3 ${
              item.publicado ? "bg-white/[0.03] border-white/10" : "bg-white/[0.02] border-white/5 opacity-60"
            }`}
          >
            <div className="flex items-start gap-4">
              {item.imagem_url && (
                // eslint-disable-next-line @next/next/no-img-element
                <img
                  src={item.imagem_url}
                  alt={`Capa de ${item.titulo}`}
                  loading="lazy"
                  className="w-14 shrink-0 aspect-[2/3] object-cover rounded-lg border border-white/10"
                />
              )}
              <div className="min-w-0">
                <p className="text-[9px] font-black uppercase tracking-widest text-indigo-400">
                  {ICONES[item.tipo]} {ROTULOS[item.tipo]}
                  {item.secao ? ` · ${item.secao}` : ""} · ordem {item.ordem}
                  {item.publicado ? " · publicado" : " · escondido"}
                </p>
                <h4 className="font-black text-white mt-1">{item.titulo}</h4>
                {item.autor && <p className="text-xs text-slate-500">{item.autor}</p>}
              </div>
            </div>
            {item.descricao && (
              <p className="text-sm leading-relaxed text-slate-300 whitespace-pre-line line-clamp-3">{item.descricao}</p>
            )}
            <p className="text-xs text-slate-500 break-all">
              {item.arquivo_path ? `PDF enviado: ${item.arquivo_path}` : ""}
              {item.link_url ? ` Link: ${item.link_url}` : ""}
              {!item.arquivo_path && !item.link_url ? "Sem arquivo e sem link." : ""}
            </p>
            <div className="flex flex-wrap gap-2">
              <button
                type="button"
                onClick={() => editar(item)}
                className="min-h-11 px-4 py-2 rounded-xl bg-white/5 border border-white/10 text-[11px] font-black uppercase tracking-widest text-slate-200"
              >
                Editar
              </button>
              <button
                type="button"
                onClick={() => alternarPublicado(item)}
                className="min-h-11 px-4 py-2 rounded-xl bg-white/5 border border-white/10 text-[11px] font-black uppercase tracking-widest text-slate-200"
              >
                {item.publicado ? "Esconder" : "Publicar"}
              </button>
              <button
                type="button"
                onClick={() => excluir(item)}
                className="min-h-11 px-4 py-2 rounded-xl bg-red-500/10 border border-red-500/30 text-[11px] font-black uppercase tracking-widest text-red-300"
              >
                Excluir
              </button>
            </div>
          </article>
        ))}
      </section>
    </div>
  );
}
