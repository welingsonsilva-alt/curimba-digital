-- Transcrição Exu das apostilas: 79 pontos de linha clara para public.pontos (aprovado=true)
-- e 8 duvidosos como rascunho em public.sugestoes_pontos (status pendente).
-- Gerado a partir de transcricao-exu.md. Sem links. NÃO aplicado no banco nesta etapa.

-- 1) Linha/entidade clara: publica direto
with dados(titulo, linha, letra, slug) as (
  values
  ('Vi um menino sentado na encruza', 'Exu', 'Vi um menino sentado na encruza
Perguntei o que que foi,
perguntei, o que que faz (2x)
Eu vim aqui desmanchar feitiço
Mas pra Calunga
eu já vou voltar (2x)

Eu sou Exu Mirim, e aprendi a trabalhar
Quem me ensinou, foi Seu Tranca Rua
O seu feitiço, eu vou quebrar

Vi um menino sentado na encruza
Perguntei o que que foi,
perguntei, o que que faz (2x)
Quero um marafo pra beber
E um charuto pra fumar
O seu feitiço, eu mandei embora
Para nunca mais voltar

Vi um menino sentado na encruza
Perguntei o que que foi,
perguntei, o que que faz (2x)
[trecho incerto]', 'vi-um-menino-sentado-na-encruza'),
  ('De onde eu venho', 'Exu', 'De onde eu venho
As almas não gostam de mim (2x)
Eu sou pequenininho,
Eu sou Exú Mirim (2x)

Oh, meu senhor, das almas
Me diga quem vem aí (2x)
Ele é pequenininho,
Ele é Exú Mirim (2x)

Oh, meu senhor, das Almas
Não faça pouco de mim (2x)
Porque eu sou pequenininho
Eu sou Exu Mirim (2x)', 'de-onde-eu-venho'),
  ('Entrei no cemitério', 'Exu', 'Entrei no cemitério
às onze horas do dia
Exu se levantava
E a catacumba tremia
Din, din, don
A catacumba tremia
Exu se levantava
E a catacumba tremia', 'entrei-no-cemiterio'),
  ('Ogum mandou, te coroou', 'Exu', 'Ogum mandou, te coroou
Fogo de palha pra Exu ir embora
Auê, caminho de Angola
Que Exu vai embora (2x)', 'ogum-mandou-te-coroou'),
  ('Sr. Exú, da uma volta lá fora', 'Exu', 'Sr. Exú, da uma volta lá fora.
Quem for bom traga pra dentro,
Quem não for deixa lá fora.', 'sr-exu-da-uma-volta-la-fora'),
  ('Exu me deu, Exu vai me dar', 'Exu', 'Exu me deu, Exu vai me dar
É luz que clareia
o meu caminhar (2x)

Quem é da banda sabe como é
Quem é da banda não perde a fé
Quem é da banda
conhece os mistérios de lá
Tarda mas não falha,
sua hora vai chegar (2x)

Galo cantou na madrugada
Uma banda sem Exu
Não se pode fazer nada
Ele é o ontem, é o hoje, é o amanhã
Exu trabalha, firma ponto meu ogã
Lá na porteira e na encruzilhada
Na figueira da calunga
ou lá na estrada
Ele girou, ele vai girar
Pra trazer mensagens
dos nossos Orixás
Exu é força é comunicação
É energia, é o nosso Guardião
Exu é Mojuba
É o Universo a se multiplicar
Mistérios da vida a se renovar
É o fundamento
Laroyê é Mojuba', 'exu-me-deu-exu-vai-me-dar'),
  ('Lá na porteira', 'Exu', 'Lá na porteira
eu deixei meu sentinela (2x)
Eu deixei Tata Caveira
Tomando conta da cancela

Lá na porteira
eu deixei meu sentinel (2x)
Eu deixei João Caveira
Tomando conta da cancela

Lá na porteira
eu deixei meu sentinel (2x)
Eu deixei Tiriti
Tomando conta da cancela

Lá na porteira
eu deixei meu sentinel (2x)
Eu deixei Tranca Ruas
Tomando conta da cancela

Lá na porteira
eu deixei meu sentinel (2x)
Eu deixei Mau Olhado
Tomando conta da cancela

Lá na porteira
eu deixei meu sentinel (2x)
Eu deixei Caverinha
Tomando conta da cancela', 'la-na-porteira'),
  ('Com ele não tem mistério', 'Exu', 'Com ele não tem mistério, não tem magia, não tem segredo
Com ele não tem mistério, não tem magia, não tem segredo
Ele é o rei da calunga, seu nome Exu Morcego
Ele é o rei da calunga, seu nome Exu Morcego', 'com-ele-nao-tem-misterio'),
  ('Comigo ninguém pode', 'Exu', 'Comigo ninguém pode
E nem há de poder
Minha banda é mais forte
Que a banda de você
Saravá Umbanda
Saravá Quimbanda
Saravá quem manda
Saravá você', 'comigo-ninguem-pode'),
  ('Eu vou, eu vou chamar meu povo', 'Exu', 'Eu vou, Eu vou. Eu vou, eu vou chamar meu povo.
Eu vou mandar chamar meu povo.
Lá nas Sete Encruzilhadas, Eu vou mandar chamar meu povo.
Sem Exu não se faz nada.', 'eu-vou-eu-vou-chamar-meu-povo'),
  ('Sete velas no cruzeiro', 'Exu', 'Sete velas no cruzeiro
Há menino a trabalhar
Sete copos de marafo
Pro Mirim eu vou levar
Vou levar lá no cruzeiro
Vou pedir a proteção
Sei que vão me ajudar
Porque o Mirim é meu irmão', 'sete-velas-no-cruzeiro'),
  ('Vai se embora Exu', 'Exu', 'Vai se embora Exu
Não tropeça no caminho
Passa no quintal dos outros
Mas não mexa com vizinho', 'vai-se-embora-exu'),
  ('Ê, seu Exu, pra que tanta demora', 'Exu', 'Ê seu exú, pra que tanta demora
Dono da casa já disse
é hora é hora é hora (2x)
Exú já comeu
Exú já bebeu
Agora quem manda
Na banda sou eu (2x)', 'e-seu-exu-pra-que-tanta-demora'),
  ('Olha não mexa comigo não', 'Exu', 'Olha não mexa comigo não
Olha não mexa comigo não
Que a porta do cemitério
Será a tampa do seu caixão', 'olha-nao-mexa-comigo-nao'),
  ('Quem nunca viu vem ver', 'Exu', 'Quem nunca viu vem ver
Caldeirão sem fundo ferver (2x)
Deu meia noite, cemitério treme
Catacumba racha
E o defunto geme (2x)', 'quem-nunca-viu-vem-ver'),
  ('A sua casa não tem parede', 'Exu', 'A sua casa não tem parede
Não tem janela e não tem nada (2x)
Aonde é, aonde é que Exu mora
Exu mora na encruzilhada (2x)', 'a-sua-casa-nao-tem-parede'),
  ('Exu é moço branco', 'Exu', 'Exu é moço branco
E é faceiro no andar (2x)
Quem não paga pra Exu
Exu dá e torna a tirar (2x)', 'exu-e-moco-branco'),
  ('É a hora, é chegada a hora', 'Exu', 'É a hora, é chegada a hora
De firmar nossa porteira com a
força da falange dos caveiras (2x)

Vamos todos bater palmas
Para quando exú chegar
Quero ver sua gargalhada
Até o dia clarear
Ele vem do cemitério
Ele vem lá da calunga
Saravá joão caveira
E seu sete catacumbas

É a hora, é chegada a hora
De firmar nossa porteira com a
força da falange dos caveiras (2x)

O primeiro enviado
é o seu Tata Caveira
Vou chamar João Caveira
E também sete porteiras
Todos eles mensageiros
Do nosso pai omulú
Por isso hoje a na gira
Vamos saravá exú

É a hora, é chegada a hora
De firmar nossa porteira com a
força da falange dos caveiras (2x)', 'e-a-hora-e-chegada-a-hora'),
  ('Um lindo clarão, lá do céu', 'Exu', 'Um lindo clarão, lá do céu,
fez a Lua brilhar
Um raio iluminou e
surgiu lá na terra
um grande Orixá (2x)
Do fogo levantou,
para caminhar
Em cada passo que dava
Uma grande jornada
pra quem com ele andar.
O que Exu plantou, pode acreditar,
Ele plantou a coragem,
a disciplina e a lealdade,
Sempre vai lhe ajudar.
O que você plantou,
e não acreditar,
Se lhe faltar a coragem,
a disciplina e a lealdade,
Exu vai lhe cobrar.
E não há mal algum,
pense o que quiser
Exu não é o mal,
Exu é o meu guardião,
meu guardião da fé. (3x)', 'um-lindo-clarao-la-do-ceu'),
  ('Olha não mexa com o povo da Calunga', 'Exu', 'Olha não mexa com
O povo da Calunga (2x)
A cova pode ser rasa,
Mas a terra é profunda (2x)

Não é brincadeira
Pense bem antes de entrar
Tem guardião na porteira
Sentinela a vigiar
Não faça aos outros
O que não quer receber
Pois o mal se torna o dobro
Quando volta pra você

Olha não mexa com
O povo da Calunga (2x)
A cova pode ser rasa,
Mas a terra é profunda (2x)

Tome cuidado com aquilo que pedir
Pois perde a tranquilidade quem
vive para destruir
Preste atenção
No caminho que escolher
Pode não haver retorno
Quando se arrepender', 'olha-nao-mexa-com-o-povo-da-calunga'),
  ('A balança lhe pesa', 'Exu', 'A balança lhe pesa
É hora, é hora
Preto velho chama
E Exu vai embora', 'a-balanca-lhe-pesa'),
  ('A bananeira que plantei a meia-noite', 'Exu', 'A bananeira que plantei a meia noite
E que deu cacho na beira do caminho
Eu quero ver se este cabra é valente
Se risca ponto contra feiticeiro
Exu se chama amarra nó (4x)', 'a-bananeira-que-plantei-a-meia-noite'),
  ('Abre a porta da gira', 'Exu', 'Abre a porta da gira
Deixa a gira girar
São os filhos da Quimbanda
Que aqui vêm pra trabalhar', 'abre-a-porta-da-gira'),
  ('Cambone, camboninho meu', 'Exu', 'Cambone, camboninho meu
Meu cambone
Olha que Exu vai a oló (2x)
Ele vai seu cavalo fica ó cambone
Ele vai numa gira só (2x)', 'cambone-camboninho-meu'),
  ('Canta, seu Tranca Rua', 'Exu', 'Canta, seu Tranca Rua
Canta como canta o rouxinol
Canta, seu Tranca Rua
Canta como canta o rouxinol
Quando ele canta ninguém lhe dá valor
Mas como Exu da encruzilhada
Tranca Rua é o maior
Quando ele canta ninguém lhe dá valor
Mas como Exu da encruzilhada
Tranca Rua é o maior', 'canta-seu-tranca-rua'),
  ('Chegou na cangira de Umbanda', 'Exu', 'Chegou na cangira de Umbanda
Seo Tranca Ruas (2x)
Quem está de ronda é meu Pai (2x)

Seo Tranca Ruas
Me cubra com sua capa
Quem tem sua capa escapa (2x)
A sua capa é um manto de caridade
Sua capa cobre tudo
Só não cobre a falsidade', 'chegou-na-cangira-de-umbanda'),
  ('Choveu e a lua se escondeu', 'Exu', 'Choveu e a lua se escondeu
Era festa de Exu
Exu não apareceu
Choveu e a lua se escondeu
Era festa de Exu
Exu não apareceu
Mas, de repente, ouviu-se uma gargalhada
Era seu Tranca Rua, senhor da encruzilhada
Mas, de repente, ouviu-se uma gargalhada
Era seu Tranca Rua, senhor da encruzilhada', 'choveu-e-a-lua-se-escondeu'),
  ('Com licença da Umbanda', 'Exu', 'Com licença da Umbanda
Pra Quimbanda eu vou virar (2x)
Vou chamar todos os Exus
Para todo mal levar (2x)
Oi, dá licença ê
Oi, dá licença a
Oi dá licença ê
Pra firmar nosso Congá (2x)
Desci, desci, a Umbanda me chamou (2x)
Na minha banda sou maior
Oxalá ainda é maior (2x)', 'com-licenca-da-umbanda'),
  ('E mojuba seu Exu Rei e mojuba', 'Exu', 'E mojuba seu Exu Rei e mojuba
E mojuba seu Exu Rei e mojuba
E mojuba seu Exu Rei e mojuba
Seu Tranca Rua na quimbanda e mojuba
E mojuba seu Tranca Rua na quimbanda e mojuba
E mojuba seu Tranca Rua na quimbanda e mojuba
Sete Tronqueiras na magia e mojuba
E mojuba Sete Tronqueiras na magia e mojuba
E mojuba Sete Tronqueiras na magia e mojuba
E a Pombo Gira na defesa e mojuba
E mojuba a Pombo Gira e mojuba
E mojuba a Pombo Gira e mojuba
E mojuba Exu Veludo e mojuba
E mojuba Exu Veludo e mojuba
E mojuba Exu Veludo e mojuba
Seu Gira Mundo na virada e mojuba
E mojuba seu Gira Mundo e mojuba
E mojuba seu Gira Mundo e mojuba
Sete Porteiras no retorno e mojuba
E mojuba Sete Porteiras e mojuba', 'e-mojuba-seu-exu-rei-e-mojuba'),
  ('Ele pulou brasa', 'Exu', 'Ele pulou brasa
Ele pulou a porteira
Ele pulou brasa
Ele pulou a porteira
Tacou fogo no paiol
Numa brincadeira
Tacou fogo no paiol
Numa brincadeira
É mirim, É mirim
É exú travesso (2x)', 'ele-pulou-brasa'),
  ('Ele é Exu, é Exu Mirim', 'Exu', 'Ele é Exu, é Exu Mirim
Não me nega nada
Sempre me diz sim', 'ele-e-exu-e-exu-mirim'),
  ('Estava curiando na encruza', 'Exu', 'Estava curiando na encruza
Quando a banda me chamou
Estava curiando na encruza
Quando a banda me chamou
Exu no terreiro é rei
Na encruza, ele é doutor
Exu vence demanda
Exu é curador', 'estava-curiando-na-encruza'),
  ('Estava dormindo na beira do mar', 'Exu', 'Estava dormindo na beira do mar
Estava dormindo na beira do mar
Quando a alma me chamou para trabalhar
Quando a alma me chamou para trabalhar
Acorda, Tranca Rua, vai vigiar
Acorda, Tranca Rua, vai vigiar
O inimigo está invadindo a porteira do curral
O inimigo está invadindo a porteira do curral
Põe a mão nas suas armas e vai guerrear
Poe a mão nas suas armas e vai guerrear
Bota inimigo para fora, para nunca mais voltar
Bota inimigo para fora, para nunca mais voltar', 'estava-dormindo-na-beira-do-mar'),
  ('Eu fui no mato, oi ganga', 'Exu', 'Eu fui no mato, oi ganga
Cortar cipó, oi ganga
Eu vi um bicho, oi ganga
Não era bicho, oi ganga
Era um Exu, oi ganga
De um olho só, oi ganga', 'eu-fui-no-mato-oi-ganga'),
  ('Eu vim lá do fundo do buraco', 'Exu', 'Eu vim lá do fundo do buraco
Aqui nesse terreiro trabalhar
Vou levar toda a sujeirada embora
E a corrente bem limpinha eu vou deixar', 'eu-vim-la-do-fundo-do-buraco'),
  ('Exu Arranca Toco', 'Exu', 'Oh meu Senhor das Almas
De mim não faça pouco (2x)
Olha lá que ele é Exu
É Exu Arranca Toco (2x)', 'exu-arranca-toco'),
  ('Exu Capa Preta', 'Exu', 'Com faca de dois gumes
Não se deve brincar
Chegou seu Capa Preta
Que vem trabalhar (2x)', 'exu-capa-preta'),
  ('Exu Caveira', 'Exu', 'Eu entrei lá na calunga
e parei lá no cruzeiro.
Veio um vento forte
e levantou poeira.
(Laroyê Exu, Saravá o Exu Caveira)
Eu entrei lá na calunga
e parei lá no cruzeiro.
Veio um vento forte e
levantou poeira.
Zua zuo, zua zueira.
Aquele vento era Exu Caveira.
Zua zuo, zua zueira.
Aquele vento era Exu Caveira.
Marimbondo pequenino
não tem medo de ninguém.
Ele é o Exu Caveira
e só trabalha para o Bem.
Se você não acredita
é melhor acreditar
Ele é o Exu Caveira
aqui e em qualquer lugar.
Zua zuo, zua zueira.
Aquele vento era Exu Caveira.
Zua zuo, zua zueira.
Aquele vento era Exu Caveira.
Vento forte, vento fraco,
na Calunga tem Poder.
Esta Poeira é do Caveira
e ele vem nos defender.
Vento forte, vento fraco,
na Calunga tem Poder.
Esta Poeira é do Caveira
e ele vem nos defender.
Zua zuo, zua zueira.
Aquele vento era Exu Caveira.
Zua zuo, zua zueira.
Aquele vento era Exu Caveira.', 'exu-caveira'),
  ('Exu Caveirinha', 'Exu', 'Exu Caveirinha
Venha trabalhar
Levanta dessa tumba
Faz pedra rolar
Na mão esquerda a foice
Na cinta o punhal
Não sai da linha, mano
Pra não se dar mal', 'exu-caveirinha'),
  ('Exu do Lodo', 'Exu', 'Na praia deserta eu vi Exu,
O meu corpo todo tremeu. (2x)
Arriei o seu marafo.
Saravei Exu do Lodo. (2x)
Na praia deserta eu vi Exu.
O meu corpo todo tremeu. (2x)
Acendi o seu charuto
Saravei Exu do Lodo. (2x)', 'exu-do-lodo'),
  ('Exu Gira Mundo', 'Exu', 'Eu quero ver correr
Eu quero ver balancear
Chegou seu Gira Mundo
Na Umbanda vai girar', 'exu-gira-mundo'),
  ('Exu Marabô (É de Marabô)', 'Exu', 'É de Marabô
Pra poder chamar Exu
Exu é de querer, querer. (2x)
Ó eu tô aí, (2x)
Quem foi que me chamou
Olha lá que eu sou Exu E me chamo Marabô', 'exu-marabo-e-de-marabo'),
  ('Exu Marabô (Mais um dia de jornada)', 'Exu', 'Mais um dia de jornada
Eu parei na encruzilhada
Eu chamei seu Marabo
Pedi para que ele me ajudasse
Pois estava tão cansado,
perdido e com dor..
O, o, o eu chamei seu Marabo
O, o, o eu chamei seu Marabo
Foi quando ele me respondeu
O caminho está traçado
Não se distraia com a dor
Eu tenho muito orgulho de você
Tenha força, tenha fé
Pois eu sou seu protetor...
O, o, o eu chamei seu Marabo
O, o, o eu chamei seu Marabo', 'exu-marabo-mais-um-dia-de-jornada'),
  ('Exu Marabô (Ventou no canavial)', 'Exu', 'Ventou no canavial
Um trovão lá no céu ecoou
Salve Iansã e Xangô
Salve a coroa do Exu Marabô', 'exu-marabo-ventou-no-canavial'),
  ('Exu Mau-Olhado', 'Exu', 'Lá no mato
O Exu de um olho só
Ele é Exu mal-olhado
o desatador de nós (2x)
Gira-Gira mau olhado
Vem trazendo a feitiçaria
Vai quebrando o quebranto
E toda a macumbaria
Seu Mau-olhado
Ele não vem em vão (2x)
Trabalhando na Umbanda
Ele quebra a maldição (2x)', 'exu-mau-olhado'),
  ('Exu me disse que dançar nagô é bom', 'Exu', 'Exu me disse que dançar nagô é bom
Exu me disse que dançar nagô é bom
Dançar nagô é bom
Dançar nagô é bom
Dançar nagô é bom
Dançar nagô é bom', 'exu-me-disse-que-dancar-nago-e-bom'),
  ('Exu Meia-Noite', 'Exu', 'Deu meia noite na terra e no mar
Deu meia noite na terra e no mar
Deu no mato, na calunga, deu em todo lugar
Deu no mato, na calunga, deu em todo lugar
Seu Meia Noite, não tem hora para chegar
Seu Meia Noite, não tem hora para chegar
Quando chega meia noite, chega em todo lugar
Quando chega meia noite, chega em todo lugar', 'exu-meia-noite'),
  ('Exu Mirim no escuro', 'Exu', 'Exu Mirim no escuro
Cambalhota, sobe muro
Dá um tapa, dá um murro
Pra demanda atrapalhar
Atrapalha até quiumba
Tira o nome da macumba
Espanta coisa ruim pra nunca
Nunca mais incomodar', 'exu-mirim-no-escuro'),
  ('Exu Morcego', 'Exu', 'O céu escureceu
Exu bateu asas na Calunga (2x)
Voou, voou
Exu Morcego já chegou', 'exu-morcego'),
  ('Exu Pimenta', 'Exu', 'Todo mundo quer
Só a Umbanda é que agüenta
Chega, chega no terreiro
Chega, chega Exu Pimenta', 'exu-pimenta'),
  ('Exu Quebra Ossos', 'Exu', 'Ele vem vindo,
vem descendo a ladeira (2x)
Ele é seu Quebra ossos,
ele é exu Caveira (2x)
Seu Quebra Ossos
eu mandei chamar (2x)
Vem descendo a ladeira,
vem descer no meu congá (2x)', 'exu-quebra-ossos'),
  ('Exu Sete da Lira', 'Exu', 'Sou Exu, trabalho no canto
Quando canto
desmancho quebranto
Sete cordas têm minha viola
Vou na gira de lenço e cartola
Viola é tridente Cigarro é charuto
Bebida é marafo
Sou Sete da Lira
Derrubo inimigo, ponteiro de aço', 'exu-sete-da-lira'),
  ('Exu Tiriri', 'Exu', 'Exu Tiriri de Umbanda
Dono da encruzilhada
Risca o ponto, presta contas
Ao romper da madrugada (2x)
O mal que aqui entrou
Ele entrou e vai sair
Pegou ele pelo rabo
E entregou pro Tiriri', 'exu-tiriri'),
  ('Exu Tranca Ruas da Encruzilhada', 'Exu', 'Abre caminho
Deixa a lua clareá
Seo Tranca Ruas
Arreia aqui nesse congá
Sua morada
Firma em toda encruzilhada
Não dando rumo
Para o mal enaltecer
Seo Taiunan
Vem despertando na alvorada
Assim o dia pode então amanhecer', 'exu-tranca-ruas-da-encruzilhada'),
  ('Exu Tranca Ruas de Embaré', 'Exu', 'Eu tenho fé, eu tenho fé
Tenho fé nesse Exu
Que é Tranca Ruas de Embaré', 'exu-tranca-ruas-de-embare'),
  ('Exu Veludo', 'Exu', 'Ninguém pode comigo
Eu posso com tudo
Lá na encruzilhada ele
É seu Exu Veludo (2x)
Exu veludo é um Exu muito lindo
Na banda e em qualquer lugar

Ninguém pode comigo
Eu posso com tudo
Lá na encruzilhada
Ele é Exu Veludo
Oi salve o sol
Oi salve a lua (2x)
Na encruzilhada
Posso com tudo
Porque eu sou
Exu Veludo
Eu sou Exu Veludo
E vim lá da Quimbanda
Eu vim neste terreiro
Pra salvar filhos de Umbanda (2x)', 'exu-veludo'),
  ('Exu vem ver', 'Exu', 'Exu vem ver
Exu vem cá
Exu vem ver a encruzilhada balançar', 'exu-vem-ver'),
  ('Exu é malelê', 'Exu', 'Exu é malelê
Exu pimenta qui ganga
Ganga num ganga malecô
Exu pimenta qui ganga', 'exu-e-malele'),
  ('Exu, Exu das Sete Encruzilhadas', 'Exu', 'Exu, Exu das Sete encruzilhadas
Exu, Exu, sem Exu não se faz nada
Exu, Exu das Sete encruzilhadas
Exu, Exu, sem Exu não se faz nada
Em cima daquela mesa
Tem sete espadas cruzadas
Salve o Seu Tranca Ruas e o Seu Sete Encruzilhadas', 'exu-exu-das-sete-encruzilhadas'),
  ('Exu Caveirinha (Mirim)', 'Exu', 'Eu fui lá na calunga
levar flores no cruzeiro
E no meio do caminho,
vi um menino de preto e vermelho (2x)
Se chamava exú mirim,
caveirinha ele é
Oh não mexe com esse moleque,
ele é amigo de lucifer
Exu êêê... Exú, Exú Mirim,
me defenda dos inimigos,
toma conta de mim (2x)', 'exu-caveirinha-mirim'),
  ('Festa Exu Tiriri', 'Exu', 'É meia noite em ponto
e o galo cantou (2x)
Cantou pra anunciar
que tiriri chegou (2x)
Ele vem da calunga
De capa e cartolae tridente na mão
Esse exú de fé
É quem nos traz o axé
E nos dá proteção
Ele é exú odara
E vem pra trabalhar
Com seu punhal ele cura
Ele corta demanda, ele salva, ele
Cura, exú é mojubá
Laroyê exú exú é mojubá
Eu perguntei a ele o que é exú
Ele veio me falar (2x)
Exú é caminho, é energia, é
Vida, é determinação
É cumpridor da lei, exú é
Esperto, exú é guardião
Exú trabalho, é alegria veloz,
Exú é viver, é a magia, é o encanto
é o fogo no sangue, na veia
vibrando, exú é lazer
Laroyê exú
Exú é mojubá tras sua falange
exú tiriri para trabalhar (2x)
Vem seu tranca-ruas,
Maria Padilha e exú Marabô
Sete encruzilhadas, seu Zé
Pilintra aqui chegou
Maria Mulambo, Maria Farrapo e
Dona Figueira
Dona Sete Saias, pombogira
Menina e Rosa Vermelha
Sete Catacumbas, exú Caveira
Firma o ponto aqui
E o exú Capa Preta anunciou a
Festa do exú tiriri', 'festa-exu-tiriri'),
  ('Firmeza do Ponto', 'Exu', 'Exu... vai firmar seu ponto
Aqui nesse terreiro (2x)
Deu meia-noite na lua
Deu meio-dia no sol (2x)', 'firmeza-do-ponto'),
  ('Funk do Exu Mirim', 'Exu', 'Eu venho lá de baixo
Do fundo do buraco
Eu sou pequenininho
Eu sou é cabra macho
Abriu janela, deixa que eu fecho
Me dá um cigarro, eu cuido do seu carro
Eu moro na rua e tenho companhia
Eu venho com Exu
Exu é quem me guia (2x)', 'funk-do-exu-mirim'),
  ('João Caveira', 'Exu', 'João Caveira vem,
vem me ajudar (2x)
Mirongá é boa
Só pra quem sabe girar
Eu corro o céu
Eu corro a terra
Eu corro o mar
Também corro a encruzilhada
Para todo mal levar

Abram alas que aí vem Seo João
Com sua caveira na mão (2x)
Ele vem da Calunga
Ele vem no Congá
Mas ele vem pra ver seus filhos
Que o amam
Mas ele vem pra trabalhar', 'joao-caveira'),
  ('Oi sete, oi sete, oi Sete Encruzilhadas', 'Exu', 'Oi sete, oi sete, oi Sete Encruzilhadas
Toma conta e presta conta
No romper da madrugada
Oi sete, oi sete, oi Sete Encruzilhadas
Toma conta e presta conta
No romper da madrugada
Ninguém pode comigo, eu posso com tudo
Lá na encruzilhada ele é Exu Veludo', 'oi-sete-oi-sete-oi-sete-encruzilhadas'),
  ('Ponto de trabalho', 'Exu', 'Poder, poder Tranca Ruas é quem traz
Poder, poder Tranca Ruas é quem faz
Cuidado com o que diz
Tranca Ruas está por trás
Cuidado com o que faz
Tranca Ruas está por trás', 'ponto-de-trabalho'),
  ('Portão de ferro, cadeado de madeira', 'Exu', 'Portão de ferro, cadeado de madeira
Portão de ferro, cadeado de madeira
É no portão do cemitério
Onde mora Exu Caveira
É no portão do cemitério
Onde mora Exu Caveira', 'portao-de-ferro-cadeado-de-madeira'),
  ('Quando vou ao cemitério', 'Exu', 'Quando vou ao cemitério
Peço licença para entrar
Bato com o pé esquerdo
E começo a saravar
Eu saravo Omolu, Omolu
Seo João Caveira também
E eu peço a proteção
Para o povo do além (2x)', 'quando-vou-ao-cemiterio'),
  ('Quem não é de fé não vai curiar com ele', 'Exu', 'Quem não é de fé não vai curiar com ele
Quem não é de fé não vai curiar com ele
E-a, tem mironga
E-a, tem mironga
Exu vai desmanchar
E-a, tem mironga
E-a, tem mironga
Exu vai desmanchar', 'quem-nao-e-de-fe-nao-vai-curiar-com-ele'),
  ('Se matar um boi, mata na porteira', 'Exu', 'Se matar um boi, mata na porteira
Se matar um boi, mata na porteira
Come a carne toda, deixa o osso para o Caveira
Come a carne toda, deixa o osso para o Caveira
A porteira é larga, deixa o boi passar
Se ele não morre aqui, morre em qualquer lugar
A porteira é larga, deixa o boi passar
Se ele não morre aqui, morre em qualquer lugar', 'se-matar-um-boi-mata-na-porteira'),
  ('Seu Tranca Rua me cobre com sua capa', 'Exu', 'Seu Tranca Rua me cobre com sua capa
Quem tem sua capa, escapa
Quem tem sua capa, escapa
A sua capa é manto de caridade
Sua capa cobre tudo
Só não cobre a falsidade', 'seu-tranca-rua-me-cobre-com-sua-capa'),
  ('Seu Tranca Ruas da Encruzilhada', 'Exu', 'Quando o sol aqui não mais brilhar
Quando a lua seu clarão refletir
É sinal que está na hora
É ele quem chega agora
Já deu meia noite
Tranca Ruas é quem chega aqui (2x)
Jurou amar alguém na encruzilhada
Jurou fazer o bem de madrugada
E hoje com fé companheiro e amigo leal
Quebra feitiço e também desfaz o mal
E toda vez que na rua eu caminhar
E ouvir de longe sua voz a ecoar
Tenho certeza que agora não ando sozinho
Seo Tranca Ruas é o dono do meu caminho', 'seu-tranca-ruas-da-encruzilhada'),
  ('Soltei um pombo', 'Exu', 'Soltei um pombo
Soltei um pombo lá na mata
Mas na pedreira não posou
Aí foi pousar numa encruzilhada
Seu Tranca Rua quem mandou
Aí foi pousar numa encruzilhada
Exu veludo quem mandou', 'soltei-um-pombo'),
  ('Tata Caveira', 'Exu', 'Portão de ferro
Cadeado de madeira (2x)
Quem é que está na gira
É Tata Caveira (2x)', 'tata-caveira'),
  ('Tem morador, de certo tem morador', 'Exu', 'Tem morador
De certo tem morador (2x)
Na casa que o galo canta
Seo Exu é morador
Na casa que o galo canta
De certo tem morador', 'tem-morador-de-certo-tem-morador'),
  ('Ventou bem forte e a mangueira nem tremeu', 'Exu', 'Ventou bem forte e a mangueira nem tremeu
Ventou bem forte e a mangueira nem tremeu
Quando ouviu sua gargalhada, todo mundo estremeceu
Quando ouviu sua gargalhada, todo mundo estremeceu
Cuidado, gente, Exu Mangueira é quimbandeiro
Cuidado, gente, Exu Mangueira é quimbandeiro
Santo Antônio, dê licença para ele entrar nesse terreiro
Santo Antônio, dê licença para ele entrar nesse terreiro', 'ventou-bem-forte-e-a-mangueira-nem-tremeu'),
  ('É Mirim, é Mirim, é Mirim', 'Exu', 'É Mirim é Mirim é Mirim
É Mirim pirim pim pim (2x)
Pisa no galho Pisa no toco
Tira encrença tira sofoco (2x)
É Mirim é Mirim é Mirim
É Mirim pirim pim pim.', 'e-mirim-e-mirim-e-mirim'),
  ('Ô, bode velho, vou cortar seu chifre', 'Exu', 'Ô, bode velho, vou cortar seu chifre,
Ô, bode velho, vou cortar seu chifre,
Cortar o seu rabo e dar para exu comer
Da sua língua vou fazer um chicote
E bater nas costas de quem fala mal de mim
Da sua língua vou fazer um chicote
E bater nas costas de quem fala mal de mim', 'o-bode-velho-vou-cortar-seu-chifre'),
  ('Seu Tata Caveira', 'Exu', 'Seu Tata Caveira
Me cobre com sua capa
Quem tem sua capa escapa (2x)
A sua capa é um manto de caridade
Sua capa cobre tudo
Só não cobre a falsidade', 'seu-tata-caveira')
),
normalizados as (
  select d.*, regexp_replace(
      translate(lower(d.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g') as titulo_norm
  from dados d
)
insert into public.pontos
  (titulo, linha, letra, aprovado, slug, link_youtube, link_spotify)
select n.titulo, n.linha, n.letra, true, n.slug, null, null
from normalizados n
where not exists (
  select 1 from public.pontos p
  where p.aprovado = true
    and regexp_replace(
      translate(lower(p.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g') = n.titulo_norm
);

-- 2) Duvidosos de linha/entidade: rascunho para conferência, não publica direto
with master as (
  select id from public.profiles where tipo_acesso = 'master' order by created_at limit 1
),
dados(titulo, linha, letra) as (
  values
  ('Sra. Pomba Gira, dá uma volta lá fora', 'Pombagira', 'Sra. Pomba Gira, dá uma volta lá fora.
Quem for bom traga pra dentro, Quem não for deixa lá fora.'),
  ('Gira o sol e gira a lua', 'Exu', 'Gira o sol e gira a lua
Gira a terra e gira o mar
Gira o sol e gira a lua
Gira a terra e gira o mar
Saravá, seu Gira Mundo abençoando esse congá
Saravá, seu Gira Mundo abençoando esse congá'),
  ('Girou, girou, girou Exu Gira Mundo', 'Exu', 'Girou, girou, girou exu Gira Mundo
Girou, girou Pombo Gira que vence demanda
Rainha da Encruza, saravá Umbanda
E, e-a saravá umbanda'),
  ('Pomba Gira jamukangê iaiá o rerê', 'Pombagira', 'Pomba Gira jamukangê iaiá o rerê
Pomba-gira jamukangê iaia o rerê'),
  ('Seu Zé fecha as porteiras, cancelas e tronqueiras', 'ZÉ PILINTRA', 'Seu Zé fecha as porteiras, cancelas e tronqueiras
Não deixei o mal entrar
Seu Zé fecha as porteiras, cancelas e tronqueiras
Não deixei o mal entrar
Olha o galo já cantou na Aruanda
Farofa na fundanga
Quero ver queimar'),
  ('Seu Zé Pelintra é quem chegou agora', 'ZÉ PILINTRA', 'Seu Zé Pelintra é quem chegou agora
Seu Zé Pelintra vem para trabalhar
Seu Zé Pelintra é mestre de Aruanda
A firmar seu ponto neste congá
Seu Zé Pelintra é quem chegou Angorá
Seu Zé Pelintra vem para trabalhar
Seu Zé Pelintra é mestre de Aruanda
A firmar seu ponto neste congá
Mas ele veio de Alagoas
Mas ele veio para me ajudar
Mas ele veio de Alagoas
Mas ele veio para me ajudar'),
  ('Zé Pelintra, Zé Pelintra, boêmio da madrugada', 'ZÉ PILINTRA', 'Zé Pelintra, Zé Pelintra, boêmio da madrugada
Vem na linha das almas e também da encruzilhada
Mas amigo Zé Pelintra que nasceu lá no sertão
Enfrentou a boemia com seresta e violão
Hoje, na lei de Umbanda acredito no senhor
Pois sou seu filho de fé, pois tem fama de doutor
Com magia e mironga dando forças ao terreiro
Sarava, seu Zé Pelintra, o amigo verdadeiro'),
  ('Ô, Zé, quando vem de lagoa', 'ZÉ PILINTRA', 'Ô, Zé, quando vem de lagoa
Toma cuidado com balanço da canoa
Ô, Zé, faça tudo que quiser com Zé
Mas não maltrate o coração desta mulher
Terno branco, seu punhal de aço puro
Seu ponto é seguro quando vem para trabalhar
Segura o negro que esse negro é Zé Pelintra
Descida do morro ele vem trabalhar')
),
normalizados as (
  select d.*, regexp_replace(
      translate(lower(d.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g') as titulo_norm
  from dados d
)
insert into public.sugestoes_pontos
  (titulo, linha, letra, link_spotify, link_youtube, sugerido_por, status, user_id)
select
  n.titulo,
  n.linha,
  n.letra,
  null,
  null,
  'Transcrito das apostilas (conferir linha)',
  'pendente',
  (select id from master)
from normalizados n
where not exists (
  select 1 from public.sugestoes_pontos s
  where s.status = 'pendente'
    and regexp_replace(
      translate(lower(s.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g') = n.titulo_norm
)
and not exists (
  select 1 from public.pontos p
  where p.aprovado = true
    and regexp_replace(
      translate(lower(p.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g') = n.titulo_norm
);
