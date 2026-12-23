-- Transcrição das apostilas: Pretos Velhos
-- 85 pontos de linha clara em public.pontos (aprovado=true, sem links);
-- 2 duvidosos como rascunho em public.sugestoes_pontos (status 'pendente').
-- Gerado a partir de transcricao-pretos-velhos.md. NÃO aplicado no banco.

with dados(titulo, linha, letra, slug) as (
  values
  ('Meu pito tá apagado', 'Pretos Velhos', 'Meu pito tá apagado,
Minha marafa acabou,
Vou trabalhar pra suncê
Porque sou trabalhador (2x)

Eu vou trabalhar,
Suncê vai ganhar,
Muito bongo meu fiô e
Depois vem me pagar (2x)', 'meu-pito-ta-apagado'),
  ('Eu andava perambulando', 'Pretos Velhos', 'Eu andava perambulando
Sem saber o que fazer
Eu pedi às santas almas
Eu andava perambulando
Sem saber o que fazer
Eu pedi às santas almas
Para vir me socorrer

Foram as almas quem me ajudou
Foram as almas quem me ajudou
Meu Divino Espírito Santo
Louvo a Deus, nosso Senhor
Foram as almas quem me ajudou
Foram as almas quem me ajudou
Meu Divino Espírito Santo
Louvo a Deus, nosso Senhor

Quem pede às almas, as almas dão
Filho de pemba é que não sabe aproveitar', 'eu-andava-perambulando'),
  ('Foi Oxalá', 'Pretos Velhos', 'Foi Oxalá
Quem mandou eu pedir
Quem mandou implorar
Foi Oxalá
Foi Oxalá
Quem mandou eu pedir
Quem mandou implorar
Foi Oxalá
Que as santas almas viessem me ajudar
Atender aos meus pedidos
Me ajudar a caminhar
Atender aos meus pedidos
Me ajudar a caminhar
Foi Oxalá!', 'foi-oxala'),
  ('Senzala em festa', 'Pretos Velhos', 'Senzala em festa
Umbanda em alegria (2x)

Oxalá, Pai da verdade
Chegou o nosso dia (2x)', 'senzala-em-festa'),
  ('Que fumaça', 'Pretos Velhos', 'Que fumaça
cheirosa Vovô
Sai do seu cachimbo
Não sei se é arruda Vovô
Ou manjericão
Só sei que essa fumaça Vovô
Faz bem ao meu coração', 'que-fumaca'),
  ('Preto Velho tá quebrado', 'Pretos Velhos', 'Preto Velho tá quebrado
De tanto trabalhar
Preto Velho tá cansado
De tanto curimbar (2x)

Canta ponto, risca pemba
Que é longa a caminhada
Quem tem fé, tem tudo
Quem não tem fé,
não tem nada (2x)', 'preto-velho-ta-quebrado'),
  ('A fumaça do cachimbo do vovô', 'Pretos Velhos', 'A fumaça do cachimbo do vovô
Sobe no ar
só não vê quem não quer (2x)

Preto Velho trabalha trabalha
A mironga do nego
está presa no pé (2x)', 'a-fumaca-do-cachimbo-do-vovo'),
  ('Preto velho trabalha sentado', 'Pretos Velhos', 'Preto velho trabalha sentado
Se for preciso trabalha em pé (2x)

Mandinga de preto velho
E galo de arruda e folha de guiné! (2x) [trecho incerto]', 'preto-velho-trabalha-sentado'),
  ('Vovó tem sete saias', 'Pretos Velhos', 'Vovó tem Sete Saias
Na última tem mironga
Vovó veio de Angola
Pra salvar filhos de Umbanda (2x)

Com seu patuá e a figa de Guiné
Vovó veio de Angola
Pra salvar filhos de fé.', 'vovo-tem-sete-saias'),
  ('Bate tambor na calada da noite', 'Pretos Velhos', 'Bate tambor na calada da noite
Oh nego
Bate tambor até o dia clarear
Bate tambor na calada da noite
Oh nego
Bate tambor pra louvar seu Orixá

O negro é vida, é história, é lamento,
Um povo sofrido que
Viveu na escravidão,
Vindos da África,
Onde tinham liberdade,
Pra viver num mundo novo
De tortura e opressão. (2x)

Ê ê ê, senzala, ê ê ê, senzala aê
Ê ê ê, senzala
Bate tambor o negro já se libertou.

Ê ê ê, senzala, ê ê ê, senzala aê
Ê ê ê, senzala
Bate tambor, hoje não existe tanta dor.', 'bate-tambor-na-calada-da-noite'),
  ('Numa noite linda', 'Pretos Velhos', 'Numa noite linda,
Noite de luar
Preto-Velho orou a Zambi
Pra cativeiro acabar (2x)

Trabalha Velho, trabalhou! (3x)
Trabalha Velho O cativeiro acabou.', 'numa-noite-linda'),
  ('Tudo que eu peço a vovó ela faz', 'Pretos Velhos', 'Tudo que eu peço a vovó ela faz
Também o que eu
peço a vovô ele faz (2x)

O que eu quero mais,
o que eu quero mais (2x)

Ele é rei de Aruanda,
mas vovó também manda
Quando os dois pedem juntos
ninguem me passa pra trás

O que eu quero mais,
o que eu quero mais (2x)', 'tudo-que-eu-peco-a-vovo-ela-faz'),
  ('Preto na senzala', 'Pretos Velhos', 'Preto na senzala
Bateu sua caixa deu viva iaiá.
Preto na senzala
Bateu sua caixa deu viva ioiô (2x)

Viva iaiá, Viva ioiô,
Viva nossa senhora,
O cativeiro ja axcabou (2x)', 'preto-na-senzala'),
  ('Aeeee os pretos velho chegou', 'Pretos Velhos', 'Aeeee Os pretos velho chegou
Trazendo as suas curas
Com as ervas do senhor
Aeeee Os preto velhos chegou
Trazendo sua ajuda
Trabalha com amor
Aeeee Os preto velho chegou
Trazendo sua arruda
Preto velho cachimbou
Aeeee Os preto velho chegou
Trazendo bons conselhos
Com o seu defumador
Aeeee Os preto velho chegou
Na linha da humildade
Oxalá foi quem mandou', 'aeeee-os-pretos-velho-chegou'),
  ('Olerê meu Deus do céu', 'Pretos Velhos', 'Olerê meu Deus do céu
Que alegria
O Preto Velho não carrega soberbia
Meu Deus do céu isto aqui eu preferia
A Estrela D''Alva no
Ponto do meio-dia (3x)

Eu vou plantar
Neste quintal pé de pinheiro
Para mostrar como se
Quebra macumbeiro (2x)

Olerê meu Deus do céu
Que alegria
O Preto Velho não carrega soberbia
Meu Deus do céu isto aqui eu preferia
A Estrela D''Alva no
Ponto do meio-dia (3x)

Galo penacho bota
Macho na campana
Neste terreiro galo velho
Não apanha (2x)', 'olere-meu-deus-do-ceu'),
  ('Preto velho pisa, pisa', 'Pretos Velhos', 'Preto velho pisa, pisa
Antigamente corria igual você
A muito tempo ele já sabe esperar
Coisa que hoje você tem que aprender
((REFRÃO))

A sua estrada tem muita mironga
Tem muita historia boa de aprender
Em cada igreja que passa ele ora
Pedindo a Virgem
que interceda por você
((REFRÃO))

De sol à sol como escravo se
entregava
A vida dura, você tinha que ver
E a noitinha na senzala ele rezava
Pedindo a Zambi mais um dia pra viver
((REFRÃO))

Oi salve Deus, salve as almas
benditas
Quem acredita vai saber entender
Que cada lagrima do velho quando rola
Faz aliviar os pecados de você', 'preto-velho-pisa-pisa'),
  ('Minha pele é negra', 'Pretos Velhos', 'Minha pele é negra
Como é negra a própria noite
Com as marcas dos açoites
Por onde o sangue jorrava,
Meu braço é forte
Como era forte o tronco
Onde o negro fraco e bronco
Amarrado lamentava,
Hoje eu sou livre
Mais não posso esqueçer
Que pra hoje livre eu ser
Muita gente já morreu,
Não é revolta
Nem lembrar o que passou
Tudo nessa vida passa
O tempo já apagou,
Mais é que nas noites de tristeza
Quando meu berimbau chora
Parece que mesmo agora
Eu consigo escutar
Um soluço e um lamento
Um barulho de correntes da vontade
de chorar,', 'minha-pele-e-negra'),
  ('No tempo do cativeiro', 'Pretos Velhos', 'No tempo do cativeiro
Quando o senhor me batia
Eu gritava por Nossa Senhora,
aí meu Deus
Como as pancadas doía! (2x)

Ê auê, Êêa
Qual é a mãe que não chora
Vendo o seu filho apanhar? (2x)

Preto Velho na senzala
Não tinha quem recorrer
Trabalhava e apanhava
Sem ao menos merecer (2x)

Ê auê, Êêa
Qual é a mãe que não chora
Vendo o seu filho apanhar? (2x)

Treze de maio chegou
Preto Velho até chorou
Só ficaram cicatriz
Das chicotadas que levou! (2x)

Ê auê, Êêa
Qual é a mãe que não chora
Vendo o seu filho apanhar? (2x)', 'no-tempo-do-cativeiro'),
  ('História de Preto Velho', 'Pretos Velhos', 'História de Preto Velho
Que nasceu em cativeiro
Apanhava no tronco
Trabalhava o dia inteiro (2x)

E a foice, o corte de cana
O balaio de cafe
Quem vieu no passado
Sabe bem como que é

História de Preto Velho
Que nasceu em cativeiro
Apanhava no tronco
Trabalhava o dia inteiro (2x)

O negro veio de Angola
Acorrentado o tempo inteiro
Fernando De Noronha
Desembarque ao sofremento

História de Preto Velho
Que nasceu em cativeiro
Apanhava no tronco
Trabalhava o dia inteiro (2x)

E muitos nasceram e morreram
Em busca da liberdade
Zumbi foi criador
Do quilombo dos palmares

História de Preto Velho
Que nasceu em cativeiro
Apanhava no tronco
Trabalhava o dia inteiro (2x)', 'historia-de-preto-velho'),
  ('Deixei meu cachimbo no toco', 'Pretos Velhos', 'Meu cachimbo está no toco
Mandei moleque ir buscar
Meu cachimbo está no toco
Mandei moleque ir buscar
Moleque ficou brincando
Meu cachimbo ficou lá
Moleque ficou brincando
Meu cachimbo ficou lá
Negro estava sonhando, só desejando ô... Angola
Negro estava sonhando, só desejando ô... Angola
Só sonhando... tão longe, Angola', 'deixei-meu-cachimbo-no-toco'),
  ('Vovó não quer', 'Pretos Velhos', 'Vovó não quer
Casca de coco no terreiro
Vovó não quer
Casca de coco no terreiro
Casca de coco faz lembrar
O tempo do cativeiro
Casca de coco faz lembrar
O tempo do cativeiro

No tempo do cativeiro
Ah, como o senhor me batia
Ah, minha Nossa Senhora
Como chibata doía
Ah, minha Nossa Senhora
Como chibata doía', 'vovo-nao-quer'),
  ('Minha cachimba tem mironga', 'Pretos Velhos', 'Minha cachimba tem mironga
Minha cachimba tem dendê (2x)

Quem duvida da minha cachimba
Que venha ver, que venha ver (2x)', 'minha-cachimba-tem-mironga'),
  ('Oh preta velha', 'Pretos Velhos', 'Oh preta velha
Você não me engana amarra a saia
Com palha de cana (2x)

E o cigarro que ela fuma
É de palha de Aruanda
E o marafo que ela bebe
É pra vencer demanda', 'oh-preta-velha'),
  ('Preta velha pisa, pisa devagar', 'Pretos Velhos', 'Preta velha pisa, pisa devagar
Antigamente corria igual você
A muito tempo ela já sabe esperar
Coisa que hoje você tem que aprender', 'preta-velha-pisa-pisa-devagar'),
  ('Pai João de Benguela', 'Pretos Velhos', 'Nego está molhado de suor
Está feliz porque Deus o libertou
O sinhá, sinhá, segura a chibata
Não deixa bater
Faz uma prece pra nego vencer
Nego não quer mais sofrer (2x)', 'pai-joao-de-benguela'),
  ('Ô luanda, ô Luanda', 'Pretos Velhos', 'Ô luanda, ô Luanda (2x)

Terra da macumba,
Do batuque e do canjerê (2x)

Eu vou bater tambor (2x)

Eu vou fazer o meu batuque
Pra chamar meu protetor (2x)', 'o-luanda-o-luanda'),
  ('Flor de laranja vovó pegou', 'Pretos Velhos', 'Flor de laranja vovó pegou
Trouxe pro terreiro cuscuz e marafo
Cuscuz ela entregou
Na encruzilhada ela saravou

Saravou, saravou (2x)', 'flor-de-laranja-vovo-pegou'),
  ('Ai vovó eu tenho medo', 'Pretos Velhos', 'Ai vovó eu tenho medo
Ai vovó eu tenho medo
Ai vovó eu tenho medo
Da fumaça do cachimbo
Descobrir o meu segredo (2x)', 'ai-vovo-eu-tenho-medo'),
  ('Quem já foi na senzala um dia sabe', 'Pretos Velhos', 'Quem já foi na senzala um dia sabe
me dizer como é

Moendo cana êêê
Socando o pilão (2x)

Negro era escravizado,
sobre o olho do capitão,
de dia trabalhava descalços,
com os pés no chão.

Moendo cana êêê
Socando o pilão (2x)

Negro sofria na senzala
na vista do coronel
de onde olhava da sacada
como um raio vem do céu.

Moendo cana êêê
Socando o pilão (2x)

mais que vida era aquela
hoje já nem existe mais
como era ruim ficar na mira de um capataz

Moendo cana êêê
Socando o pilão (2x)', 'quem-ja-foi-na-senzala-um-dia-sabe'),
  ('Eu louvei, louvei', 'Pretos Velhos', 'Eu louvei, louvei
Eu louvei, Senhor
Eu louvei a Terra
E o seu Criador (2x)

Minhas Almas, Santas Almas
Olha a minha oração (2x)

Olha minha oração, Minhas Almas
Olha minha oração (2x)

Eu louvei, louvei
Eu louvei, Senhor
Eu louvei a Terra
E o seu Criador (2x)', 'eu-louvei-louvei'),
  ('A bengala de Pai Joaquim', 'Pretos Velhos', 'A Bengala de Pai Joaquim,
bate devagar, mas pode doer.
O Rosário de Pai Joaquim,
tem mironga pra benze (2x)

Tem dendê, o meu zí fio,
o tem dendê… (2x)', 'a-bengala-de-pai-joaquim'),
  ('A fumaça do cachimbo da vovó', 'Pretos Velhos', 'A fumaça do cachimbo da vovó
Sobe bem alto, só não vê quem não quer
O cachimbo da vovó tem mirongá
Na barra da saia, na sola do pé (2x)', 'a-fumaca-do-cachimbo-da-vovo'),
  ('Acenda o candeeiro, vovó', 'Pretos Velhos', 'Acenda o candeeiro, vovó
Acenda o candeeiro
Acenda o candeeiro, vovó
Acenda o candeeiro
Estão chegando os convidados
Todos são filhos de fé
Seu terreiro está cruzado
Com as folhas de guiné
Bate na cumbuca, repinica no congá
Chama os pretos velhos
E vamos saravá
Bate na cumbuca, repinica no congá
Chama os pretos velhos
E vamos saravá', 'acenda-o-candeeiro-vovo'),
  ('Adeus, adeus', 'Pretos Velhos', 'Adeus, adeus
Eles vão embora
Eles vão com Deus e Nossa Senhora
Adeus, adeus
Senhora da Guia
Eles vão com Deus e a Virgem Maria
Adeus, adeus
Senhora da Guia
Eles vão com Deus e a Virgem Maria', 'adeus-adeus'),
  ('Adorei as almas', 'Pretos Velhos', 'Adorei as almas
E as almas me atenderam
Adorei as almas
E as almas me atenderam
Eram as santas almas
Lá do cruzeiro
Eram as santas almas
Lá do cruzeiro', 'adorei-as-almas'),
  ('Arriou na linha de Congo', 'Pretos Velhos', 'Arriou na linha de Congo
E Congo, e Congo aruê
Arriou na linha de Congo
Agora que eu quero ver
Olé le se ele Congo
Deixa do Congo arriar', 'arriou-na-linha-de-congo'),
  ('Bate tambor lá na Angola', 'Pretos Velhos', 'Bate tambor lá na Angola
Bate tambor (3x)
Pai Maneco, bate tambor
Pai José, bate tambor
Pai Joaquim, bate tambor
Bate tambor lá na Angola
Bate tambor (3x)', 'bate-tambor-la-na-angola'),
  ('Chegou, chegou', 'Pretos Velhos', 'Chegou, chegou
Povo de Angola chegou
Com toda sua falange
Povo de Angola chegou
Chegou, chegou
Povo de Angola chegou
Com toda sua falange
Povo de Angola chegou
Com Pai José na chefia,
Povo de Angola chegou
Pai Joaquim é nosso guia
Povo de Angola chegou', 'chegou-chegou'),
  ('Chora meu cativeiro', 'Pretos Velhos', 'Chora meu cativeiro
Meu cativeiro, meu cativerá (4x)

No tempo do cativeiro
Quando feitor me batia
Eu rezava pra nossa senhora
Ai meu deus
Como a chibata doía (x2)

Chora meu cativeiro
Meu cativeiro, meu cativerá (4x)

No tempo da escravidão
Preto Velho muito trabalhou
Mas não tinha o que pensar
Levava problemas para o senhor (2x)

E quando chegava a tardinha
Preto Velho batia tambor (2x)

Depois ia para a senzala
Saravar Ogum, saravar pai Xangô (2x)

Chora meu cativeiro
Meu cativeiro, meu cativerá (2x)', 'chora-meu-cativeiro'),
  ('Com dendê, Preto Velho trabalha com dendê', 'Pretos Velhos', 'Com dendê com dendê
Preto Velho trabalha com dendê (2x)
Agora que eu quero ver, Preto Velho trabalha
com dendê (2x)', 'com-dende-preto-velho-trabalha-com-dende'),
  ('Conga, reconga', 'Pretos Velhos', 'Conga, reconga
Cadê pretos velhos
Vamos saravá que o terreiro é de conga', 'conga-reconga'),
  ('Congo, Rei Congo', 'Pretos Velhos', 'Congo, Rei Congo
Congo chegou
Congo é maravilha
No terreiro saravou (2x)', 'congo-rei-congo'),
  ('Dona Maria Redonda', 'Pretos Velhos', 'Oi Quem vem lá
Quem combate demanda
Ela é filha de Congo
É Maria Redonda
Ela quebra feitiço
Com o seu patuá
É Maria Redonda que vem no terreiro para
trabalhar', 'dona-maria-redonda'),
  ('E vai Preta Velha, subindo pro céu', 'Pretos Velhos', 'E vai Preta Velha, subindo pro céu
E Nossa Senhora, cobrindo com véu', 'e-vai-preta-velha-subindo-pro-ceu'),
  ('Eu cheguei no terreiro, risquei o meu ponto', 'Pretos Velhos', 'Eu cheguei no terreiro
Risquei o meu ponto quem é o primeiro
Eu cheguei no terreiro
Risquei minha pemba, quem é o primeiro
O primeiro é aquele que está lá no canto
Com cara de pranto
Quer falar com o homem (2x)
Venha cá mizi fio
Jogaram um feitiço em suncê
Agora vai lá na encruza
Acende uma vela, põe fita amarela
Farofa e dendê
Que eu vai te proteger (2x)
Eu vai te proteger
Mas peça valei-me meu filho de fé
Confia em mim eu sou imbaé (2x)', 'eu-cheguei-no-terreiro-risquei-o-meu-ponto'),
  ('Iorimá, Iorimá', 'Pretos Velhos', 'Iorimá, Iorimá
Todos os pretos
Nós vamos saravar (2x)
Eles sofreram, mas ensinaram
Boa vontade, persistência e fé
Enquanto eles apanhavam
Eles oravam pedindo a proteção
Para os senhores que os castigavam
Sem piedade e sem compaixão', 'iorima-iorima'),
  ('Mestre Cipriano', 'Pretos Velhos', 'Mestre Cipriano vai chegar agora
Num navio negreiro
Com escravos de Angola (2x)
Veio com bantus, congos e guinés
Trazer a Umbanda, a capoeira
A quem tem fé (2x)', 'mestre-cipriano'),
  ('Nega Felismina', 'Pretos Velhos', 'Tem uma nega que se chama Felismina
E no terreiro ela vem arriar
Tem uma nega que se chama Felismina
O no terreiro ela vem trabalhar
Vem trabalhar para alegria de todos
Pra alegria de todos, ela vem trabalhar (2x)', 'nega-felismina'),
  ('O Preto Velho no tempo do cativeiro', 'Pretos Velhos', 'O Preto Velho no tempo do cativeiro
Trabalhava o dia inteiro
Na senzala a matuscar [trecho incerto]
Uma maneira de domingo ir no terreiro
Com arruda e guiné saravar seu Orixá
Hoje o Preto quando desce no terreiro
Vem saravando seus filhos com licença de
Oxalá
Vem ensinando humildade e caridade
E a todos que tem fé um jeito de se salvar
Ajuda eu Preto Velho, ajuda eu a rezar
Ajuda eu atabaque, ajuda eu a girar (2x)', 'o-preto-velho-no-tempo-do-cativeiro'),
  ('Oh, meu São Benedito, sua casa cheira', 'Pretos Velhos', 'Oh, meu São Benedito, sua casa cheira
Oh, meu São Benedito, sua casa cheira
Cheira cravo e rosa e flor de laranjeiras
Cheira cravo e rosa e flor de laranjeiras
Abre a porta para seu filho entrar
Abre a porta para seu filho entrar
Abre a porta do céu, deixa as almas trabalhar', 'oh-meu-sao-benedito-sua-casa-cheira'),
  ('Pai Benedito', 'Pretos Velhos', 'Quem é aquele velhinho
Que vem no caminho
Andando devagar
Com seu cachimbo na boca
Pitando a fumaça
e jogando pro ar (2x)

Ele é do cativeiro é Pai Benedito
Ele é mirongueiro (2x)', 'pai-benedito'),
  ('Pai Bento', 'Pretos Velhos', 'Pai Bento chegou (2x)
Pai Bento chegou nesse terreiro
Preto Velho mandingueiro
Salve a pemba e o cruzeiro
Pai Bento chegou (2x)
Pai Bento chegou lá de Angola
Salve o povo de Aruanda', 'pai-bento'),
  ('Pai Cipriano', 'Pretos Velhos', 'Bate tambor na Umbanda
Pra ver meu velho chegar
Ele é Pai Cipriano, ele é pai
Cipriano Mensageiro de Oxalá', 'pai-cipriano'),
  ('Pai Congo', 'Pretos Velhos', 'Pisa na linha de Congo
Meu Filho, filho meu
Pisa na linha de Congo devagar
Filho Meu (2x)
Pisa na linha de Congo destemido
Filho meu
Pai Congo trabalha na Umbanda
Para lhe ajudar
Olha o Congo a girar', 'pai-congo'),
  ('Pai Guiné', 'Pretos Velhos', 'E o vento que balança a folha, Guiné
E o vento que balança a folha
E o vento que balança a folha, Guiné
E o vento que balança a folha
E, e, é pai Guiné
E o vento que balança a folha
E, e, e pai Guiné
E o vento que balança a folha', 'pai-guine'),
  ('Pai Joaquim', 'Pretos Velhos', 'E na aroeira de São Benedito
Santo Antônio,
mandou me chamar (2x)

Pai Joaquim ê ê
Pai Joaquim ê á
Pai Joaquim veio de Angola
Pai Joaquim vem de Angola Angolá', 'pai-joaquim'),
  ('Pai Joaquim das Almas', 'Pretos Velhos', 'Firma ponto minha gente!
Preto velho vai chegar
Ele vem de Aruanda
Ele vem pra trabalhar (2x)

Saravá Pai Joaquim!
Saravá, Saravá, Saravá!
Ele chegou no terreiro
Ele vem nos ajudar (2x)', 'pai-joaquim-das-almas'),
  ('Pai Joaquim de Aruanda', 'Pretos Velhos', 'Preto Velho mandingueiro
Vem chegando devagar
Pai Joaquim vem de Aruanda
E traz a luz de Oxalá
Pai Joaquim tem bengala
Tem rosário e patuá
Pra quebrar toda demanda
E o mal levar (2x)', 'pai-joaquim-de-aruanda'),
  ('Pai José', 'Pretos Velhos', 'Um grito de liberdade
e a corrente se quebrou
Um grito de liberdade,
um grito me acordou

Dentro de um canavial
o negro se libertou
E lá não tinha pra ele
nem chibata e nem feitor
E lá não tinha pra ele
nem senzala e nem senhor (2x)

José de Aruanda é um grande lutador
Hoje baixa no terreiro
traz a paz e o amor
Sua sabedoria, seus ensinamentos
Vão de canto a canto
aliviando o sofrimento (2x)

Vem da força da reza,
vem da força das ervas (2x)

Vem tirando todo o mal,
a mandinga ele quebra (2x)

Foi Xangô quem lhe trouxe,
Zâmbi lhe coroou
Agradeço dia-a-dia,
viva Deus Nosso Senhor', 'pai-jose'),
  ('Pai José de Aruanda', 'Pretos Velhos', 'Pai José (3x)
Vem descendo de Aruanda
Vem trazendo seu axé
Pai José (3x)
Ele chega na Umbanda arrastando os dois
pés
Arrasta o pé (3x)
Vem chegando de mansinho
Pra saudar filho de Fé
Pai José (3x)
Vem trazendo de Aruanda Arruda e Guiné
Pai José (3x)
Já está no terreiro semeando a sua Fé', 'pai-jose-de-aruanda'),
  ('Pai Maneco', 'Pretos Velhos', 'Ele é Preto Velho
Preto sim senhor
Ele é Pai Maneco, meu filho
Nego rezador
Ele tem chicote
Não pra revidar
Ele aponta uma estrela, meu filho
No reino de Iemanjá', 'pai-maneco'),
  ('Pai Maneco Feiticeiro', 'Pretos Velhos', 'Maneco chama feitiço
Quem faz feitiço é feiticeiro (2x)
Da Aruanda vem ordem do velho
Quem manda é o velho faceiro (2x)
Feiticeiro pega o patuá
Mandinga e suas ervas (2x)
E no terreiro vem dançar (2x)
Bate o pé, levanta poeira
E queima coisa ruim (2x)
Salve o feitiço do velho feiticeiro (4x)', 'pai-maneco-feiticeiro'),
  ('Pai Tomás', 'Pretos Velhos', 'Ó Pai Tomás, ó Pai Tomás
Ó Pai Tomás, ó Pai Tomás
Vem no terreiro, vem trabalhar
Filho de Zambi, ele é filho de Oxalá
Ó Pai Tomás, ó Pai Tomás
Ó Pai Tomás, ó Pai Tomás
Vem no terreiro, vem trabalhar
Sua falange com licença de Oxalá', 'pai-tomas'),
  ('Pai Tomé', 'Pretos Velhos', 'Mãe Maria, cadê Pai Tomé
Foi pro mato buscar guiné
Quando ele voltar peça pra ele me
benzer', 'pai-tome'),
  ('Preto velho dono dessa gira', 'Pretos Velhos', 'Preto velho dono dessa gira
São Miguel das Almas mandou lhe chamar
Preto velho dono dessa gira
São Miguel das Almas mandou lhe chamar
Quero ver os velhos subir sem os médiuns balancear
Quero ver os velhos subir sem os médiuns balancear', 'preto-velho-dono-dessa-gira'),
  ('Preto velho foi se embora, ele foi para sua Aruanda', 'Pretos Velhos', 'Preto velho foi se embora, ele foi para sua Aruanda
Preto velho foi se embora, ele foi para sua Aruanda
A benção, meu pai, proteção da sua banda
A benção, meu pai, proteção da sua banda', 'preto-velho-foi-se-embora-ele-foi-para-sua-aruanda'),
  ('Riscar Ponto', 'Pretos Velhos', 'Preto(a) Velho(a) senta no toco
Faz o sinal da cruz
Pede proteção a Zambi
Para os filhos de Jesus (2x)

Cada conta do seu rosário
É um filho que aí está
Se não fosse o Preto(a) Velho(a)
Eu não sabia caminhar (2x)', 'riscar-ponto'),
  ('Senhora do rosário foi quem me trouxe aqui', 'Pretos Velhos', 'Senhora do rosário foi quem me trouxe aqui
Senhora do rosário foi quem me trouxe aqui
A agua do mar é santa
Eu vi, eu vi, eu vi
A agua do mar é santa
Eu vi, eu vi, eu vi', 'senhora-do-rosario-foi-quem-me-trouxe-aqui'),
  ('Preto Velho vai ao ló', 'Pretos Velhos', 'Preto Velho vai ao ló,
Mas não deixa os filhos só,
Ele vai pra Aruanda,
Junto com Zambi maior. (2x)', 'preto-velho-vai-ao-lo'),
  ('A sineta do céu bateu', 'Pretos Velhos', 'A sineta do céu bateu,
Oxalá já diz que é a hora, (2x)
Eu vou, eu vou, eu vou.
Ficar com Deus e Nossa
Senhora. (2x)', 'a-sineta-do-ceu-bateu'),
  ('Tia Antonia', 'Pretos Velhos', 'Tia Antônia, vem, vem vem (2x)

Ela vem de muito longe
Com seu rosário na mão
Ela vem devagarinho
Trazendo sua proteção (2x)

Tia Antônia, vem, vem vem (2x)
Ela vem de aruanda,
Ela vem devagarinho
Ela vem derrubando
Todo mal pelo caminho (2x)', 'tia-antonia'),
  ('Tio Antônio', 'Pretos Velhos', 'Tio Antônio na Umbanda é curador (2x)
É Preto Velho é curador
É Pai de mesa é curador
Coitado do Tio Antônio
Preto Velho rezador
Foi parar na detenção
Por não ter um defensor
Tio Antônio na Umbanda é curador (2x)', 'tio-antonio'),
  ('Vovó Cambinda', 'Pretos Velhos', 'Cambinda mamanhê,
Cambinda mamanha
Cambinda mamanhê
Cambinda mamanha
Segura a Cambinda que eu quero vê
Que filho de Umbanda não tem querer', 'vovo-cambinda'),
  ('Vovó Cambinda, Cambinda é', 'Pretos Velhos', 'Vovó Cambinda, Cambinda é
Vovó Cambinda, É de Guiné (2x)

Sentada no toco, Pitando cachimbo
Ela faz o bem, com suas mandingas,
Protege os seus filhos
Contra o mal também (2x)', 'vovo-cambinda-cambinda-e'),
  ('Vovó Joaquina', 'Pretos Velhos', 'Saravá Vovó Joaquina!
Saravá o seu gongá!
Ela vem la da Aruanda!
Ela vem pra trabalhar! (2x)

Com suas mirongas!
E seu patuá!
Saravá Vovó Joaquina!
Na fé de Oxalá! (2x)', 'vovo-joaquina'),
  ('Vovó Maria Conga', 'Pretos Velhos', 'Abre este terreiro
Abre este congá
Chegou Maria Conga
Que vem trabalhar (x2)
Saravá Umbanda
Saravá Quimbanda
Saravá quem manda
Saravá você (x2)', 'vovo-maria-conga'),
  ('Vovó Maria da Bahia', 'Pretos Velhos', 'Vovó Maria ela vem lá da Bahia (2x)
Ela vem pra trabalhar
Tem licença de Pai Oxalá (2x)
Vem trazendo a sua guia,
Seu rosário, seu patuá é da Virgem Maria (2x)', 'vovo-maria-da-bahia'),
  ('Vovó Sabina', 'Pretos Velhos', 'Vovó Sabina nega lavadeira
Lava roupa de sinhá (2x)

Lava roupa de sinhá
Mas sua mãe é Iemanjá (2x)', 'vovo-sabina'),
  ('Vó Benedita', 'Pretos Velhos', 'Está iluminada a nossa banda
Está cheio de flor esse congá (2x)

É a Vó Benedita
ela vê tudo que eu faço
É a Vó Benedita ilumina os caminhos
por onde eu passo (2x)

Os filhos da vó Benedita
balanceia mais não cai (2x)

Se cair pelo caminho a vó
Benedita pega e traz (2x)', 'vo-benedita'),
  ('Vó Benedita', 'Pretos Velhos', 'Oh, salve a luz
E as Santas Almas do congá
Saravá Vó Benedita
Que vem nesse chão pisar (2x)

No cativeiro
Ela nasceu
E na senzala
Sobreviveu (2x)

Vó Benedita
Ela chega de mansinho
Ela fala bem baixinho
Pra ajudar filhos de fé
Saravá Vó Benedita
Ela traz o seu axé
Vó Benedita (2x)

Oh, salve a luz
E as Santas Almas do congá
Saravá Vó Benedita
Que vem nesse chão pisar (2x)', 'vo-benedita-2'),
  ('Vó Benedita você tem', 'Pretos Velhos', 'Vó Benedita você tem
Um Congá que é uma beleza
Um terreiro Enfeitado
E Muitas flores sobre a mesa.', 'vo-benedita-voce-tem'),
  ('Vó Maria', 'Pretos Velhos', 'Vovó Maria chegou
Saravando neste congá
Firma ponto me zi fio
Que a Vovó vai trabalhar (2x)

E se voce acredita
E diz que filho de fe
Bate a cabeça e pede
A Vovó o que quiser (2x)

Vovó Da Bahia chegou
Saravando neste congá
Firma ponto me zi fio
Que a Vovó vai trabalhar (2x)', 'vo-maria'),
  ('Zum, zum, bateu na porta', 'Pretos Velhos', 'Zum, zum, bateu na porta
Saravá vou ver quem é
É o povo da Aruanda
É a falange de Guiné', 'zum-zum-bateu-na-porta'),
  ('É a hora e, é agora', 'Pretos Velhos', 'É a hora e, é agora
É a hora e, chegou a hora
É a hora e, da marola
É a hora e, de ir para Angola', 'e-a-hora-e-e-agora'),
  ('Êee senhora, Preta Velha lavadeira', 'Pretos Velhos', 'Êee senhora
Preta Velha lavadeira (2x)
Salve o povo de Aruanda
Ela também é rezadeira
Tem magia no balaio
Ô, saravá as lavadeiras', 'eee-senhora-preta-velha-lavadeira')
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

-- Duvidosos: rascunho para conferir a linha antes de publicar.
with master as (
  select id from public.profiles where tipo_acesso = 'master' order by created_at limit 1
),
dados(titulo, linha, letra) as (
  values
  ('Navio Negreiro', 'Pretos Velhos', 'Navio Negreiro
no fundo do mar (2x)

Correntes pesadas
na areia a arrastar (2x)

A negra escrava
se pôs a cantar (2x)
Saravá minha Mãe Iemanjá! (2x)

Virou a caçamba
de pro fundo do mar (2x)
E quem me salvou foi Mãe Iemanjá!
E quem me salvou foi Mãe Iemanjá!

Saravá minha Mãe Iemanjá!
Saravá minha Mãe Iemanjá!'),
  ('Odoiá Mãe Iemanjá', 'Iemanjá', 'Odoiá Mãe Iemanjá
Salve os filhos da Umbanda')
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
