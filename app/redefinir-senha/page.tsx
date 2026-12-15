"use client";

import { useEffect, useState } from "react";
import { useRouter } from "next/navigation";
import { supabase } from "@/lib/supabase";

export default function RedefinirSenhaPage() {
  const [senha, setSenha] = useState("");
  const [confirmacao, setConfirmacao] = useState("");
  const [erro, setErro] = useState("");
  const [pronto, setPronto] = useState(false);
  const [salvando, setSalvando] = useState(false);
  const router = useRouter();

  useEffect(() => {
    supabase.auth.getSession().then(({ data }) => {
      setPronto(Boolean(data.session));
      if (!data.session) {
        setErro("Este link expirou ou já foi usado. Volte ao login e peça um novo.");
      }
    });
  }, []);

  async function salvar(e: React.FormEvent) {
    e.preventDefault();
    if (senha.length < 8) {
      setErro("A nova senha precisa ter pelo menos 8 caracteres.");
      return;
    }
    if (senha !== confirmacao) {
      setErro("As duas senhas não conferem.");
      return;
    }
    setSalvando(true);
    setErro("");
    const { error } = await supabase.auth.updateUser({ password: senha });
    if (error) {
      setErro("Não consegui salvar a nova senha. Peça um novo link e tente de novo.");
      setSalvando(false);
      return;
    }
    router.push("/admin");
  }

  return (
    <main className="min-h-screen bg-slate-50 flex items-center justify-center px-4">
      <div className="w-full max-w-md p-8 bg-white rounded-2xl shadow-xl border border-gray-100">
        <h1 className="text-2xl font-bold text-gray-800 mb-6 text-center">
          Criar nova senha
        </h1>
        <form onSubmit={salvar} className="space-y-4">
          <input
            type="password"
            placeholder="Nova senha"
            autoComplete="new-password"
            value={senha}
            onChange={(e) => setSenha(e.target.value)}
            required
            className="w-full p-3 rounded-lg border border-gray-300 bg-white text-gray-900 placeholder:text-gray-400 focus:ring-2 focus:ring-indigo-500 outline-none"
          />
          <input
            type="password"
            placeholder="Repita a nova senha"
            autoComplete="new-password"
            value={confirmacao}
            onChange={(e) => setConfirmacao(e.target.value)}
            required
            className="w-full p-3 rounded-lg border border-gray-300 bg-white text-gray-900 placeholder:text-gray-400 focus:ring-2 focus:ring-indigo-500 outline-none"
          />
          {erro && <p className="text-red-500 text-sm font-bold">{erro}</p>}
          <button
            disabled={!pronto || salvando}
            className="w-full bg-indigo-600 text-white p-3 rounded-lg font-bold hover:bg-indigo-700 transition disabled:opacity-50"
          >
            {salvando ? "Salvando..." : "Salvar e entrar no painel"}
          </button>
          <a href="/login" className="block text-center text-indigo-600 text-sm font-bold hover:underline">
            Voltar ao login
          </a>
        </form>
      </div>
    </main>
  );
}
