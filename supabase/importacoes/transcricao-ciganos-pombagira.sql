-- Ciganos e Pombagira das apostilas (77 pontos transcritos: 75 para publicar, 2 rascunhos por duvida de linha/entidade)
-- Gerado por script a partir de transcricao-ciganos-pombagira.md (estrutura intermediaria conferida contra o .md)
-- NAO aplicado no banco. Sem links (link_youtube/link_spotify null).
-- Publicacao direta somente onde linha/entidade e clara; duvidosos vao para public.sugestoes_pontos como pendentes.
-- Protecao contra duplicidade por titulo normalizado contra pontos aprovados (e, nos rascunhos, contra sugestoes pendentes).
-- Atencao: ha titulos repetidos de pontos distintos com letras diferentes (Cigana Rosa x2, Maria Mulambo x2), com slugs diferentes;
-- numa segunda execucao deste arquivo, a protecao por titulo bloquearia tambem esses pares. Executar uma vez so.

-- 1) Publicar em public.pontos (aprovado = true)
with dados(titulo, linha, letra, slug) as (
  values
  ('Ganhei uma barraca velha', 'Ciganos', 'Ganhei uma barraca velha
Foi a cigana quem me deu
O que é meu é da cigana
O que é da cigana não é meu

E cigana puerê
Oh puerê, oh puerá > 2x', 'ganhei-uma-barraca-velha'),
  ('Todos os ciganos são assim', 'Ciganos', 'Todos os ciganos são assim
Giram o mundo sem parar
Gostam de ficar sob o luar
De frente ao fogo a bailar
De frente ao fogo a cantar', 'todos-os-ciganos-sao-assim'),
  ('Ela é uma cigana faceira ela é', 'Ciganos', 'Ela é uma cigana faceira ela é
Ela é das sete linhas
E também de muita fé
Ela vem de muito longe
Os seus filhos ajudar
Ela vem de muito longe
Saravá este Congá', 'ela-e-uma-cigana-faceira-ela-e'),
  ('Eu bem que avisei', 'Ciganos', 'Eu bem que avisei
Pra você não jogar
Essa cartada comigo
Você apostou no valete
E eu apostei na dama

Amigo você não me engana
Essa linda cigana
Vem trabalhar na Umbanda > 2x', 'eu-bem-que-avisei'),
  ('Cadê meu baralho de ouro', 'Ciganos', 'Cadê meu baralho de ouro
Para minha cigana jogar > 2x

O baralho lero-lero-lê
O baralho lero-lero-la
O baralho lero-lero-lê
Olha, deixa a cigana jogar', 'cade-meu-baralho-de-ouro'),
  ('Oh cirandeiro oh cirandeiro ó', 'Ciganos', 'Oh cirandeiro oh cirandeiro ó
A pedra do seu anel
brilha mais do que o sol > 2x

Com seu pandeiro,
a rosa vermelha no cabelo
Que bonito ver a cigana no terreiro > 2x', 'oh-cirandeiro-oh-cirandeiro-o'),
  ('Ao acender uma fogueira', 'Ciganos', 'Ao acender uma fogueira
Traz sorte cantar
Destacou-se uma cigana
E alegremente se pôs a dançar
Nesta festa colorida
Esta canção foi escolhida
Novos passos a ensaiar
Até a dança começar
Nossa gente está dançando
Outros pares se formando
A fogueira a faiscar
Vamos todos acelerar
A magia é contagiante
Sua presença é constante
Nesta noite de luar
Dançaremos até o raiar
A madrugada está chegando
A fogueira se apagando
A festa já vai terminar
Agora só resta sonhar', 'ao-acender-uma-fogueira'),
  ('Ouvi de longe suas castanholas', 'Ciganos', 'Ouvi de longe suas castanholas
O som de suas violas
Seu povo a cantar
Todos dançando em volta da fogueira
E a lua feiticeira
Brilhando sem parar

Povo cigano vem trazer sua magia
E a nossa gira eles vêm abençoar
Povo cigano vem trazendo alegria
E a fé que contagia
todos filhos de Oxalá.', 'ouvi-de-longe-suas-castanholas'),
  ('De longe eu vim', 'Ciganos', 'De longe eu vim
Eu cruzei sete pedreiras
Eu passei por cachoeiras
Onde mora aieieu
Lá nas campinas
Onde a lua é prateada
Eu sou cigano da alvorada
Eu sou cigano eu sou mais eu
Com minha viola eu sou mais eu
Eu sou cigano, eu sou mais eu', 'de-longe-eu-vim'),
  ('Cigano bate o pé', 'Ciganos', 'Cigano bate o pé > 2x
Cigano entra na roda
Pra salvar filhos de fé > 2x

Quem vem de lá
Quem vem de cá
São os ciganos
Que vem bailar > 2x', 'cigano-bate-o-pe'),
  ('Se precisar de mim', 'Ciganos', 'Se precisar de mim
É só mandar chamar
Os Ciganos vão embora
Mas breve vão voltar', 'se-precisar-de-mim'),
  ('Ô ciganinha, ciganinha', 'Ciganos', 'Ô ciganinha, ciganinha
Da sandália de pau
Quando chega no terreiro
Faz o bem e leva o mal', 'o-ciganinha-ciganinha'),
  ('Amigos joguem flores e perfumes', 'Ciganos', 'Amigos joguem flores e perfumes
Joguem flores e perfumes
Que a cigana está em festa > 2x

Oh, oh, oh, oh, que cigana linda
Oh, oh, oh, oh, que cigana bela', 'amigos-joguem-flores-e-perfumes'),
  ('Cigana, ela vem dançando', 'Ciganos', 'Cigana, ela vem dançando
Ela vem mostrando
Sua dança no terreiro
Com sua saia rodada
Sua bata prateada
Pra acabar com feiticeiro', 'cigana-ela-vem-dancando'),
  ('Segura a saia cigana', 'Ciganos', 'Segura a saia cigana
Não deixe a saia arrastar
A saia custa dinheiro
Dinheiro custa a ganhar', 'segura-a-saia-cigana'),
  ('Vem balança a saia', 'Ciganos', 'Vem balança a saia,
quero ver saia rodar > 2x
Roda gira bate palmas
Tem ciganas a dançar > 2x

Os teus olhos me enfeitiçam
É sublime tua beleza
Bate, bate castanhola
Minha linda espanhola

Vem balança a saia,
quero ver saia rodar > 2x
Roda gira bate palmas
Tem ciganas a dançar > 2x

Tudo aqui é alegria
Faz vibrar meu coraçao
Canta, canta com firmeza
Traz teu povo em uniao', 'vem-balanca-a-saia'),
  ('Se eu colhesse todas as rosas', 'Ciganos', 'Se eu colhesse todas as rosas
Que nascem nos mais lindo jardim
Não teria a magia do perfume
Que você transmite em mim
Ó cigana!

Ó cigana! Com sua saia rodada
Enfeitada de várias cores
Trazendo os seus mistérios
Que uma rainha possui
Com todos seus esplendores', 'se-eu-colhesse-todas-as-rosas'),
  ('Cigana linda do olhar feiticeiro', 'Ciganos', 'Cigana linda do olhar feiticeiro
Cigana das rosas vermelhas
O seu perfume
tem um feitiço
De matar os feiticeiros > 2x

Na sua cor, ela transmite o amor
Com seu perfume a alegria de viver
Ó cigana linda, ó linda cigana
Ciganinha do amor > 2x', 'cigana-linda-do-olhar-feiticeiro'),
  ('Dança da Cigana', 'Ciganos', 'Entre os varais que balançam na aldeia,
Entre as tendas e a fogueira
A cigana a dançar
Essa cigana, que balança na aldeia
É cigana feiticeira
O seu ponto eu vou cantar
Ela me pede um ponto de cura
Um ponto de cura pros seus filhos ajudar
Entre os varais que balançam na aldeia
Entre as tendas e a fogueira
O seu ponto eu vou cantar
Ô ô ô cigana… Ô ô ô cigana > 2x', 'danca-da-cigana'),
  ('Caminhando pela rua eu te vi', 'Ciganos', 'Caminhando pela rua eu te vi > 2x
Cigana eu me enamorei >
Cigana eu me enamorei por ti > 2x', 'caminhando-pela-rua-eu-te-vi'),
  ('Cigana Carmem', 'Ciganos', 'A estrela da cigana Carmem
Que lá do oriente brilha
Sem parar
Esta estrela ela traz em seu peito
E toda a Umbanda ela vem clarear
Clareia estrela formosa
Da cigana Carmem Que é astro seu
E como uma estrela do oriente >
Ilumina os caminhos >
Que a cigana acolheu > 2x', 'cigana-carmem'),
  ('Cigana Chermira', 'Ciganos', 'Cigana, que vem do oriente
Cigana que vem trabalhar > 2x
Chermira tem força dourada >
De amor enfeitada
Ela vem trabalhar > 2x', 'cigana-chermira'),
  ('Cigana da Estrada', 'Ciganos', 'Quem neste mundo
Nunca ouviu dizer
E nesse mundo nunca ouviu falar
De uma cigana
Que mora naquela estrada
Ela tem sua morada
Sob o clarão do luar

Cigana da Estrada
Força poderosa
Me dê proteção e axé
Ciganinha Formosa', 'cigana-da-estrada'),
  ('Cigana Esmeralda', 'Ciganos', 'Cigana Esmeralda vem toda vibrante >
Os seus olhos brilham mais que o diamante > 2x
Com fitas e leque de flores
Dançando na ponta dos pés
Com pedras de todas as cores
Trazendo a todos seu axé', 'cigana-esmeralda'),
  ('Cigana Esmeralda 2', 'Ciganos', 'Moça dos cabelos negros,
dos olhos verdes, que trás o amor
Numa noite linda e bela,
eu falei com ela moça do tarô
Lembro do olhar feitiço,
do perfume doce, do vinho bordô

Ela abria o seu leque,
ventania no meu coração > 2x

Ela é cigana esmeralda,
e nela eu tenho fé > 4x', 'cigana-esmeralda-2'),
  ('Cigana Esmeralda 3', 'Ciganos', 'O Lenço que cobre minha cabeça
foi a cigana Esmeralda me deu > 2x
Ela me deu para me lembrar
que eu sou filha do amor > 2x

O Lenço que cobre minha cabeça
foi a cigana Esmeralda me deu > 2x
Ela me deu para me lembrar que
está comigo por onde eu passar > 2x', 'cigana-esmeralda-3'),
  ('Cigana Mama Rosa', 'Ciganos', 'Vem chegando a Rosa no terreiro
A Rosa do canteiro
Não tem a sua luz
Vem trazendo a cor do seu povo
O amarelo e o roxo
É o vermelho e azul
E azul é o céu do cigano >
Mama Rosa chegando >
Me dá sua mão > 2x', 'cigana-mama-rosa'),
  ('Cigana Rosa', 'Ciganos', 'Quando ouvi,
Pela primeira vez
Aquela gargalhada,
Achei uma coisa tão linda,
Senti uma força cigana
Olhando no meio da roda
Tava lá uma cigana formosa
Ela era cigana Formosa', 'cigana-rosa'),
  ('Cigana Rosa', 'Ciganos', 'Numa noite de lua
Uma linda cigana
Passeava na rua
E sorria ao luar
Ela era formosa
Era dona da rosa
Uma linda cigana
Vem o mal desmanchar', 'cigana-rosa-2'),
  ('Cigana Rosa Vermelha', 'Ciganos', 'Eu sou uma rosa
Que nasceu entre os espinhos
Eu sou a rosa vermelha
Que perfuma seu caminho > 2x

Trago o baralho
Para jogar
E os cristais
Para curar
Oxalá me touxe
Prá trabalhar
Com o povo cigano
Junto ao luar
Acendo a fogueira
Prá iluminar
Todos os caminhos
Deste gongá
Salve a força do oriente!
Salve os 7 caminhos!
Salve o povo cigano!
Quem tem fé neste povo
nunca anda sozinho', 'cigana-rosa-vermelha'),
  ('Cigana Sulamita', 'Ciganos', 'Uma cigana leu a minha mão
Meu deus, eu não sei quem é > 2x

É Sulamita é, é Sulamita é
É Sulamita, uma cigana de fé > 4x', 'cigana-sulamita'),
  ('Cigano não tem só uma morada', 'Ciganos', 'Cigano não tem só uma morada > 2x
Ele arma sua tenda >
Em qualquer beira de estrada > 2x', 'cigano-nao-tem-so-uma-morada'),
  ('Cigano Pablo', 'Ciganos', 'Longo foi o meu caminho
Andei por esse mundo andei
Sou um andarilho
Sou cigano hoje eu sei
Sei que ao caminhar
Cumpro minha missão
Dou o meu axé
A quem estender a mão
Todos me chamam >
Pablo Cigano > 2x', 'cigano-pablo'),
  ('Cigano Ramirez', 'Ciganos', 'A estrada se ilumina
Pois Ramirez vai chegar
Vem trazendo a magia
Para a todos encantar!

Abre a roda!
Bate palmas!
É Ramirez a dançar Gira bate!
Castanholas!
Nessa noite de luar > 2x

Ele vem e nos ensina
Sempre juntos caminhar
Com amor e alegria E a vida festejar!', 'cigano-ramirez'),
  ('Cigano Ramon', 'Ciganos', 'Estrada de luz
Amores ciganos
Mistério e magia
Nas marcas do tempo
Cigano Ramon
Ele vem cantando
Com o brilho da lua
Ele vem trabalhar
Com a força do fogo
Com a força do vento
Ele é ouro e prata
Ele vem ajudar', 'cigano-ramon'),
  ('Cigano Tiago', 'Ciganos', 'A cor do céu é azul,
A estrela que brilha no sul > 2x

Não é feiticeiro,
E nem um mago.
Belo e formoso,
O seu nome é Thiago. > 2x', 'cigano-tiago'),
  ('Cigano Woisler', 'Ciganos', 'Pelos caminhos ele irradia >
Toda a magia do seu cristal > 2x
Galopando, galopando >
Galopando na linha do vento > 2x
Cigano Woisler, chefe de aldeia
Os corações ele incendeia
Cigano Woisler, sua energia
Transcende a vida, nos traz a paz
Galopando, galopando >
Galopando na linha do vento > 2x', 'cigano-woisler'),
  ('Linda rosa no jardim amanheceu', 'Ciganos', 'Linda rosa no jardim amanheceu
Minha mãe tá me chamando e lá vou eu
Eu sou cigano, eu sou cigano na aldeia
Eu sou cigano e cigano não bambeia', 'linda-rosa-no-jardim-amanheceu'),
  ('Louvação a Santa Sara', 'Ciganos', 'Salve Sara Protetora dos Ciganos,
Estamos aqui pra lhe pedir
Vem abrir nossos caminhos
Nos mostre uma luz pra prosseguir
Tanta luz iluminando
As cores do arco-íris
É Santa Sara que está chegando
Pra abençoar o Povo Cigano
Nossa luta é constante
Pra defender a liberdade
Ó minha Santa, nos ajude
A merecer esta felicidade
Santa Sara iluminai nossos caminhos
A nossa fé nos ajude a construir
Leve esta prece, com nossos destinos
Para um mundo melhor que há de vir > 2x', 'louvacao-a-santa-sara'),
  ('Oh que lindo cantareiro', 'Ciganos', 'Oh que lindo cantareiro
Oh que lindo sarirá
Até os passarinhos choram >
Quando os ciganos acenam >
Dizem adeus e vão embora > 2x', 'oh-que-lindo-cantareiro'),
  ('Quando Zambi andou no mundo', 'Ciganos', 'Quando Zambi andou no mundo
Seu cigano segura o seu reinado
Olha o espinho da roseira >
Cigano não deixa seu filho cair > 2x', 'quando-zambi-andou-no-mundo'),
  ('Arreda homem que aí vem mulher', 'Pombagira', 'Arreda homem que aí vem mulher > 2x
Ela é a Pomba Gira
A mulher de muita fé > 2x', 'arreda-homem-que-ai-vem-mulher'),
  ('De vermelho e negro', 'Pombagira', 'De vermelho e negro
Vestindo a noite, o mistério traz
De colar de ouro, brinco dourado
A promessa faz
Se é preciso ir, você pode ir
Peça o que quiser
Mas cuidado amigo, ela é bonita >
Ela é mulher > 2x
E no canto da rua girando
Girando, girando está
Ela é moça bonita
Oi girando, oi girando, oi girando lá
Oi girando está o lê lê >
Oi girando está o lá lá > 3x', 'de-vermelho-e-negro'),
  ('Tentaram me matar', 'Pombagira', 'Tentaram me matar
Na porta do Cabaré > 2x

Ando de noite, Ando de dia
Só não mata quem não quer > 2x', 'tentaram-me-matar'),
  ('Na minha casa não tem porta', 'Pombagira', 'Na minha casa não tem porta
nem janela
O que é de bom o vento trás
o que é de ruim
O vento leva > 2x

Ôôôô ôô ôô A dona da casa chegou
Ôôôô ôô ôô A dona da casa chegou', 'na-minha-casa-nao-tem-porta'),
  ('Abre a roda deixa', 'Pombagira', 'Abre a roda deixa
a pomba gira trabalhar
oh abre a roda deixa
a pomba gira trabalhar

Mas ela tem, ela tem peito de aço
ela tem peito de aço
e um coração de um sabiá > 2x', 'abre-a-roda-deixa'),
  ('Dança da Lua', 'Pombagira', 'Pomba Gira que dança é essa >
Que faz a vida da gente dançar > 2x
É a dança da lua, é a dança da rua >
É a dança da moça, que traz alegria > 2x', 'danca-da-lua'),
  ('Dona Gargalhada', 'Pombagira', 'Ri qua qua qua
Olha que linda risada que ela vai dar
Ri qua qua qua
Olha que linda risada
Que ela vai dar
Olha que linda risada
Que ela vai dar
Olha que linda risada
Ri qua qua qua', 'dona-gargalhada'),
  ('Dona Maria Catacumba', 'Pombagira', 'Dona Maria Catacumba
Que vem quebrado macumba
Vem direto da calunga
para todo mal levar
Ela é caveira vira gira noite inteira
Vem limpar toda sujeira
Que tem aqui no congá', 'dona-maria-catacumba'),
  ('Dona Maria do Balaio', 'Pombagira', 'No portão do cemitério >
Eu vi uma mulher a gargalhar > 2x
Mas ela é Maria do Balaio
Mas ela é Maria do Balaio', 'dona-maria-do-balaio'),
  ('Dona Maria Navalha', 'Pombagira', 'Joga capoeira com a navalha no pé
Segura o ponto que chegou uma mulher
Traz a força da magia
Na navalha afiada
Corre gira a noite inteira
Até o romper da madrugada
Se tem fundango e tem marafo
Ela vem pra trabalhar
Ajudando os seus filhos
Para todo mal levar', 'dona-maria-navalha'),
  ('E a Pomba Gira vem girar', 'Pombagira', 'E a Pomba Gira vem girar >
E a Pomba Gira vem trabalhar > 2x
Ela é demandeira
Quando pisa na tronqueira
Ela é justiceira
Na encruza ela é guerreira', 'e-a-pomba-gira-vem-girar'),
  ('Ela gira no ar, ela gira na praça', 'Pombagira', 'Ela gira no ar, ela gira na praça
Ela gira na rua êêêê
Ela canta, ela dança
Ela vive sorrindo em noite de lua
Ela é sincera, ela é de verdade >
Mas cuidado amigo >
Que ela não gosta de falsidade > 2x', 'ela-gira-no-ar-ela-gira-na-praca'),
  ('Ela é balaio feiticeira da calunga', 'Pombagira', 'Ela é balaio feiticeira da calunga
Quando bate em sua porta
estremece a sepultura
Não tenha medo
se você não deve nada,
é na porteira da calunga
que fica sua morada
No seu balaio ela traz feitiçaria,
não há demanda e nem magia que
derrube essa mulher
Foi julgada e queimada
na fogueira como bruxa feiticeira
Hoje mora na calunga
e defende sua porteira', 'ela-e-balaio-feiticeira-da-calunga'),
  ('Maria do Balaio', 'Pombagira', 'Mexeram na catacumba errada
A balaio estava dentro
Esperando a sua chegada
Então cuidado
com a macumba que vai mandar
A balaio estava dentro
É pra guardar o seu lugar.', 'maria-do-balaio'),
  ('Maria Farrapo', 'Pombagira', 'Madrugada linda que
ilumina a Estrada De Maria Farrapo
Noite de solidão coração vazio
Amargurado de ilusão > 2x
Ando pelo mundo afora
Querendo só ser amada
Desilusão doce senhora
Desabrochou rainha da madruga
Em cada copo gargalhadas
Adeus maria amargurada
Agora mais amada
De alma e roupas surradas
Quem foi que disse
Que meu trapo não é de lei
Trapo é trapo eu sou farrapo
Sou mulher de um grande rei
Cacos de almas destroços de coração
Remendando vida a vida
Minha sina minha missão', 'maria-farrapo'),
  ('Maria Mulambo', 'Pombagira', 'Lá no morro tem,
lá no morro há > 2x
Uma linda lixeira
Para a Mulambo morar > 2x

Véve, Mulambo véve
Ensina os seus filhos a viver.
Gira, Mulambo gira.
Oi, gira até o dia amanhecer. > 2x

Quem é essa moça
Que vem estalando.
Osso por osso.
É Maria Mulambo.
Que mora no fundo do poço', 'maria-mulambo'),
  ('Maria Mulambo', 'Pombagira', 'Lá vem ela, oh
Caminhando pela rua
Lá vem a Maria Mulambo
Com Tiriri, Marabô e Tranca Rua
Oh, que noite tão bonita
Como brilha o luar
Abram alas, minha gente
Que a Mulambo vai chegar
Canta um ponto bem bonito
Que a Mulambo vai dançar
O trabalho desta moça
Faz a Umbanda admirar
Lá vem ela!', 'maria-mulambo-2'),
  ('Maria Padilha', 'Pombagira', 'Quem viu o sol se esconder
Quem viu a lua brilhar
Quem viu o espinho da rosa
Também vai ver a
Maria Padilha chegar > 2x

Seus olhos são verde
Sua cor é mulata
Seus cabelos são negros
E a sandalha é de prata
Numa mão tem perfume
na outra uma flor
Na umabanda queria
Maria padilha tráz pás e amor

Quem viu a lua brilhar
Quem viu o espinho da rosa
Também vai ver a
Maria Padilha chegar > 2x', 'maria-padilha'),
  ('Maria Padilha das Almas', 'Pombagira', 'Abre essa cova
que eu quero ver tremer
Abre essa cova que
eu quero ver balancear
Maria padilha das almas
O cemitério é seu lugar
É na calunga que a padilha mora
É na calunga que a padilha
vai Girar [2x]', 'maria-padilha-das-almas'),
  ('Moço me deu uma flor', 'Pombagira', 'Moço me deu uma flor
que plantei no seu balaio
Firma seu ponto Balaio
Segura senão eu caio', 'moco-me-deu-uma-flor'),
  ('O Pomba Gira, eu vou cantar em seu louvor', 'Pombagira', 'O Pomba Gira >
Eu vou cantar em seu louvor > 2x
Na barra da sua saia >
Corre água e nasce flor > 2x', 'o-pomba-gira-eu-vou-cantar-em-seu-louvor'),
  ('Olha a pomba gire ee', 'Pombagira', 'Olha a pomba gire ee >
Olha a Pomba Gira >
Olha a pomba girê, olha a pomba gire >
Olha a Pomba Gira > 2x
Pomba Gira tem sete maridos
Olha a pomba girê, olha a Pomba Gira
Pomba Gira da saia rodada
Que bebe que fuma na encruza fechada
Olha a Pomba gire >
Olha a Pomba gire ee... > 2x
Pomba Gira Maria Mulambo
Maria Padilha, Rainha das Almas
Pomba Gira das Sete Encruza
Rainha do Lodo, cigana falada', 'olha-a-pomba-gire-ee'),
  ('Pomba Gira do Seu Tiriri', 'Pombagira', 'Tiriri faca de ponta >
Olha a capoeira que eu quero te pegar > 2x
Olha a moça que gosta de samba
Olha o moço que quer batucar
Aruê, aruê, aruê >
Aruê, aruê, aruá > 2x', 'pomba-gira-do-seu-tiriri'),
  ('Pomba Gira Maria Farrapo', 'Pombagira', 'Sou Maria Farrapo >
Falange de Mulambo tem poder > 2x
Sou soldado de Mulambo >
E na encruza vou vencer > 2x
Ela vem girando >
Girando, girando, girando, girando > 2x
Dando gargalhada >
Maria Farrapo, Maria Mulambo > 2x
Deu meia noite >
A lua se escondeu > 2x
Lá na encruzilhada >
Maria Farrapo apareceu >
Ela vem girando >
Girando, girando, girando, girando > 2x
Dando gargalhada >
Maria Farrapo, Maria Mulambo > 2x', 'pomba-gira-maria-farrapo'),
  ('Pomba Gira Maria Padilha da Encruzilhada', 'Pombagira', 'Exu Maria Padilha trabalha >
Na encruzilhada > 2x
Toma conta, presta conta
Ao romper da madrugada
Pomba Gira, minha comadre >
Me proteja noite e dia >
Trabalhando na encruzilhada >
Com sua feitiçaria > 2x', 'pomba-gira-maria-padilha-da-encruzilhada'),
  ('Pomba Gira Menina', 'Pombagira', 'Mas que menina linda
Mas que menina bela
É a Pomba Gira Menina
Debruçada na janela', 'pomba-gira-menina'),
  ('Pomba Gira Rosa Caveira', 'Pombagira', 'Sacode o pó que chegou
Rosa Caveira
Pomba Gira da calunga
Vem levantando poeira > 2x

Suas mandingas
são cercadas de mistérios
Saravá a Pomba Gira
que vem lá do cemitério
Se diz que faz é melhor não duvidar
Porque a Rosa Caveira
promete para não faltar

Sacode o pó que chegou
Rosa Caveira
Pomba Gira da calunga
Vem levantando poeira > 2x

Levo uma rosa quando vou ao seu axé
Falo com Rosa Caveira
Porque nela eu tenho fé
Tudo o que peço nunca me deixou
faltar
Ela é muito famosa
E na ê na é mojubá

Sacode o pó que chegou
Rosa Caveira
Pomba Gira da calunga
Vem levantando poeira > 2x', 'pomba-gira-rosa-caveira'),
  ('Pombogira da Figueira', 'Pombagira', 'Foi em uma estrada velha
Na subida de uma serra
Numa noite de luar
De luar de luar
Pombo-gira da figueira
Moça bela e faceira
Dava o seu gargalhar
Por quê?
ela é mojubá > 4x', 'pombogira-da-figueira'),
  ('Ponta Gira do Beco', 'Pombagira', 'Tô na rua caminhando
Sem saber o que fazer
Chego numa encruzilhada
Das que tem forma de T
Viro à esquerda
Sigo em frente
Tô num beco sem saída
Ouça uma gargalhada
Lá está a Pomba Gira
Ouço outra gargalhada
Aqui está a Pomba Gira', 'ponta-gira-do-beco'),
  ('Que rosa tão bonita', 'Pombagira', 'Que rosa tão bonita
Que rosa tão encarnada
Pomba Gira da calunga
E também da encruzilhada
Eu quero ver Pomba Gira, eu quero ver >
Eu quero ver a senhora lá na encruza > 2x', 'que-rosa-tao-bonita'),
  ('Sete Saias', 'Pombagira', 'Pomba gira Sete Saias,
Mulher de Sete maridos. > 2x

Carrega Sete navalhas,
Na barra do seu vestido. > 2x

Xô, xô, xô, xô
Sete Saias chegou Xô, xô, xô, xô', 'sete-saias'),
  ('Subida de Pomba Gira', 'Pombagira', 'Vai Pomba Gira passear
Vai vai
Numa estrada tão bonita
Numa noite de luar', 'subida-de-pomba-gira'),
  ('Umbanda sua rainha chegou', 'Pombagira', 'Umbanda sua rainha chegou
Umbanda, mais uma estrela brilhou > 2x
Oi salve, salve a Pomba Gira
Que vem lá da encruza
Para alegrar a nossa gira
Oi salve o seu ponteiro de aço
Salve a sua tesoura
Que corta todo embaraço', 'umbanda-sua-rainha-chegou'),
  ('Véia do Cemitério', 'Pombagira', 'Véia calungou na calunga
Véia curimbou no terreiro > 2x

Salve as mandingas
da velha que sara
Salve as mirongas
da velha que cura > 2x

Velha calungou na Calunga
Velha curimbou no terreiro > 2x

Salve as mandingas', 'veia-do-cemiterio')
),
normalizados as (
  select d.*,
    regexp_replace(
      translate(lower(d.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g') as titulo_norm
  from dados d
)
insert into public.pontos
  (titulo, linha, letra, aprovado, slug, link_youtube, link_spotify)
select
  n.titulo,
  n.linha,
  n.letra,
  true,
  n.slug,
  null,
  null
from normalizados n
where not exists (
  select 1
  from public.pontos p
  where p.aprovado = true
    and regexp_replace(
      translate(lower(p.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g') = n.titulo_norm
);

-- 2) Rascunhos por duvida de linha/entidade (public.sugestoes_pontos, status pendente)
with master as (
  select id from public.profiles where tipo_acesso = 'master' order by created_at limit 1
),
dados(titulo, linha, letra) as (
  values
  ('Exu fez uma casa', 'Pombagira', 'Exu fez uma casa
Com sete portas e sete janelas > 2x
Exu não precisa de casa
É Pomba Gira que vai morar nela'),
  ('Pomba Gira Cigana', 'Pombagira', 'No caminho do terreiro
Eu encontrei uma mulher
Vinha linda e perfumada
Eu quis saber quem ela é
Pomba Gira cigana >
Pomba Gira, ela é >
Ela vem caminhando >
Ela chega girando >
Na ponta do pé > 2x')
),
normalizados as (
  select d.*,
    regexp_replace(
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
  select 1
  from public.sugestoes_pontos s
  where s.status = 'pendente'
    and regexp_replace(
      translate(lower(s.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g') = n.titulo_norm
)
and not exists (
  select 1
  from public.pontos p
  where p.aprovado = true
    and regexp_replace(
      translate(lower(p.titulo),
        'áàâãäéèêëíìîïóòôõöúùûüçñ',
        'aaaaaeeeeiiiiooooouuuucn'),
      '[^a-z0-9]+', ' ', 'g') = n.titulo_norm
);

-- Conferencia apos executar (opcional):
-- select linha, count(*) from public.pontos where aprovado = true and linha in ('Ciganos','Pombagira') group by linha;
-- select titulo, linha from public.sugestoes_pontos where status = 'pendente' and sugerido_por = 'Transcrito das apostilas (conferir linha)';
