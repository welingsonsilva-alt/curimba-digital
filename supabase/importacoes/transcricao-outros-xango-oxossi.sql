-- Transcrição das apostilas: Outros, Xangô e Oxóssi
-- 54 pontos de linha/entidade clara em public.pontos (aprovado=true) e 23 duvidosos como rascunho em public.sugestoes_pontos.
-- Gerado a partir de transcricao-outros-xango-oxossi.md. Não aplicado no banco nesta etapa.

-- Parte 1: publicáveis
with dados(titulo, linha, letra, slug) as (
  values
  ('A Grande Luz', 'Outros', 'Existe até gente grande
Com medo da escuridão
Também existem pessoas
Querendo uma explicação
Oxossi Orixá das matas
É o mesmo São Sebastião
Iemanjá é a Nossa Senhora da Conceição (2x)
A Igreja tem os seus santos,
A Umbanda seus Orixás
As duas se sincretizam,
As duas pregam a paz
O mesmo Deus numa Igreja,
É Zambi Obatalá
Apenas mudando o nome
Jesus Cristo é Oxalá
Na bondade de Sant''Ana,
Um bom umbandista crê,
Na figura venerada de
Mãe Nanã Buruquê

Mudando até no espaço,
O laço que não se vê,
Temos São Bartolomeu
Orixá Oxum Maré (2x)
Se alguém que está me escutando,
Ainda sente temor
Permita que lhe esclareça,
Que a Umbanda é paz e amor,
Amor que rejuvenesçe
Essa força superior
É a grande luz que nos guia
É o nosso Criador (2x)', 'a-grande-luz'),
  ('Amaci', 'Outros', 'A todos que olham
A todos que estão aqui
Muita atenção
Hoje é (noite ou dia) de Amaci (2x)

Filhos de fé respeitai o pano branco
Babalaô preparou seu banho santo
Filhos de fé respeitai pemba e Congá
Dentro da lei vem saudar teu Orixá
Saravá Ogum

Tenho a cabeça lavada
Fiz meu batismo na Umbanda
Hei de louvar os meus guias (2x)', 'amaci'),
  ('Amalá', 'Outros', 'Como é que pode meu irmão (2x)
Cinco pães e dois peixes
Alimentar a multidão
É a fé, a fé, a fé
É a fé em Pai Oxalá

Aceite no dia de hoje
A nossa oferenda
O nosso Amalá (2x)', 'amala'),
  ('Aniversário', 'Outros', 'Um abraço dado
De bom coração
É sempre um abraço
Uma bênção, uma atenção
Oh Deus lhe guarde
Oh Deus lhe ajude
Que Deus lhe de Felicidade e saúde

Parabéns a você
Com Deus ao seu lado
Num novo porvir
Que a vida lhe seja
Um eterno sorrir', 'aniversario'),
  ('Batismo 1', 'Outros', 'Vou pedir a São João
O batismo no Jordão
Água pra benzer
Benzer e bem dizer
Sal, sabor da vida
Vida, viva com amor
Óleo para unção
União com o fogo do saber
Vamos todos meus irmãos
Estender as nossas mãos
Para abençoar este filho dos Orixás
Segue o teu caminho
Nada lhe faltará
Zambi está contigo
E sua vida iluminará', 'batismo-1'),
  ('Batismo 2', 'Outros', 'Iemanjá cadê Ogum
Foi com Oxóssi ao Rio de Jordão
Foram saudar São João Batista
E batizar Cosme e Damião', 'batismo-2'),
  ('Casamento', 'Outros', '21 velas para iluminar
O amor imenso que vai se casar
21 velas para conduzir
Flores e incenso pro caminho abrir', 'casamento'),
  ('Cruzamento', 'Outros', 'Cruza, cruza vamos cruzar
Estes filhos neste Congá (2x)
Com licença de Oxalá
Com as forças da mãe Iemanjá
Cruza, cruza já cruzei
Estes filhos dentro da lei', 'cruzamento'),
  ('Descarrego dos Orixás', 'Outros', 'Ogum bateu na terra
No raio de Xangô
Toda poeira que sobrou
Oxum pra Aruanda levou
Levou, levou
Licença de Oxóssi ela ganhou
Na onda de Iemanjá
Iansã no barravento pra Oxalá
Tudo levou, levou, levou', 'descarrego-dos-orixas'),
  ('Guerreiro da Paz', 'Outros', 'A fé na Umbanda
Acende a vela que ilumina
Abre a janela, abre a cortina
Pra luz entrar
E unificar a corrente e essa gente
Que oferece sua prece
Vibrando, encontrando sua guia
Numa pura sinergia

Neste terreiro tem guerreiro da paz
Com esta gente a corrente é capaz
De ajudar, de curar e resolver
Só por se dar e sem nada a receber
É a nossa voz, num grande eco
Chamando luz
No Terreiro Pai Maneco
Aqui tem luz no Terreiro Pai Maneco', 'guerreiro-da-paz'),
  ('Obi', 'Outros', 'Quando a gente ergue o olhar
Para ver nossa luz no alguidar
Nosso Pai de Cabeça
Do barro a lembrar
Que a gente tem luz pra brilhar

Quando a gente ergue o olhar
Para ver nossa luz no alguidar
Nosso Pai de Cabeça
Do barro a lembrar
Que a gente tem luz pra brilhar

Se firma no Pai
No seu Pai de Cabeça
E nunca esqueça
Ele vai ajudar
Ele está com você
Ele está no alguidar
Ele é índio guerreiro, é luz
É o primeiro a lhe iluminar (3x)', 'obi'),
  ('Obi / Sete Cavaleiros', 'Outros', 'De quem sou eu, meu Pai (2x)
Me diga lá, me diga lá Obatalá
De quem sou eu, meu Pai (2x)
Eu sou da Terra, sou do vento
Sou do mar (2x)

Sete cavaleiros, todos sete encantados
Filhos da inocência
Pai de todos os pecados
Sete feiticeiros, sete cores da manhã
São guerreiros e amantes
Companheiros de Tupã

De quem sou eu...

Sete cavaleiros, todos sete concebidos
Pela chama dos amantes
Pelo medo dos vencidos
Sete bandoleiros eram sete resta um
Vem chegando triunfante
Num cavalo de Ogum', 'obi-sete-cavaleiros'),
  ('Saudação a Pai (Mãe) de Santo', 'Outros', 'Seja bem-vindo Pai (Mãe) de Santo
Mensageiro (a) de Oxalá
Tua coroa ilumina
Revelando o caminho da fé
Tua guia conta força e magia
Firmada com a cor do Orixá (2x)

O Terreiro do Pai Maneco
Está lhe saravando
Receba amigo (a) Pai (Mãe) de Santo
Esta homenagem dos filhos de Akuan', 'saudacao-a-pai-mae-de-santo'),
  ('Saudação ao Pai Pequeno', 'Outros', 'Vamos saravá, nosso povo de Umbanda, saravá
Saravá, Pai Maneco, saravá
Salve Seu Akuan, saravá
Vamos saravá nosso povo de Umbanda, saravá
Saravá, Pai Pequeno, saravá
Salve Babalaô, saravá Ogum

Umbanda tem fundamento
Tem mirongá e hierarquia
Pai Pequeno firma pemba
Babalaô firma guia

Vamos saravá, nosso povo de Umbanda, saravá
Saravá, Pai Maneco, saravá
Salve Seu Akuan, saravá
Vamos saravá nosso povo de Umbanda, saravá
Saravá, Pai Pequeno, saravá
Salve Babalaô, saravá Ogum

Seu terreiro está em festa
Vamos todos festejar
Chama lá o Pai Pequeno
Para cuidar deste Congá
E quem cuida dos meus filhos
Merece meu patuá (3x)', 'saudacao-ao-pai-pequeno'),
  ('Por detrás daquela serra', 'Xangô', 'Por detrás daquela serra
Tem uma linda cachoeira (2x)
É de meu Pai Xangô
Que arrebentou Sete Pedreiras (2x)', 'por-detras-daquela-serra'),
  ('Xangô é corisco', 'Xangô', 'Xangô é corisco
Nasceu na trovoada (2x)
Trabalha na pedreira
Acorda de madrugada (2x)
Longe, tão longe
Aonde o sol raiou (2x)
Saravá Umbanda
Saravá Xangô (2x)', 'xango-e-corisco'),
  ('Machadinha do cabo de ouro', 'Xangô', 'Machadinha do cabo de ouro.
É de ouro, de ouro.
Machadinha do cabo de ouro.
É machadinha de Xangô. (2x)', 'machadinha-do-cabo-de-ouro'),
  ('Deixei meu filho em cima da pedreira', 'Xangô', 'Deixei meu filho
Em cima da pedreira
E de repente ele escorregou
Me ajoelhei e olhei pra baixo
Estava nos braços de meu Pai Xangô (2x)', 'deixei-meu-filho-em-cima-da-pedreira'),
  ('Lá em cima daquela pedreira', 'Xangô', 'Lá em cima daquela pedreira
Tem um livro que é de Xangô
Kaô, kaô, Kaô
Kabecile é de Xangô (2x)
Kaô, kaô, Kaô, Kabecile é de Xangô', 'la-em-cima-daquela-pedreira'),
  ('Pedra rolou, pai Xangô', 'Xangô', 'Pedra rolou, Pai Xangô,
Lá na pedreira
Segura pedra, meu Pai,
Na cachoeira (2x)

Tenho meu corpo fechado
Xangô é meu protetor
Firma a cabeça meu filho
Pai de cabeça chegou (2x)', 'pedra-rolou-pai-xango'),
  ('Xangô, Xangô', 'Xangô', 'Xangô, Xangô
Luar lá na pedreira de Xangô (2x)

Eu vi no clarão do luar, Eu vi
Eu vi lá na pedreira pedra rolar (2x)

Eu vi na Lua cheia,
No alto lá da pedreira Xangô
Falando conselhos pra nos ajudar (2x)

Não deixe o mal entrar na sua vida
Não deixe essa semente germinar (2x)
Não plante essa semente
Modifique o seu presente
Só assim colherá os bons frutos
Que a vida trará', 'xango-xango'),
  ('Meu pai Xangô chegou do reino', 'Xangô', 'Meu pai Xangô chegou do reino
Meu pai Xangô é Orixá
Olha seus filhos lhe pedem meu pai
Não deixe os filhos tombar', 'meu-pai-xango-chegou-do-reino'),
  ('Kaô, kaô, kaô ô ô', 'Xangô', 'Kaô, kaô, kaô ô ô
Xangô meu pai de fé, meu pai de fé
Mora na pedreira, tem no seu trono
O leão e seu axé
Xangô quando chega na Umbanda
Traz maleime que é teu perdão
Cuida do nosso destino
Dando sua proteção
Meu pai ele é São Jerônimo
Tem um livro e a pena na mão
Ele é o santo da justiça
Ele é o rei do trovão', 'kao-kao-kao-o-o'),
  ('Xangô, meu pai na Umbanda', 'Xangô', 'Xangô, meu Pai na Umbanda.
Vem de Aruanda ele é meu Orixá.
No alto de uma pedreira.
Ele faz justiça
Pra seus filhos ajudar (2x)

Xangô, na sua aldeia,
Não há maldade,
Só o amor pode reinar,
Tu me ensinaste a fazer a caridade.
E pela terra a umbanda exaltar.
Meu Pai com sua machada
Ele não ataca,
É só para me guardar.
E no seu livro,
Ele escreve o meu destino.
Meu Pai Xangô,
Ilumina meu caminho.
Ele é Xangô, Kaô, Kaô.
Vencedor de demandas,
Ele é meu protetor.', 'xango-meu-pai-na-umbanda'),
  ('O Gino olha sua banda', 'Xangô', 'O Gino olha sua banda
O Gino olha o seu conga
A onde o rochinol cantava
É la onde xangô morava
Ele é gino da cobra coral
Ele é gino da cobra coral
Ele é ginoo da cobra coral
Kâo (2x)', 'o-gino-olha-sua-banda'),
  ('Eu ouvi um bater de uma pedra', 'Xangô', 'Eu ouvi um bater de uma pedra
Eu ouvi no alto daquela serra
Onde vive um bravo homem
Bravo homem justiceiro e o seu nome é xango

Eeeeh meu pai
Nós pedimos por justiça
Eeeeh meu pai
Que assim seja
Nossa prece seja ouvida (2x)

Kaô kabecilê, Xangô bradou
Com a força de mil raios
Ele reina em oyó (2x)', 'eu-ouvi-um-bater-de-uma-pedra'),
  ('Estava dormindo sobre a pedra', 'Xangô', 'Estava dormindo sobre a pedra
Quando a umbanda me chamou (2x)
Acorda que já é hora e vem
Ouvir o lindo brado de xangô (2x)', 'estava-dormindo-sobre-a-pedra'),
  ('Pólvora', 'Xangô', 'Lá no alto da pedreira
A faísca vem rolando
Agüenta a mão cabra de força
Que a faísca vem queimando', 'polvora'),
  ('Caboclo Pedra Preta', 'Xangô', 'Tava em cima da pedreira
Quando o céu trovejou
É o Caboclo Pedra Preta
Esse filho é de Xangô
E de cima da pedreira
Ele vem nesse Congá
Tem licença de Xangô
Ele vem pra rabalhar', 'caboclo-pedra-preta'),
  ('Mais uma vez', 'Xangô', 'Mais uma vez
Meu pai Xangô me ajudou
Nesse terreiro eu vou cantar
Em seu louvor (2x)

Xangô é meu guia
É meu protetor
Na tristeza e na alegria
Nunca me abandonou
É o senhor dos raios
É o Deus do trovão
E a sua machadinha
Xangô traz ela nas mãos', 'mais-uma-vez'),
  ('Subida Xangô', 'Xangô', 'Meu pai Xangô já berimbou
Na aldeia (2x)
Kaô cunhanha, oh cunhanha
Oh Cunhanha (2x)', 'subida-xango'),
  ('Xangô agodô', 'Xangô', 'Xangô agodô
Xangô abomi
Xangô airá (4x)

Obá, obá é meu rei
É pai Xangô
É justiceiro nagô
Cabecilê (2x)

Xangô é rei na cachoeira
Xangô é chefe na pedreira (2x)
Aê aê meus irmãos
Meus irmãos nessa eira (2x)', 'xango-agodo'),
  ('Xangô, Xangô, meu pai Xangô', 'Xangô', 'Xangô, Xangô
Meu pai, Xangô
Kaô, cabecile Obá, Xangô
Saravá Xangô (2x)
Xangô mora na pedreira
Quem mandou relampejar
Kaô, cabecile Obá,
Xangô Saravá Xangô (2x)', 'xango-xango-meu-pai-xango'),
  ('Pisa cabloco', 'Oxóssi', 'Pisa cabloco
Pisa lá que eu piso cá
Pisa cabloco
Quero ver você pisa
A Pisada de Caboclo
Faz areia levanter (2x)', 'pisa-cabloco'),
  ('Arreia os capangueiros', 'Oxóssi', 'Arreia os capangueiros
Os capagueiros da Jurema
Arreia os capangueiros
Os capagueiros Juremá
Toda tribo tava aqui,
Onde é que tá? (2x)
Cadê o fogo onde é que tá (2x)
Tupi tu és Tupinambá!
Onde é que tá o meu tambor?
Onde é que tá (2x)
Tupã tu és Tupinambá (2x)', 'arreia-os-capangueiros'),
  ('Oxóssi gira', 'Oxóssi', 'Oxóssi gira
Ele gira na macaia (2x)
Gira gira no meu terreiro
Gira gira na minha banda (2x)', 'oxossi-gira'),
  ('Sou filho do guerreiro de uma flecha só', 'Oxóssi', 'Sou filho do guerreiro de uma flecha só
Sou filho de Oxóssi caçador
E todo bom guerreiro não anda só
Tem sempre um irmão merecedor
O Rei das Matas, o meu protetor
O Rei das Matas, o meu protetor
Saravá meu Pai Oxóssi
Sua bênção meu senhor, Oke Arô (4x)
Oke Arô, Oke Arô, Oke Arô, Oke Arô

Sou filho do guerreiro de uma flecha só
Sou filho de Oxóssi caçador
Ele é mensageiro do Pai maior
E cumpre sua missão com muito amor
O Rei das Matas, o meu protetor (2x)
Saravá meu Pai Oxóssi,
Sua bênção meu senhor Oke Arô (4x)
Oke Arô, Oke Arô, Oke Arô, Oke Arô', 'sou-filho-do-guerreiro-de-uma-flecha-so'),
  ('Ele atirou', 'Oxóssi', 'Ele atirou
Ele atirou, ninguém viu
O Seu Oxóssi é quem sabe
Aonde a flecha caiu.', 'ele-atirou'),
  ('Quem é o cavaleiro', 'Oxóssi', 'Quem é o cavaleiro
Que vem lá de Aruanda
É Oxóssi em seu cavalo
Com seu chapéu de banda
Quem é este cacique
Glorioso e guerreiro
Montado em seu cavalo
Vem descer neste terreiro

Vem de Aruanda, ê
Vem de Aruanda, á (2x)
Ele é filho do verde
Ele é filho da mata
Saravá Nossa Senhora
A sua flecha mata
Vem de Aruanda, ê
Vem de Aruanda, á (2x)', 'quem-e-o-cavaleiro'),
  ('Oh lua nova que clareia o céu', 'Oxóssi', 'Oh lua nova que clareia o céu
Oh lua nova que clareia o mar
Oh lua nova que clareia as estrelas
Oh lua nova,
Meus caboclos é hora (2x)

Eu nasci da folha
Na folha me criei (2x)
Se a folha virou
Eu também virei (4x)', 'oh-lua-nova-que-clareia-o-ceu'),
  ('Caminhei, caminhei', 'Oxóssi', 'Caminhei, caminhei
Lá na mata, eu encontrei (2x)
Eu vi Oxóssi, eu vi um rei (2x)
Okê, okê, okê
Oxóssi na mata é um rei (2x)
Ele é caçador, é caçador,
É caçador (2x)
Vem do Juremá,
Espalhar amor (2x)', 'caminhei-caminhei'),
  ('Tem caboclo na mata', 'Oxóssi', 'Tem caboclo na mata
Chama, chama que ele vem
Ele é o rei da Aruanda
Chama, chama que ele vem', 'tem-caboclo-na-mata'),
  ('Eu corri terra, eu corri mar', 'Oxóssi', 'Eu corri terra, eu corri mar
Até que eu cheguei na minha raiz
Ora viva Oxóssi na mata
Que a folha da mangueira
Ainda não caiu (2x)', 'eu-corri-terra-eu-corri-mar'),
  ('Ei Caçador na beira do caminho', 'Oxóssi', 'Ei Caçador na beira do caminho
Oi não me mate a Coral na estrada
Se ela abandonou
Sua choupana, oi Caçador
Foi no romper da madrugada', 'ei-cacador-na-beira-do-caminho'),
  ('Caboclo não tem caminho', 'Oxóssi', 'Caboclo não tem caminho para caminhar (2x)
Caminha por cima da folha
Por baixo da folha, por todo lugar (2x)
Okê, caboclo

Caboclo não tem caminho para caminhar (2x)
Caminha por cima da pedra
Por baixo da pedra, por todo lugar (2x)
Okê, caboclo

Caboclo não tem caminho para caminhar (2x)
Caminha por cima da água
Por baixo da água, por todo lugar (2x)
Okê, caboclo

Caboclo não tem caminho para caminhar (2x)
Seu caminho está aberto
Caboclo pode passar (2x)', 'caboclo-nao-tem-caminho'),
  ('Se meu pai é Oxóssi', 'Oxóssi', 'Se meu pai é Oxóssi
Eu quero ver balancear (2x)
Arreia arreia
Capangueiro da jurema
Ô Juremá (2x)', 'se-meu-pai-e-oxossi'),
  ('Lá na mata piou, piou', 'Oxóssi', 'Lá na mata, piou, piou
O rei da mata chegou
Oxóssi é rei da mata
É vencedor de demanda
É orixá consagrado
Coroado na nossa Umbanda

Oxóssi e o rei da aldeia
Oxóssi e a luz que me ilumina
Oxóssi e o rei da aldeia
Oxóssi e a luz que me ilumina

Mas ele é caboclo ê
Mas ele caçador no romper do dia
E das matas [trecho incerto]', 'la-na-mata-piou-piou'),
  ('Oxóssi na mata é rei', 'Oxóssi', 'Oxóssi na mata é Rei
Oxossi na mata é
Quem anda dentro da mata
Sem deixar mata de pé (2x)
Caboclo não desacata
Caboclo sabe quem é
Ele anda dentro da mata
Sem deixar mata de pé

Oxóssi na mata é Rei
Oxossi na mata é
Quem anda dentro da mata
Sem deixar mata de pé (2x)
Ele tem flecha e bodoque
Ele tem lança e cocar
A mata é o seu reino
E na mata reinará', 'oxossi-na-mata-e-rei'),
  ('Saravá Oxóssi', 'Oxóssi', 'Saravá Oxóssi
Saravá o Congá (2x)
Saravá Seu rei da Umbanda
É o dono do seu Jacutá
Se ele é rei
Se ele é rei da Umbanda
Ele é rei', 'sarava-oxossi'),
  ('Oxóssi é o rei da mata', 'Oxóssi', 'Oxóssi é o rei da mata
Seu reino é o Juremá
Oxossi firma o ponto
Por ordem de Oxalá
E quando o sol desponta
Passarinhos a cantar
Saúdam meu Pai Oxóssi
E o reino de Jurema', 'oxossi-e-o-rei-da-mata'),
  ('Oxossi dono das matas', 'Oxóssi', 'Oxossi dono das matas
Ele é guerreiro Caboclo
Flecheiro
Ele vem trabalhar (2x)
Mas ele é guerreiro
Ele é flecheiro
Quando pisa na Umbanda
Caboclo é quem manda ele vem trabalhar (2x)', 'oxossi-dono-das-matas'),
  ('Portão da aldeia abriu', 'Oxóssi', 'Portão da Aldeia abriu
Para os Caboclos passar
É hora, é hora, é Hora, Caboclo
É hora de trabalhar', 'portao-da-aldeia-abriu'),
  ('Caboclo Pena Branca', 'Oxóssi', 'Não tem distância,
Não importa o caminho,
Não há fronteiras,
Que possa me impedir.
Seja onde for,
Eu vou louvar esse caboclo,
Que me criou,
E me ensinou a lhe seguir.

Lá na aldeia
Onde os tambores tocam,
Reúne moço, velhinho e criança,
Clareia, lua clareia, Clareia a aldeia
Do Seu Pena Branca.
Clareia, lua clareia,
Quem nesse caboclo
Não perde a confiança.

Okê, caboclo
Seus filhos querem lhe agradecer
Okê, caboclo
Senhor da mata virgem
Venha sempre me valer (2x)', 'caboclo-pena-branca'),
  ('Riscar ponto', 'Oxóssi', 'Ô tumbaê cabolo, tumba lá e cá
Ô tumbaê guerreiro, tumba lá e cá
Ô tumbaê meu pai, tumba lá e cá
Não me deixe só', 'riscar-ponto')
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

-- Parte 2: duvidosos (conferir linha) como rascunho
with master as (
  select id from public.profiles where tipo_acesso = 'master' order by created_at limit 1
),
dados(titulo, linha, letra) as (
  values
  ('Chamado de Aruanda', 'Outros', 'Pai Oxalá que rege minha alma!
Permita que Iemanjá me acolha
Em sua compaixão!

Que Ogum abra meus caminhos
Na alegria de Oxóssi!

Deixe que Oxum reflita
Minha beleza em suas águas

Que Xangô seja o juiz do meu livre arbítrio
E que a brisa de Iansã acalente minhas dores!

Que as linhas neutras levem o que não é meu
Abrindo espaço para que os caboclos me acompanhem na jornada!

Dos pretos velhos peço a sabedoria
Para que eu mantenha os pés no chão
E aos erês, suplico a leveza que com asas me possibilita voar!

Aos Exus, meus guardiões, me curvo e recebo sua capa!

Agradeço, confio e entrego ao povo de Aruanda
E ao brilho do seu axé
Essa prece cheia de amor,
Alimento da minha fé!

Saravá!'),
  ('Essa casa tem quatro cantos', 'Outros', 'Essa casa tem quatro cantos
Cada canto tem seu santo
Onde mora o cálice bento
E o Divino Espírito Santo

Zum, zum, zum
Olha lá Jesus quem é
Eu juro por Deus e as almas
Que os inimigos caem
E eu fico em pé'),
  ('Descarrego de Exu', 'Exu', 'Leva Exú, leva pra encruzilhada
Tudo o que não for bom,
Leva embora desta casa.
Leva Exú, limpa o corpo do seu filho.
Carrega toda maldade
E traz o bem pros meus caminhos'),
  ('Descarrego de Oxum', 'Oxum', 'Descarrega, descarrega
Leva o que tem que levar
Descarrega mãe oxum
Leva para ondas do mar (2x)

Eu sou seu filho minha mãe
Vim lhe saudar
Nas suas águas minha mãe
Vem me abençoar

Descarrega, descarrega
Leva o que tem que levar
Descarrega mãe oxum
Leva para ondas do mar (2x)

Leva a tristeza oxum
Leva a amargura
Nas suas águas minha mãe
Vem me curar

Descarrega, descarrega
Leva o que tem que levar
Descarrega mãe oxum
Leva para ondas do mar (2x)'),
  ('Descarrego Iansã', 'Iansã', 'Salve nossa mãe Iansã
Guerreira de oxalá
Vem limpar o seu terreiro
E a todos descarregar'),
  ('Descarrego Ogum', 'Ogum', 'Descarrega, descarrega,
Esse filho tem precisão
Madalena vem em socorro
Limpa toda obsessão (2x)

Ogum já está de ronda,
Exú de prontidão
Leva pro mar profundo
Toda do dor e aflição (2x)'),
  ('Ela sorriu quando seu homem encontrou', 'Pombagira', 'Ela sorriu quando seu homem encontrou
Ela sorriu, mas logo pôs-se a chorar
Paixão ligeira que machuca a alma
É como fogueira impiedosa
Paixão ligeira que machuca a alma
É como fogueira impiedosa

Chora, chora ciganinha
Chora, chora
Chora calada quando o amor vai embora
Chora, chora ciganinha
Chora, chora
Chora calada quando o amor vai em bora'),
  ('Andei por sete estradas, por sete encruzilhadas', 'Pombagira', 'Andei por sete estradas, por sete encruzilhadas
Pelo amor dessa mulher
Andei por sete estradas, por sete encruzilhadas
Pelo amor dessa mulher

Eu prometi o sol, eu prometi a lua
Mas ela preferiu se casar com Tranca Rua
Eu prometi o sol, eu prometi a lua
Mas ela preferiu se casar com Tranca Rua'),
  ('Deu uma ventania, ô ganga', 'Pombagira', 'Deu uma ventania, ô ganga
No alto da serra
Deu uma ventania, ô ganga
No alto da serra
Ela era Pomba Gira Cigana
Que vinha descendo a serra
Ela era Pomba Gira Cigana
Que vinha descendo a serra

Pomba Gira ela vem bonitinha
Ela vem vestidinha e com guizo no pé
É, é, com guizo no pé
É, é, com guizo no pé

Ela gira no ar, gira na praça, gira na rua eiei
Ela canta, ela dança, ela vive sorrindo em noite de lua eiei
Ela é sincera, ela é de verdade
Cuidado, amigo, ela não gosta de falsidade.'),
  ('Bem que te avisei', 'Pombagira', 'Bem que te avisei
Que não fizesse isso comigo, rapaz
Você jogou no valete e ela jogou na dama
Amigo, você se engana
Ela ainda é Pombo Gira Cigana
Amigo, você se engana
Ela ainda é Pombo Gira Cigana'),
  ('Dama da Noite, precisamos de você', 'Pombagira', 'Dama da Noite, precisamos de você
Dama da Noite, precisamos de você
Vamos jogar o jogo da amarelinha
Se eu perder, você me ganha
Se eu ganhar, você e minha
Vamos jogar o jogo da amarelinha
Se eu perder, você me ganha
Se eu ganhar, você e minha'),
  ('Abre a roda', 'Pombagira', 'Abre a roda
Oh, abre a roda
Deixa Pomba Gira trabalhar
Oh, abre a roda
Deixa Pomba Gira trabalhar
Ela tem peito de aço
Ela tem peito de aço
E um coração de sabiá'),
  ('De vermelho e negro, ao cair da noite, o mistério traz', 'Pombagira', 'De vermelho e negro, ao cair da noite, o mistério traz
De colar de cor, vestido dourado, promessa faz
Se é preciso ir, você pode ir, peça o que quiser
Mas cuidado amigo, ela e bonita, ela é mulher
Mas cuidado amigo, ela e bonita, ela é mulher

E no canto da rua, zombando, zombando, zombando está.
Ela e moça bonita, girando, girando, girando lá
E no canto da rua, zombando, zombando, zombando está.
Ela e moça bonita, girando, girando, girando lá

Oi girando laroye, Oi girando laroye
Oi girando laroye, Oi girando laroye'),
  ('Juraram me matar', 'Pombagira', 'Juraram me matar
Na porta de um cabaré
Ando de noite, ando de dia
Só não mata quem não quiser
Ando de noite, ando de dia
Só não mata quem não quiser'),
  ('A carruagem quebrou na estrada', 'Pombagira', 'A carruagem quebrou na estrada
Pomba Gira deu risada e foi chegando a pé
A carruagem quebrou na estrada
Pomba Gira deu risada, e foi chegando a pé
E, e, e, e Pombo Gira deu risada e foi chegando a pé
E, e, e, e Pombo Gira deu risada e foi chegando a pé'),
  ('Maria Padilha, mulher de sete marido', 'Pombagira', 'Maria Padilha, mulher de sete marido
Maria Padilha, mulher de sete marido
Sete embaixo da saia, sete no mato escondido
Sete embaixo da saia, sete no mato escondido'),
  ('Maria Padilha, foi você quem falou', 'Pombagira', 'Maria Padilha, foi você quem falou
Que gostava de mim
Maria Padilha foi você quem falou
Que gostava de mim
Maria Padilha quando você for embora
Deixei uma rosa para mim
Maria Padilha quando você for embora
Deixei uma rosa para mim'),
  ('Tentaram me matar com um copo de veneno', 'Pombagira', 'Tentaram me matar com um copo de veneno
Tentaram me matar com um copo de veneno
Se quiser mata, me mata
Mas beber, eu bebo mesmo
Se quiser mata me mata
Mas beber, eu bebo mesmo'),
  ('Caboclo Cobra Coral', 'Xangô', 'Okê caboclo,
Chama seu cobra coral. (2x)
Abre os trabalhos,
Na mata virgem,
Chama seu cobra coral.'),
  ('Caboclo Sete Cachoeiras', 'Xangô', 'Entrei na mata quando
Vi quatro caboclos, (2x)
Um é Rompe Mato, Sete
Estrelas, e Arranca Tocos (2x)
Sete cachoeiras, sete cachoeiras,
Sei que a sua flecha brilha.
Mas eu sei que ela é certeira. (2x)'),
  ('Sete Lagoas', 'Xangô', 'Seu sete lagoas vem,
Seu sete lagoas vai (2x)
Ele é o rei, ele vem girar (2x)
Ele trabalha com o sol,
Ele trabalha com a lua (2x)
Ele trabalha nas águas,
Ele faz o mundo girar (2x)'),
  ('Oôoôoôh', 'Oxóssi', 'Ôô ôô ôôô
Ôô ôô ôôô
Oxóssi gritou
Ogum ouviu
Um guerreiro mandou
O filho da lei (2x)

Ogum e Oxóssi, Oxóssi e Ogum
De um lado a espada
O bodoque na mão
Caboclo de Oxóssi a flecha atirou
Oxalá atendeu
E a flecha guiou'),
  ('Vivo num ninho de cobra', 'Outros', 'Vivo num ninho de cobra
Sou cobra
Que cobra não morde
Uma cobra conhece outra cobra
Não precisa dizer quem é cobra')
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
