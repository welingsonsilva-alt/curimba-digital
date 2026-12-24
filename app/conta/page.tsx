"use client";

import { useEffect, useState } from "react";
import Link from "next/link";
import { supabase } from "@/lib/supabase";
import { sincronizarBiblioteca } from "@/lib/sincronizacao";

export default function ContaPage() {
  const [modo, setModo] = useState<"entrar" | "criar">("criar");
  const [nome, setNome] = useState("");
  const [email, setEmail] = useState("");
  const [senha, setSenha] = useState("");
  const [erro, setErro] = useState("");
  const [aviso, setAviso] = useState("");
  const [enviando, setEnviando] = useState(false);
  const [usuarioEmail, setUsuarioEmail] = useState<string | null>(null);
  const [resumo, setResumo] = useState("");
  const [ehAdmin, setEhAdmin] = useState(false);

  async function verificarAdmin() {
    const { data: { session } } = await supabase.auth.getSession();
    if (!session) return false;
    const { data: perfil } = await supabase
      .from("profiles")
      .select("tipo_acesso")
      .eq("id", session.user.id)
      .maybeSingle();
    const admin = !!perfil && ["master", "admin"].includes(perfil.tipo_acesso);
    setEhAdmin(admin);
    return admin;
  }

  useEffect(() => {
    verificarAdmin();
    sincronizarBiblioteca().then((resultado) => {
      if (resultado) {
        setUsuarioEmail(resultado.email);
        setResumo(
          `${resultado.favoritos.length} favorito(s) e ${resultado.listaGira.length} ponto(s) na lista da gira, sincronizados.`
        );
      }
    });
  }, []);

  async function enviar(e: React.FormEvent) {
    e.preventDefault();
    setEnviando(true);
    setErro("");
    setAviso("");

    if (modo === "criar") {
      const { data, error } = await supabase.auth.signUp({
        email: email.trim(),
        password: senha,
        options: {
          data: { nome: nome.trim() },
          emailRedirectTo: `${window.location.origin}/conta`,
        },
      });
      if (error) {
        setErro(traduzirErro(error.message));
      } else if (!data.session) {
        setAviso(
          "Conta criada! Falta um passo: enviamos um e-mail de confirmação para " + email.trim() + ". Abra esse e-mail, confira também o spam, toque no link de confirmação e depois entre aqui com o mesmo e-mail e senha. Não chegou? Toque em Reenviar confirmação."
        );
        setModo("entrar");
      } else {
        const resultado = await sincronizarBiblioteca();
        setUsuarioEmail(email.trim());
        if (resultado) {
          setResumo(
            `${resultado.favoritos.length} favorito(s) e ${resultado.listaGira.length} ponto(s) na lista da gira, sincronizados.`
          );
        }
      }
    } else {
      const { error } = await supabase.auth.signInWithPassword({
        email: email.trim(),
        password: senha,
      });
      if (error) {
        setErro(traduzirErro(error.message));
      } else {
        const resultado = await sincronizarBiblioteca();
        setUsuarioEmail(email.trim());
        if (resultado) {
          setResumo(
            `${resultado.favoritos.length} favorito(s) e ${resultado.listaGira.length} ponto(s) na lista da gira, sincronizados.`
          );
        }
        if (await verificarAdmin()) {
          window.location.href = "/admin";
          return;
        }
      }
    }
    setEnviando(false);
  }

  function traduzirErro(mensagem: string): string {
    const m = mensagem.toLowerCase();
    if (m.includes("already") || m.includes("registered")) return "Esse e-mail já tem conta. Toque em Entrar, ou em Esqueci minha senha.";
    if (m.includes("password") && (m.includes("least") || m.includes("short") || m.includes("weak"))) return "A senha precisa ter pelo menos 8 caracteres.";
    if (m.includes("invalid") && m.includes("email")) return "Esse e-mail não parece válido. Confira se digitou certinho.";
    if (m.includes("rate") || m.includes("too many") || m.includes("limit")) return "Muitas tentativas seguidas. Espere alguns minutos e tente de novo.";
    if (m.includes("not confirmed") || m.includes("confirm")) return "Sua conta ainda não foi confirmada. Abra o e-mail de confirmação que enviamos, confira o spam, ou toque em Reenviar confirmação abaixo.";
    if (m.includes("invalid login") || m.includes("credentials")) return "E-mail ou senha não conferem. Confira os dois, ou toque em Esqueci minha senha.";
    return "Não consegui agora. Confira os dados e tente de novo em instantes.";
  }

  async function reenviarConfirmacao() {
    if (!email.trim()) {
      setErro("Digite seu e-mail primeiro, para eu reenviar a confirmação.");
      return;
    }
    setErro("");
    const { error } = await supabase.auth.resend({
      type: "signup",
      email: email.trim(),
      options: { emailRedirectTo: `${window.location.origin}/conta` },
    });
    if (error) {
      setErro(traduzirErro(error.message));
    } else {
      setAviso("E-mail de confirmação reenviado. Confira a caixa de entrada e o spam, toque no link e depois entre aqui.");
    }
  }

  async function sair() {
    await supabase.auth.signOut();
    setUsuarioEmail(null);
    setResumo("");
    setAviso("Você saiu. Seus favoritos e lista continuam salvos neste aparelho.");
  }

  async function esqueciSenha() {
    if (!email.trim()) {
      setErro("Digite seu e-mail primeiro.");
      return;
    }
    const { error } = await supabase.auth.resetPasswordForEmail(email.trim(), {
      redirectTo: `${window.location.origin}/redefinir-senha`,
    });
    if (error) {
      setErro("Não consegui enviar o e-mail de redefinição agora.");
    } else {
      setAviso("Se esse e-mail tiver conta, o link para criar uma nova senha foi enviado.");
    }
  }

  return (
    <main className="min-h-screen bg-[#020617] text-slate-200 px-3 md:px-4 py-6 md:py-8 pb-28 md:pb-8">
      <div className="max-w-md mx-auto">
        <Link href="/" className="text-[10px] font-black uppercase tracking-widest text-indigo-400">
          ← Biblioteca
        </Link>

        <header className="text-center mt-10 mb-8">
          <img src="/logo.png" alt="Curimba Digital" className="w-16 h-16 object-contain mx-auto mb-4" />
          <h1 className="text-2xl font-black italic uppercase tracking-tighter text-white">
            Sua conta
          </h1>
          <p className="text-slate-400 text-sm mt-3">
            Opcional. Com conta, favoritos, lista da gira e playlist ficam iguais
            no celular, no computador e onde você abrir.
          </p>
        </header>

        {usuarioEmail ? (
          <section className="bg-white/[0.03] border border-white/10 rounded-[2rem] p-8 text-center space-y-5">
            <p className="text-slate-300">
              Você está na conta <strong className="text-white">{usuarioEmail}</strong>
            </p>
            {resumo && <p className="text-emerald-300 text-sm">{resumo}</p>}
            {ehAdmin && (
              <Link
                href="/admin"
                className="block bg-amber-500 py-4 rounded-xl text-black font-black uppercase text-[10px] tracking-widest transition-all hover:scale-[1.02] hover:bg-amber-400"
              >
                Painel do administrador
              </Link>
            )}
            <Link
              href="/meus-pontos"
              className="block bg-emerald-600 py-4 rounded-xl text-white font-black uppercase text-[10px] tracking-widest transition-all hover:scale-[1.02] hover:bg-emerald-500"
            >
              Meus pontos
            </Link>
            <Link
              href="/"
              className="block bg-indigo-600 py-4 rounded-xl text-white font-black uppercase text-[10px] tracking-widest transition-all hover:scale-[1.02] hover:bg-indigo-500"
            >
              Voltar à biblioteca
            </Link>
            <button
              onClick={sair}
              className="w-full bg-white/5 border border-white/10 py-4 rounded-xl font-black uppercase text-[10px] tracking-widest transition-all hover:scale-[1.02] hover:bg-white/10"
            >
              Sair da conta
            </button>
          </section>
        ) : (
          <section className="bg-white/[0.03] border border-white/10 rounded-[2rem] p-6 md:p-8">
            <div className="grid grid-cols-2 gap-2 mb-6">
              <button
                onClick={() => setModo("criar")}
                className={`py-3 rounded-xl text-[10px] font-black uppercase tracking-widest transition-all hover:scale-[1.02] ${modo === "criar" ? "bg-indigo-600 text-white" : "bg-white/5 text-slate-400"}`}
              >
                Criar conta
              </button>
              <button
                onClick={() => setModo("entrar")}
                className={`py-3 rounded-xl text-[10px] font-black uppercase tracking-widest transition-all hover:scale-[1.02] ${modo === "entrar" ? "bg-indigo-600 text-white" : "bg-white/5 text-slate-400"}`}
              >
                Entrar
              </button>
            </div>

            <form onSubmit={enviar} className="space-y-4">
              {modo === "criar" && (
                <input
                  placeholder="Seu nome"
                  autoComplete="name"
                  value={nome}
                  onChange={(e) => setNome(e.target.value)}
                  className="w-full bg-white/[0.04] border border-white/10 p-4 rounded-xl text-white placeholder:text-slate-500 outline-none focus:border-indigo-500/60"
                />
              )}
              <input
                type="email"
                required
                placeholder="Seu e-mail"
                autoComplete="email"
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                className="w-full bg-white/[0.04] border border-white/10 p-4 rounded-xl text-white placeholder:text-slate-500 outline-none focus:border-indigo-500/60"
              />
              <input
                type="password"
                required
                minLength={8}
                placeholder="Senha com pelo menos 8 caracteres"
                autoComplete={modo === "criar" ? "new-password" : "current-password"}
                value={senha}
                onChange={(e) => setSenha(e.target.value)}
                className="w-full bg-white/[0.04] border border-white/10 p-4 rounded-xl text-white placeholder:text-slate-500 outline-none focus:border-indigo-500/60"
              />
              {erro && <p className="bg-red-500/10 border border-red-500/30 text-red-300 rounded-xl px-4 py-3 text-sm font-bold">{erro}</p>}
              {aviso && <p className="bg-emerald-500/10 border border-emerald-500/30 text-emerald-300 rounded-xl px-4 py-3 text-sm font-bold">{aviso}</p>}
              <button
                disabled={enviando}
                className="w-full bg-indigo-600 py-4 rounded-xl text-white font-black uppercase text-[10px] tracking-widest transition-all hover:scale-[1.02] hover:bg-indigo-500 disabled:opacity-50"
              >
                {enviando ? "Aguarde..." : modo === "criar" ? "Criar minha conta" : "Entrar"}
              </button>
              <button
                type="button"
                onClick={reenviarConfirmacao}
                className="w-full text-amber-400 text-sm font-bold hover:underline"
              >
                Não recebi o e-mail de confirmação, reenviar
              </button>
              {modo === "entrar" && (
                <button
                  type="button"
                  onClick={esqueciSenha}
                  className="w-full text-indigo-400 text-sm font-bold hover:underline"
                >
                  Esqueci minha senha
                </button>
              )}
            </form>

            <p className="text-slate-500 text-xs text-center mt-6">
              Não precisa de conta para olhar os pontos e ouvir. A conta só serve para indicar ponto, salvar favoritos e sincronizar entre aparelhos. Sem conta, tudo continua funcionando neste aparelho.
            </p>
          </section>
        )}
      </div>
    </main>
  );
}
