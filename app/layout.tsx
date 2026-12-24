import type { Metadata } from "next";
import { Geist, Geist_Mono } from "next/font/google";
import "./globals.css";
import RegistraServiceWorker from "@/components/RegistraServiceWorker";
import MenuInferior from "@/components/MenuInferior";

const geistSans = Geist({
  variable: "--font-geist-sans",
  subsets: ["latin"],
});

const geistMono = Geist_Mono({
  variable: "--font-geist-mono",
  subsets: ["latin"],
});

export const metadata: Metadata = {
  metadataBase: new URL("https://curimba-digital.vercel.app"),
  title: "Curimba Digital | Biblioteca de pontos de Umbanda",
  description:
    "Biblioteca de pontos de Umbanda com letra, linha de trabalho e links para ouvir no YouTube e no Spotify.",
  openGraph: {
    title: "Curimba Digital",
    description:
      "Biblioteca de pontos de Umbanda com letra, linha de trabalho e links para ouvir.",
    type: "website",
    locale: "pt_BR",
    images: ["/logo.png"],
  },
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html
      lang="pt-BR"
      className={`${geistSans.variable} ${geistMono.variable} h-full antialiased`}
    >
      <body className="min-h-full flex flex-col"><RegistraServiceWorker />{children}<MenuInferior /></body>
    </html>
  );
}
