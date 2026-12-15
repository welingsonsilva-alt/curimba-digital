"use client";

import { useEffect, useRef, useState } from "react";

interface GravadorAudioProps {
  audio: Blob | null;
  onChange: (audio: Blob | null) => void;
}

const LIMITE_SEGUNDOS = 180;

export default function GravadorAudio({ audio, onChange }: GravadorAudioProps) {
  const [gravando, setGravando] = useState(false);
  const [segundos, setSegundos] = useState(0);
  const [erro, setErro] = useState("");
  const [urlPrevia, setUrlPrevia] = useState("");
  const gravadorRef = useRef<MediaRecorder | null>(null);
  const partesRef = useRef<Blob[]>([]);
  const timerRef = useRef<ReturnType<typeof setInterval> | null>(null);

  useEffect(() => {
    if (!audio) {
      setUrlPrevia("");
      return;
    }
    const url = URL.createObjectURL(audio);
    setUrlPrevia(url);
    return () => URL.revokeObjectURL(url);
  }, [audio]);

  useEffect(() => {
    return () => {
      if (timerRef.current) clearInterval(timerRef.current);
      gravadorRef.current?.stream.getTracks().forEach((track) => track.stop());
    };
  }, []);

  async function comecar() {
    setErro("");
    try {
      const stream = await navigator.mediaDevices.getUserMedia({ audio: true });
      const gravador = new MediaRecorder(stream);
      partesRef.current = [];
      gravador.ondataavailable = (evento) => {
        if (evento.data.size > 0) partesRef.current.push(evento.data);
      };
      gravador.onstop = () => {
        stream.getTracks().forEach((track) => track.stop());
        const tipo = gravador.mimeType || "audio/webm";
        onChange(new Blob(partesRef.current, { type: tipo }));
        setGravando(false);
        if (timerRef.current) clearInterval(timerRef.current);
      };
      gravadorRef.current = gravador;
      setSegundos(0);
      gravador.start();
      setGravando(true);
      timerRef.current = setInterval(() => {
        setSegundos((atual) => {
          if (atual + 1 >= LIMITE_SEGUNDOS) {
            gravadorRef.current?.stop();
            return LIMITE_SEGUNDOS;
          }
          return atual + 1;
        });
      }, 1000);
    } catch {
      setErro("Não consegui acessar o microfone. Confira a permissão do navegador.");
    }
  }

  function parar() {
    gravadorRef.current?.stop();
  }

  const tempo = `${Math.floor(segundos / 60)}:${String(segundos % 60).padStart(2, "0")}`;

  return (
    <div className="bg-white/[0.03] border border-white/10 rounded-2xl p-4 space-y-3">
      <p className="text-slate-300 text-sm font-bold">
        Tem esse ponto cantado? Grave aqui 🎙️
      </p>
      <p className="text-slate-500 text-xs">
        Para ponto antigo sem registro em vídeo, sua gravação vira o áudio dele.
        Até 3 minutos. Só entra no ar depois da análise.
      </p>

      {!gravando && !audio && (
        <button
          type="button"
          onClick={comecar}
          className="w-full bg-red-600 py-3 rounded-xl text-white font-black uppercase text-[10px] tracking-widest"
        >
          ● Gravar o ponto cantado
        </button>
      )}

      {gravando && (
        <button
          type="button"
          onClick={parar}
          className="w-full bg-white py-3 rounded-xl text-red-600 font-black uppercase text-[10px] tracking-widest animate-pulse"
        >
          ■ Parar gravação · {tempo}
        </button>
      )}

      {audio && urlPrevia && (
        <div className="space-y-3">
          <audio controls src={urlPrevia} className="w-full" />
          <div className="flex gap-2">
            <button
              type="button"
              onClick={() => onChange(null)}
              className="flex-1 bg-white/5 border border-white/10 py-2.5 rounded-xl text-slate-300 font-black uppercase text-[9px] tracking-widest"
            >
              Apagar
            </button>
            <button
              type="button"
              onClick={() => {
                onChange(null);
                comecar();
              }}
              className="flex-1 bg-white/5 border border-white/10 py-2.5 rounded-xl text-slate-300 font-black uppercase text-[9px] tracking-widest"
            >
              Gravar de novo
            </button>
          </div>
        </div>
      )}

      {erro && <p className="text-red-400 text-sm">{erro}</p>}
    </div>
  );
}
