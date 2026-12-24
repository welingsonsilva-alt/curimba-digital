// Conteúdo base da Área de Conhecimento (/conhecimento).
// Fundamentos, toques e glossário são editáveis no painel admin, aba
// Conhecimento, como itens tipo informacao com seção Fundamentos, Toques
// ou Glossário em public.conhecimento_itens (seed em
// supabase/migrations/20261224102100_conhecimento_textos.sql).
// Os textos abaixo são só a reserva: valem quando a seção ainda não tem
// itens no banco, para a página nunca ficar vazia.
// RASCUNHO: textos genéricos e respeitosos, sem fundamento fechado de
// nenhuma casa. O Welingson revisa e ajusta pelo painel.

export interface TextoConhecimento {
  titulo: string;
  paragrafos: string[];
}

export const FUNDAMENTOS: TextoConhecimento[] = [
  {
    titulo: "O que é a curimba",
    paragrafos: [
      "A curimba é o conjunto de cantos, toques e ritmos que sustenta o trabalho espiritual na gira. É pelo ponto cantado e pelo toque do atabaque que a casa chama, saúda, firma e agradece às forças que estão trabalhando.",
      "Cada ponto tem o seu momento: abrir, defumar, chamar uma linha, firmar, subir e encerrar. Cantar o ponto certo, na hora certa, ajuda a gira a correr com ordem, respeito e axé. Por isso a curimba se estuda com calma e se aprende também ouvindo quem já tem estrada.",
    ],
  },
  {
    titulo: "O papel do ogã",
    paragrafos: [
      "O ogã é quem cuida da curimba: toca o atabaque, puxa e sustenta os pontos e ajuda a manter o ritmo e a energia do trabalho do começo ao fim.",
      "Mais do que tocar bem, o ogã precisa de disciplina, atenção e respeito pelo fundamento da casa. Ele observa a gira, percebe o momento de cada ponto e trabalha junto com a direção espiritual, sem chamar atenção para si. É um cargo de confiança e de serviço.",
    ],
  },
  {
    titulo: "O atabaque",
    paragrafos: [
      "O atabaque é o instrumento principal da curimba. O som do couro, tocado com as mãos, marca o ritmo dos pontos e ajuda a firmar a energia da gira.",
      "Como instrumento sagrado, ele pede cuidado: limpeza, cobertura quando não está em uso, atenção ao couro e ao afinamento, sempre conforme o fundamento de cada casa. Tratar o atabaque com respeito faz parte do aprendizado de quem toca.",
    ],
  },
  {
    titulo: "Defumação, abertura e fechamento",
    paragrafos: [
      "A gira costuma começar com a defumação, que limpa e prepara o ambiente e as pessoas para o trabalho. Depois vêm os pontos de abertura e de saudação, que chamam e reverenciam as forças da casa.",
      "No fim, os pontos de encerramento agradecem, firmam o que foi feito e fecham o trabalho com respeito. A ordem e os pontos de cada momento variam conforme o fundamento de cada terreiro, e é esse fundamento que deve ser seguido.",
    ],
  },
];

// Linhas que já existem na biblioteca. A cor vem de lib/cores.ts.
// Limitação atual: a biblioteca (página inicial) ainda não aceita filtro
// por endereço (ex.: /?linha=Ogum), então cada cartão abre a biblioteca e
// a pessoa escolhe a pasta da linha no topo. Quando o filtro por
// parâmetro existir, é só trocar o href aqui.
export const LINHAS_CONHECIMENTO: string[] = [
  "Oxalá",
  "Iemanjá",
  "Ogum",
  "Oxóssi",
  "Xangô",
  "Iansã",
  "Nanã",
  "Obaluaê",
  "Oxum",
  "Exu",
  "Pombagira",
  "Pretos Velhos",
  "Caboclos",
  "ZÉ PILINTRA",
  "ERÊ / BEIJADA",
  "Ciganos",
  "Baianos",
  "Marinheiros",
  "Boiadeiros",
  "Oriente",
  "Cangaço",
  "Yabás",
  "Defumação",
  "Abertura",
  "Outros",
];

export interface Toque {
  nome: string;
  descricao: string;
}

// RASCUNHO genérico, para o Welingson revisar: nome e uso de cada toque
// variam conforme a casa e a nação.
export const TOQUES: Toque[] = [
  {
    nome: "Ijexá",
    descricao:
      "Toque cadenciado e balançado, muito conhecido nas giras. Costuma acompanhar pontos de linhas mais serenas e pede a mão firme sem acelerar.",
  },
  {
    nome: "Congo",
    descricao:
      "Toque marcado e dançante, bastante usado nos pontos de trabalho. O desenho das mãos se repete e sustenta o canto da casa inteira.",
  },
  {
    nome: "Barravento",
    descricao:
      "Toque mais rápido e movimentado, que levanta a energia da gira. Pede atenção para não atropelar o ponto cantado.",
  },
  {
    nome: "Cabula",
    descricao:
      "Toque tradicional, de andamento firme, presente em muitas casas. Como os outros, o jeito de tocar muda conforme o fundamento.",
  },
  {
    nome: "Nagô",
    descricao:
      "Toque de raiz africana, com desenho próprio das mãos no couro. É um dos ritmos clássicos que o ogã estuda na formação.",
  },
];


export interface TermoGlossario {
  termo: string;
  explicacao: string;
}

// RASCUNHO de uma linha por termo, para o Welingson revisar.
export const GLOSSARIO: TermoGlossario[] = [
  { termo: "Gira", explicacao: "O trabalho espiritual da casa, com cantos, toques e atendimento." },
  { termo: "Congá", explicacao: "O altar do terreiro, onde ficam as imagens e os elementos sagrados." },
  { termo: "Pemba", explicacao: "Giz sagrado usado para riscar pontos e firmar trabalhos." },
  { termo: "Assentamento", explicacao: "Elementos firmados de uma força ou entidade, conforme o fundamento da casa." },
  { termo: "Firmeza", explicacao: "Ponto ou ato que fortalece e sustenta a energia do trabalho." },
  { termo: "Demanda", explicacao: "Trabalho ou ponto voltado a desfazer cargas e demandas espirituais." },
  { termo: "Subida", explicacao: "Ponto que encerra a presença da entidade e agradece pelo trabalho." },
  { termo: "Chamada", explicacao: "Ponto que chama uma linha ou entidade para o trabalho." },
  { termo: "Curimba", explicacao: "Os cantos, toques e ritmos que sustentam a gira." },
  { termo: "Ogã", explicacao: "Quem cuida da curimba: toca, canta e sustenta o ritmo da gira." },
  { termo: "Alabê", explicacao: "Ogã mais experiente, que comanda os toques e a curimba da casa." },
  { termo: "Ponto riscado", explicacao: "Desenho feito com pemba que representa a força ou entidade." },
];

export type TipoConhecimento = "apostila" | "livro" | "informacao";

export interface ConhecimentoItem {
  id: string;
  tipo: TipoConhecimento;
  titulo: string;
  autor: string | null;
  descricao: string | null;
  link_url: string | null;
  arquivo_path: string | null;
  imagem_url: string | null;
  secao: string | null;
  ordem: number;
  publicado: boolean;
  criado_em: string;
}

const URL_PUBLICA_APOSTILAS =
  "https://qsgpkqmlgpnawkceciki.supabase.co/storage/v1/object/public/apostilas/";

/** Endereço para ler/baixar uma apostila: link externo ou arquivo do bucket. */
export function urlDaApostila(item: ConhecimentoItem): string | null {
  if (item.link_url) return item.link_url;
  if (item.arquivo_path) return URL_PUBLICA_APOSTILAS + item.arquivo_path;
  return null;
}
