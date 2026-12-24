import type { MetadataRoute } from "next";
import { supabase } from "@/lib/supabase";

export const revalidate = 3600;

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const base = "https://curimba-digital.vercel.app";
  if (!process.env.NEXT_PUBLIC_SUPABASE_URL || !process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY) {
    return [
      { url: base, changeFrequency: "weekly", priority: 1 },
      { url: `${base}/conhecimento`, changeFrequency: "monthly", priority: 0.8 },
    ];
  }
  const { data } = await supabase
    .from("pontos")
    .select("slug, created_at")
    .eq("aprovado", true)
    .order("titulo");

  return [
    { url: base, changeFrequency: "weekly", priority: 1 },
    { url: `${base}/conhecimento`, changeFrequency: "monthly", priority: 0.8 },
    ...(data || [])
      .filter((ponto) => ponto.slug)
      .map((ponto) => ({
        url: `${base}/ponto/${ponto.slug}`,
        lastModified: ponto.created_at ? new Date(ponto.created_at) : undefined,
        changeFrequency: "monthly" as const,
        priority: 0.8,
      })),
  ];
}
