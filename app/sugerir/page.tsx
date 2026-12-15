"use client";

import { useEffect, useState } from "react";
import { useRouter } from "next/navigation";
import FormSugerir from "@/components/FormSugerir";
import { supabase } from "@/lib/supabase";
import type { LinhaTrabalho } from "@/lib/tipos";

export default function SugerirPage() {
  const [linhas, setLinhas] = useState<LinhaTrabalho[]>([]);
  const [carregando, setCarregando] = useState(true);
  const [erro, setErro] = useState("");
  const router = useRouter();

  useEffect(() => {
    async function carregarLinhas() {
      const { data: { session } } = await supabase.auth.getSession();
      if (!session) {
        router.push("/conta");
        return;
      }
      const { data, error } = await supabase
        .from("linhas_trabalho")
        .select("*")
        .order("nome");

      if (error) {
        setErro("Não consegui carregar as linhas de trabalho agora. Tente de novo em instantes.");
      } else {
        setLinhas(data || []);
      }
      setCarregando(false);
    }

    carregarLinhas();
  }, [router]);

  return (
    <main className="min-h-screen bg-[#020617] text-slate-200 flex items-center justify-center p-4">
      {carregando ? (
        <p className="text-slate-400 text-sm animate-pulse">Carregando...</p>
      ) : erro ? (
        <div className="text-center space-y-4">
          <p className="text-slate-300 text-sm">{erro}</p>
          <button
            onClick={() => router.push("/")}
            className="bg-indigo-600 px-5 py-3 rounded-xl text-[10px] font-black uppercase text-white"
          >
            Voltar para a biblioteca
          </button>
        </div>
      ) : (
        <FormSugerir linhas={linhas} onClose={() => router.push("/")} />
      )}
    </main>
  );
}
