import type { MetadataRoute } from "next";

export default function manifest(): MetadataRoute.Manifest {
  return {
    name: "Curimba Digital",
    short_name: "Curimba",
    description: "Biblioteca de pontos de Umbanda para usar na gira, mesmo sem internet.",
    start_url: "/",
    display: "standalone",
    background_color: "#020617",
    theme_color: "#020617",
    icons: [
      {
        src: "/logo.png",
        sizes: "701x701",
        type: "image/png",
        purpose: "any",
      },
    ],
  };
}
