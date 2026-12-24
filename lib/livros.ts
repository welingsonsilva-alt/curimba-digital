// Livros indicados na Área de Conhecimento (/conhecimento).
//
// COMO COLOCAR O LINK DE AFILIADO (Welingson):
// 1. Gere o link de afiliado do livro (Mercado Livre, Amazon etc.).
// 2. Cole o link entre as aspas do campo `linkAfiliado` do livro, abaixo.
// 3. Salve, faça commit e publique. O botão "Comprar o livro" passa a
//    aparecer sozinho na página.
// Enquanto o campo estiver vazio (""), o botão fica desabilitado com o
// aviso "Link de compra em breve". Nunca cole um link comum aqui: só o
// link de afiliado, para o aviso de transparência da página ser verdade.
//
// Não hospedamos o PDF destes livros: são obras de editora, com direitos
// reservados. Aqui fica só a ficha, o resumo e o link de compra.

export interface LivroIndicado {
  titulo: string;
  autor: string;
  editora: string;
  detalhe: string;
  resumo: string;
  /** Cole aqui o link de afiliado gerado. Vazio = botão desabilitado. */
  linkAfiliado: string;
}

export const LIVROS_INDICADOS: LivroIndicado[] = [
  {
    titulo: "ABC do Ogã: O Valor da Curimba na Umbanda",
    autor: "Severino Sena",
    editora: "Madras",
    detalhe: "184 páginas",
    resumo:
      "Apresenta o universo do ogã, com os toques detalhados: posição das mãos e locais de toque no atabaque, com numeração ritmada. Traz pontos de defumação, batimento de cabeça, toalhas, pemba e visita, e pontos das linhas de orixás e entidades com explicação, saudações e sincretismos. Também classifica os pontos por categoria (chamada, subida, firmeza, coroa, demanda, agradecimento e saudação), para cantar o ponto certo no momento certo.",
    linkAfiliado: "",
  },
  {
    titulo: "O Livro Básico dos Ogãs",
    autor: "Sandro da Costa Mattos",
    editora: "Ícone",
    detalhe: "Edição de 2005",
    resumo:
      "Manual de formação do ogã a partir de 20 anos de experiência do autor, até chegar a alabê. Fala de música e religiosidade, da história dos tambores e do atabaque e dos instrumentos auxiliares. Passa pelos títulos e cargos do ogã, pelas denominações nas nações africanas, mediunidade, iniciação, comportamento e disciplina. Traz saudações, pontos cantados, toques e ritmos, além de cobertura, firmeza, cruzamento e energização dos atabaques, como alimentar, descarregar e trocar o couro, guias e colares, manutenção e montagem do instrumento, letras de pontos e o Hino da Umbanda.",
    linkAfiliado: "",
  },
];
