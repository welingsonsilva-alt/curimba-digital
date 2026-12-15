"use client";

import { useState } from "react";
import { supabase } from "@/lib/supabase";
import { useRouter } from "next/navigation";

export default function LoginForm() {
  const [email, setEmail] = useState("");
  const [senha, setSenha] = useState("");
  const [erro, setErro] = useState("");
  const [aviso, setAviso] = useState("");
  const [enviandoReset, setEnviandoReset] = useState(false);
  const router = useRouter();

  const handleLogin = async (e: React.FormEvent) => {
    e.preventDefault();
    const { error } = await supabase.auth.signInWithPassword({ email, password: senha });

    if (error) {
      setErro("Acesso negado. Verifique suas credenciais.");
    } else {
      router.push("/admin"); // Manda para o painel se der certo
    }
  };

  async function esqueciSenha() {
    if (!email.trim()) {
      setErro("Digite seu e-mail primeiro, depois toque em esqueci minha senha.");
      return;
    }
    setEnviandoReset(true);
    setErro("");
    setAviso("");
    const { error } = await supabase.auth.resetPasswordForEmail(email.trim(), {
      redirectTo: `${window.location.origin}/redefinir-senha`,
    });
    if (error) {
      setErro("Não consegui enviar o e-mail de redefinição agora. Tente de novo em instantes.");
    } else {
      setAviso("Se esse e-mail tiver acesso ao painel, o link para criar uma nova senha foi enviado. Confira também o spam.");
    }
    setEnviandoReset(false);
  }

  return (
    <div className="max-w-md mx-auto mt-20 p-8 bg-white rounded-2xl shadow-xl border border-gray-100">
      <h2 className="text-2xl font-bold text-gray-800 mb-6 text-center">Login Administrativo</h2>
      <form onSubmit={handleLogin} className="space-y-4">
        <input
          type="email"
          placeholder="Seu e-mail"
          autoComplete="email"
          className="w-full p-3 rounded-lg border border-gray-300 bg-white text-gray-900 placeholder:text-gray-400 focus:ring-2 focus:ring-indigo-500 outline-none"
          onChange={(e) => setEmail(e.target.value)}
          required
        />
        <input
          type="password"
          placeholder="Sua senha"
          autoComplete="current-password"
          className="w-full p-3 rounded-lg border border-gray-300 bg-white text-gray-900 placeholder:text-gray-400 focus:ring-2 focus:ring-indigo-500 outline-none"
          onChange={(e) => setSenha(e.target.value)}
          required
        />
        {erro && <p className="text-red-500 text-sm font-bold">{erro}</p>}
        {aviso && <p className="text-emerald-600 text-sm font-bold">{aviso}</p>}
        <button className="w-full bg-indigo-600 text-white p-3 rounded-lg font-bold hover:bg-indigo-700 transition">
          Entrar no Painel
        </button>
        <button
          type="button"
          onClick={esqueciSenha}
          disabled={enviandoReset}
          className="w-full text-indigo-600 text-sm font-bold hover:underline disabled:opacity-50"
        >
          {enviandoReset ? "Enviando..." : "Esqueci minha senha"}
        </button>
      </form>
    </div>
  );
}