-- Transcrição Caboclos das apostilas (sem links). Não aplicado.
-- 56 pontos de linha clara em public.pontos; 26 duvidosos como rascunho em public.sugestoes_pontos.

with dados(titulo, linha, letra, slug) as (
  values
  ('Bateu tambor, tambor', 'Caboclos', 'Bateu tambor, tambor
É uma beleza
Hoje eu vou abrir a mesa
No tronco do Juremá (2x)

Saravá, todo povo de pena
Salve a Cabocla Jurema
Princesa do Juremá (2x)', 'bateu-tambor-tambor'),
  ('Oi, tava na mata', 'Caboclos', 'Oi, tava na mata
Oi, tava escondidinho
Tava na mata caçando passarinho', 'oi-tava-na-mata'),
  ('Oxalá chamou', 'Caboclos', 'Oxalá chamou
E já mandou buscar
Os caboclos da Jurema
No seu Juremá

Pai Oxalá
Pai Oxalá
É o rei do mundo inteiro
Já deu ordens pra Jurema
Mandar seus capangueiros

Mandai, mandai
Minha cabocla Jurema
Os seus guerreiros
Esta é a ordem suprema', 'oxala-chamou'),
  ('No centro da mata virgem', 'Caboclos', 'No centro da mata virgem
Uma linda cabocla eu vi (2x)

Com seu saiote, feito de penas
Era Jurema, filha de Tupi (2x)

Jurema, Jurema, Jurema
Linda cabocla filha de Tupi

Mas ela vem lá do Juremá
Vem firmar seu ponto neste congá (2x)', 'no-centro-da-mata-virgem'),
  ('Mas eles vão embora', 'Caboclos', 'Mas eles vão embora
Pra cidade da Jurema
Vão com Deus e Nossa Senhora
Pra cidade da Jurema
Eles vão ser coroados
Na cidade da Jurema', 'mas-eles-vao-embora'),
  ('Jurema deu um estrondo', 'Caboclos', 'Jurema deu um estrondo
Que toda a terra estremeceu
Por onde anda os
Companheiros da Jurema
Que até hoje não apareceu
Juremaaa', 'jurema-deu-um-estrondo'),
  ('Tenho um pedido a fazer', 'Caboclos', 'Tenho um pedido a fazer
Ao mais lindo Orixá
Que tire a tristeza de mim
E leve prá outro lugar

Pede prá Oxóssi
Pra mim Curumim
Pede pra Oxóssi pra mim (2x)', 'tenho-um-pedido-a-fazer'),
  ('Oh Juremê, oh Juremá', 'Caboclos', 'Oh Juremê, oh Juremá
Suas folhas caem serenas, oh Jurema
Dentro deste congá (2x)

Salve o sol e salve a lua
Salve São Sebastião
Salve São Jorge guerreiro
Que nos deu a proteção', 'oh-jureme-oh-jurema'),
  ('Oh curumim', 'Caboclos', 'Oh curumim
Venha trabalhar
Usando sua força
Para todo o mal levar', 'oh-curumim'),
  ('Salve as caboclas da mata', 'Caboclos', 'Salve as caboclas da mata
Salve Iracema! Salve Jurema!
Salve as caboclas da mata
Iara, Jussara, Jupira e Jandira! (2x)

Okê, Caboclo! Okê! Okê! Okê, Caboclo! (2x)
Salve as matas (2x)', 'salve-as-caboclas-da-mata'),
  ('Ela é cabocla brava', 'Caboclos', 'Ela é cabocla Brava
Guerreira do meu Jacutá
Com seu capacete de penas
Ela vem trabalhar (2x)

Guerreando em nome
Do nosso senhor
Ela vem trazendo
Todo o seu amor (2x)', 'ela-e-cabocla-brava'),
  ('Soltei minha cabocla de pena', 'Caboclos', 'Soltei minha cabocla de pena
Soltei lá na mata
Pra ela trabalhar (2x)

Pra ver a força que a Jurema tem
Pra ver a força de que a Jurema dá (2x)', 'soltei-minha-cabocla-de-pena'),
  ('Jurema, Jurema, cabocla ela é', 'Caboclos', 'Jurema, Jurema, cabocla ela é
Trabalha com flechas pros filhos de fé (2x)
Oxóssi, bambaruê
Jurema, bambuluá
Os filhos de Jurema neste congá
Com a Jurema vêm trabalhar', 'jurema-jurema-cabocla-ela-e'),
  ('Ai como é lindo', 'Caboclos', 'Ai como é lindo
O caboclo da mata
Com sua flecha de prata
Esperando pai Ogum
Ai como é linda
A cabocla Jurema
Com seu saiote de penas
Dançando pra mãe Oxum', 'ai-como-e-lindo'),
  ('Cabocla Jupira', 'Caboclos', 'Jupira é uma cabocla tão linda
Quando vem da mata
Ela vem sorrindo
Saravá pemba, saravá nosso Congá
Saravá Mamãe Oxum e também Pai Oxalá', 'cabocla-jupira'),
  ('Caboclo Araribóia', 'Caboclos', 'Caboclo Araribóia nasceu
No jardim das oliveiras (2x)

Trazia amarrada
Em sua cinta uma coral
O sucuri e jibóia da aldeia (2x)

O sucuri, jibóia
Quando vem beirando o mar (2x)

Olha com brocoió
A sua cobra coral (2x)

Oh segura essa cobra
Não deixe ela fugir
O nome dessa cobra
É cobra sucuri (2x)', 'caboclo-arariboia'),
  ('Caboclo Flecha Dourada', 'Caboclos', 'Caboclo vai, caboclo vem
Caboclo Flecha Dourada é quem vem (2x)

Mas ele é o caboclo da mata
É Flecha Dourada que vem (2x)', 'caboclo-flecha-dourada'),
  ('Caboclo Folha Verde', 'Caboclos', 'Como é tão lindo
Assistir festa na mata
Ouvir o som da cascata
E o lindo canto do sabiá
Que noite linda, bela noite de luar
Foi no clarão da lua
Que eu vi, Folha Verde chegar
A mata está em festa
Toda coberta de flor
Até os passarinhos cantam, meu Caboclo
Eles cantam em seu louvor
Ô, ô, ô, ô, quanta beleza
Ô, ô, ô, ô, belo esplendor
Como é bom ter a certeza
Que Seu Folha Verde é meu protetor (2x)', 'caboclo-folha-verde'),
  ('Caboclo Guará', 'Caboclos', 'Quando a lua dormiu
O sol raiando a esperança surgiu
Eu caminhei
Pra mata que meu Pai é rei (2x)
Sol no céu passeando
Eu na mata a caminhar
Folhas verdes sombreando
Não deixando o sol passar
Sombras que vão se formando
Pelas terras de Guará
Pelas matas vão guiando
Esse filho de Oxalá
Eu vou lá
Pra ver o meu caboclo Guará (2x)
De repente o sol dormiu
Toda mata escureceu
Com a lua que surgiu
Seu Guará apareceu
Em suave Ave Maria
Que no céu o anjo cantou
Seu Guará de lá descia
Com a noite que chegou
Eu chorei
Quando seu Guará me abençoou (2x)', 'caboclo-guara'),
  ('Caboclo Lanceiro', 'Caboclos', 'Doce perfume
Do mel de abelha
Vamos saudar
Caboclo da pele vermelha
Okê Arô Caboclo Lanceiro
Oxóssi nos envie esse grande guerreiro (2x)

Cheiro de sangue pairava no ar
A caça estava próxima, o caboclo a procurar
Na cachoeira, o rastro se esvaía
Caboclo farejava e a presa corria
Atira sua lança, com a maior velocidade
Para conseguir seu pão, não para fazer maldade
Mas se preciso for, como todo guerreiro
Dispara sua mandinga pra derrubar feiticeiro

Vem das Matas de Oxóssi
Vem das Águas de Oxum
Quem a ele pedir, não sofrera mal algum
Pela justiça divina vem girar no meu terreiro
Atabaque bate forte, chama Caboclo Lanceiro

Invoca sua Águia Dourada, fazendo uma oração
Pede proteção às matas, pra quem tem bom coração
[trecho incerto]
São Sebastião Guerreiro
Venha cá nos acudir', 'caboclo-lanceiro'),
  ('Caboclo Sete Flechas', 'Caboclos', 'Ê rerê, rerê rerê rerê rerê reá
Caboclo Sete Flechas no Congá
Saravá Seu Sete Flechas
Ele é o Rei da mata
A sua bodoca atira a paranga
A sua flecha mata', 'caboclo-sete-flechas'),
  ('Caboclo Tupinambá', 'Caboclos', 'Estava na beira do rio
Sem poder atravessar
Chamei pelo caboclo
Caboclo Tupinambá (2x)

Tupinambá chamei
Chamei, tornei chamar e a (2x)', 'caboclo-tupinamba'),
  ('Caboclo Ventania', 'Caboclos', 'Seu Ventania quando sai das matas
Seu Ventania quando vem pra trabalhar
Ele vem com seus falangeiros
Só cumpre ordens de Oxalá
O seu cocar, reflete a hierarquia
Os seus colares, muitas cores e magias
Sua flecha sempre certeira
Vem a serviço de Oxalá', 'caboclo-ventania'),
  ('Caboclo Junco Verde', 'Caboclos', 'Vem Junco Verde
Vem trabalhar
Das terras de Jurema
Seus filhos vem salvar
Salve o sol, salve a lua
Salve Oxóssi também (Okê Caboclo)
Salve o caboclo, índio guerreiro
Salve Junco Verde que está no terreiro (2x)', 'caboclo-junco-verde'),
  ('Caboclo Estrela D''Alva', 'Caboclos', 'Caboclo Estrela D´Alva
É minha luz, é o meu guia
É de Oxóssi
Filho da Virgem Maria
A sua luz ilumina o escuro
Todos seus filhos
No terreiro, estão seguros (2x)', 'caboclo-estrela-d-alva'),
  ('Ele é caboclo, ele é flecheiro', 'Caboclos', 'Ele é caboclo, ele é flecheiro
Bumba na calunga
É amansador de feiticeiro
Bumba na calunga
Ele vem firma seu ponto
Bumba na calunga
Oh firma aqui nesse terreiro
Bumba na calunga', 'ele-e-caboclo-ele-e-flecheiro'),
  ('Caboclo Roxo', 'Caboclos', 'Caboclo Roxo da pele morena
Ele é Oxóssi caçador lá da Jurema (2x)
Ele jurou e tornou a jurar
Pelos conselhos que a Jurema vai lhe dar
Mas não mate a cobra
Não pise na coral (2x)', 'caboclo-roxo'),
  ('Caboclo Aymoré', 'Caboclos', 'A água com areia não pode demandar
A água vai embora
Areia fica no lugar (2x)
Zum, zum, zum, zum, chegou o Aymoré
Caboclo flecheiro
Pra salvar os filhos de fé', 'caboclo-aymore'),
  ('Caboclo Rompe Mato', 'Caboclos', 'Auê, Rompe Mato (2x)
Rompe Mato puía mato
Pra fazer seu jacutá (2x)
Rompe Mato é caboclo brasileiro
Rompe Mato é chefe de terreiro', 'caboclo-rompe-mato'),
  ('Caboclo não tem caminho para caminhar', 'Caboclos', 'Caboclo não tem caminho para caminhar (2x)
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
Caboclo pode passar (2x)', 'caboclo-nao-tem-caminho-para-caminhar'),
  ('Troncos verdes da Jurema', 'Caboclos', 'Troncos verdes da Jurema
Aonde Pai Oxóssi mora
Aonde Jesus passou e disse Amém
Nossos caboclos vão embora', 'troncos-verdes-da-jurema'),
  ('Cabocla Guaracira', 'Caboclos', 'Tupã é o meu rei
Oxóssi é rei também
Sou filha de Jurema e de Tupi
Sou filha de Tupã
Cabocla Guaracira (2x)

Cabocla quando desce
Não vem sozinha
Ela traz sua falange
Pra firmar a sua gira
Gira ee Gira ea
Salve a falange
Da Cabocla Guaracira', 'cabocla-guaracira'),
  ('Arreiam os capangueiros', 'Caboclos', 'Arreiam os capangueiros
Os capangueiros de Jurema (2x)
Na mata quem manda
É a Cabocla arriando
Arreiam os capangueiros
Os capangueiros de Jurema', 'arreiam-os-capangueiros'),
  ('Cabocla, seu penacho é verde', 'Caboclos', 'Cabocla, seu penacho é verde
Seu penacho é verde
É da cor do mar (2x)
É a cor da Cabocla Jurema (3x)
Oh Jurema!', 'cabocla-seu-penacho-e-verde'),
  ('Na boca da mata eu avistei', 'Caboclos', 'Na boca da mata eu avistei
Um pássaro cantando avisando que cheguei
Guardião dos caminhos
Me proteja dos espinhos
Que trago no coração
Ciência boa
Folha seca forra o chão
Na mata fechada
Quem vive dentro dela
Não tem medo de nada
Salve a Jurema sagrada
E os espíritos de luz
E o caboclo de lança
Que guarda a zona da mata', 'na-boca-da-mata-eu-avistei'),
  ('Caboclo que está na mata', 'Caboclos', 'Caboclo que está na mata
É hora, caboclo, é hora
Caboclo que está na mata
É hora, caboclo, é hora
Caboclo que está mata
Oi sai da mata para fora
Caboclo que está mata
Oi sai da mata para fora', 'caboclo-que-esta-na-mata'),
  ('Saiu fumaça na cabana da Jurema', 'Caboclos', 'Saiu fumaça na cabana da Jurema
Foi o pajé quem mandou chamar
Saiu fumaça na cabana da Jurema
Foi o pajé que mandou chamar
Aue, aue, aue juremeiro
Reuni a tribo e vamos trabalhar
Aue, aue, aue juremeiro
Reuni a tribo e vamos trabalhar', 'saiu-fumaca-na-cabana-da-jurema'),
  ('A estrela lá no céu brilhou', 'Caboclos', 'A estrela lá no céu brilhou
E a mata estremeceu
A estrela lá no céu brilhou
E a mata estremeceu
Aonde anda os capangueiro da Jurema
Que até agora não apareceu
Aonde anda os capangueiro da Jurema
Que até agora não apareceu', 'a-estrela-la-no-ceu-brilhou'),
  ('Coral piou, flecha voou', 'Caboclos', 'Coral piou, flecha voou
Riscando o céu na mata de Juremá
Quem atirou, chegou na gira
Ele é seu Ubirajara, chegou para trabalhar
Ele é caboclo na aldeia de Oxóssi
E mensageiro de pai Oxalá
E nessa noite enluarada
Na Umbanda iluminada
Ubirajara vem girar
Coral piou!', 'coral-piou-flecha-voou'),
  ('Que pisada bonita que tem caboclo', 'Caboclos', 'Que pisada bonita que tem caboclo
Ele pisa no mato um no rastro do outro
Que pisada bonita que tem caboclo
Ele pisa no mato um no rastro do outro
Caboclo lá mato está quebrando sapucaia
Saia lelê caboclo Maia lelê
Comida de caboclo e abóbora e juá
Vestimenta de caboclo e samambaia', 'que-pisada-bonita-que-tem-caboclo'),
  ('Jurema seu saiote é lindo', 'Caboclos', 'Jurema seu saiote é lindo
É lindo como a cor do mar
Jurema seu saiote é lindo
É lindo como a cor do mar
Mas ela é caçadora da Jurema
Ela é caçadora da Jurema
Ela é caçadora da Jurema
Juremá
Mas ela é caçadora da Jurema
Ela é caçadora da Jurema
Ela é caçadora da Jurema
Juremá', 'jurema-seu-saiote-e-lindo'),
  ('Foi na Jurema', 'Caboclos', 'Foi na Jurema
Embaixo de um pé de ingá
Foi na jurema
Embaixo de um pé de Ingá
Aonde o luar clareia os caminhos
Para ver os flecheiros passarem
Aonde o luar clareia os caminhos
Para ver os flecheiros passarem', 'foi-na-jurema'),
  ('Caboclo, firma seu ponto', 'Caboclos', 'Caboclo, firma seu ponto
Na pontinha do cipó
Caboclo, firma seu ponto
Na pontinha do cipó
Deu meia-noite na lua
Deu meio-dia no sol
Deu meia-noite na lua
Deu meio-dia no sol', 'caboclo-firma-seu-ponto'),
  ('Quanto tempo que não bambeio', 'Caboclos', 'Quanto tempo que não bambeio
Hoje vim para trabalhar
Sou caboclo Samambaia
Eu vim aqui para trabalhar
Sou caboclo samambaia
Eu vim aqui para trabalhar', 'quanto-tempo-que-nao-bambeio'),
  ('Atravessei o mar a nado', 'Caboclos', 'Atravessei o mar a nado
Por cima de dois barris
Eu vim ver a Juremeira
E os caboclos do Brasil', 'atravessei-o-mar-a-nado'),
  ('Vermelho é cor do sangue do meu pai', 'Caboclos', 'Vermelho é cor do sangue do meu pai
E verde é a cor das matas
Vermelho é cor do sangue do meu pai
E verde e a cor das matas
O saravá seu Rompe Mato na Jurema
O saravá a mata que ele mora
O saravá seu Rompe Mato na Jurema
O saravá a mata que ele mora', 'vermelho-e-cor-do-sangue-do-meu-pai'),
  ('Ele veio um dia lá de Andaluzia', 'Caboclos', 'Ele veio um dia lá de Andaluzia
Ele veio um dia lá de Andaluzia
O que ele fez?
Plantou roseiral
O que ele fez?
Plantou roseiral
Hoje dá roseira e já tirou o mal
Hoje dá roseira e já tirou o mal
Colhe, colhe, colhe direitinho
Que o Caboclo (das) Rosa(s) já torou os espinhos
Colhe, colhe, colhe ao redor
Com a beleza do nascer do sol', 'ele-veio-um-dia-la-de-andaluzia'),
  ('Hoje tem alegria', 'Caboclos', 'Hoje tem alegria
No terreiro do meu pai
Saravá, seu Rompe Mato
Que é chefe de congá
Embala eu, babá
Embala eu', 'hoje-tem-alegria'),
  ('No meio da mata eu vi', 'Caboclos', 'No meio da mata eu vi
Dois nomes gravados no tronco de pau
De um lado era seu Rompe Mato
Do outro, seu Cobra Coral
No meio da mata virgem eu vi
Os dois caboclos falavam a língua tupi-guarani', 'no-meio-da-mata-eu-vi'),
  ('Seu Sete Flechas', 'Caboclos', 'Seu Sete Flechas
Quando vem da aldeia
Ele traz na cinta uma cobra-coral
Seu Sete Flechas
Quando vem da aldeia
Ele traz na cinta uma cobra-coral
É uma cobra coral
É uma cobra coral
É uma cobra coral
É uma cobra coral', 'seu-sete-flechas'),
  ('Foi Zambi quem criou o mundo', 'Caboclos', 'Foi Zambi quem criou o mundo
E é Zambi quem vem governar.
Foi Zambi quem criou o mundo
E é Zambi quem vem governar.
Foi Zambi quem criou as estrelas lá do firmamento
Lá do Juremá
Foi Zambi quem criou as estrelas lá do firmamento
Lá do Juremá
Que ilumina
Okê okê okê, okê meus caboclos okê
Okê okê okê okê meus caboclos okê.', 'foi-zambi-quem-criou-o-mundo'),
  ('Malunguinho é rei das matas', 'Caboclos', 'Malunguinho é rei das matas
Rei das matas é Malunguinho
Malunguinho é rei das matas
Rei das matas é Malunguinho
Flecha, flecha, meus caboclos
Tira estrepe dos caminhos
Flecha, flecha meus caboclos!
Tira estrepe dos caminhos!', 'malunguinho-e-rei-das-matas'),
  ('Pé no mato, pé na aldeia', 'Caboclos', 'Pé no mato, pé na aldeia
Ele é Puri guerreiro
Pé no mato, pé na aldeia
Ele é da pele vermelha
Pé no mato, pé na aldeia
Ele é Puri guerreiro
Pé no mato, pé na aldeia
Ele é da pele vermelha
Seu Puri desceu a serra
Sua flecha clareia
Ele vem saudar os caboclos da aldeia
Seu Puri desceu a serra
Sua flecha clareia
Ele vem saudar os caboclos da aldeia', 'pe-no-mato-pe-na-aldeia'),
  ('Jurema, minha Jurema', 'Caboclos', 'Jurema, minha Jurema
Da rama, eu quero uma flor
Jurema, minha Jurema
Da rama, eu quero uma flor
Jurema, Jurema sagrada
Aonde Jesus orou
Jurema, Jurema sagrada
Aonde Jesus orou
No tronco da Jurema
Eu vi uma folha no chão
No tronco da Jurema
Eu vi uma folha no chão
Jurema, Jurema sagrada
Meu glorioso, são Sebastião
Jurema, Jurema sagrada
Meu glorioso, são Sebastião', 'jurema-minha-jurema'),
  ('Olha folha do coqueiro, olha lá', 'Caboclos', 'Olha folha do coqueiro, olha lá
Se meus caboclos forem embora eu vou buscar
Olha eu, olha lá
Se meus caboclos forem embora eu vou buscar', 'olha-folha-do-coqueiro-olha-la'),
  ('Suará', 'Caboclos', 'Suará ...ê ê ê ...suará
Suará da mãe de Deus, suará...
Ê - ê ê ...suará. é- ê- ê ...suará...
Você diz que é da lei – suará
No terreiro ele é rei- suará
Tenho o meu corpo fechado – suará
Por um santo respeitado- suará
Suará ...ê ê ê ...suará
Suará da mãe de Deus, suará...
Ê - ê ê ...suará. é- ê- ê ...suará...
Eu agora vou embora – suará
Por que já está chegando a hora – suará
Aqui deixo minha voz – suara
Vou com Deus e Nossa Senhora –suara
Suará ...ê ê ê ...suará
Suará da mãe de Deus, suará...
Ê - ê ê ...suará. é- ê- ê ...suará...
Pois é certo a minha glória – suará
Por que conto com a vitória – suará', 'suara')
),
normalizados as (
  select d.*, regexp_replace(translate(lower(d.titulo), 'áàâãäéèêëíìîïóòôõöúùûüçñ', 'aaaaaeeeeiiiiooooouuuucn'), '[^a-z0-9]+', ' ', 'g') as titulo_norm from dados d
)
insert into public.pontos (titulo, linha, letra, aprovado, slug, link_youtube, link_spotify)
select n.titulo, n.linha, n.letra, true, n.slug, null, null from normalizados n
where not exists (select 1 from public.pontos p where p.aprovado = true and regexp_replace(translate(lower(p.titulo), 'áàâãäéèêëíìîïóòôõöúùûüçñ', 'aaaaaeeeeiiiiooooouuuucn'), '[^a-z0-9]+', ' ', 'g') = n.titulo_norm);

with master as (select id from public.profiles where tipo_acesso = 'master' order by created_at limit 1),
dados(titulo, linha, letra) as (
  values
  ('Eu me perdi', 'Caboclos', 'Eu me perdi
Oxóssi me achou
Oxóssi não é caça
Oxóssi é caçador'),
  ('Menino caçador flecha', 'Caboclos', 'Menino caçador flecha
No mato bravio
Menino pescador pedra
No fundo do rio
Coroa reluzente
Todo ouro sobre o azul
Menino onipotente
Meio Oxóssi meio Oxum (2x)'),
  ('Cabocla Jandira', 'Caboclos', 'Vim de la do juremá! (x2)
Sua forza nos conduz
Salve rainha do mar!
Sua forza nos conduz
Salve mae iemanjá!
Oi saravá o seu arco e sua flecha
Oi saravá o seu bodoque e seu congá
Oi saravá a sua banda
Linda cabocla vem nos ajudar! (x2)

Passarinho cantou lá na mata da jurema
Nasceu uma flor pra uma linda cabocla de pena
Cabocla Jandira
Passarinho cantou lá
Na mata da jurema
Nasceu uma flor pra uma
Linda cabocla de pena
Jupira é tão formosa
Nasceu na mata pra você uma flor rosa'),
  ('Cabocla Jandira', 'Caboclos', 'Quem quiser viver sobre a terra
Quem quiser viver sobre o mar
Salve a Cabocla Jandira
Salve as sereias do mar
Aruê, ruê
Aruê, ruá
Aruê, Jandira (2x)'),
  ('Cabocla Jupiara', 'Caboclos', 'Ecoa, lá na jurema
Ecoa um forte bradar
É o brado, da cabocla jupiara
Que ecoa, também neste gongá (2x)

Cabocla de pena,
Vem nas águas oxum
Na cachoeira, onde ela se criou
Linda cabocla das matas, da jurema
A guardiã da natureza, aqui raiou (2x)

Senhora das plantas e das águas
Beirando os rios, ela vem pra trabalhar
Okê arô salve, a cabocla jupiara
Linda cabocla, guardiã deste gongá
Okê arô salve, a cabocla jupiara
Linda cabocla, de ogum nesse gongá'),
  ('A mata estava escura', 'Caboclos', 'A mata estava escura
Um anjo iluminou
No centro da mata virgem
Foi Seo Oxóssi quem chegou
Mas ele é o rei, ele é o rei, ele é o rei
Mas ele é o rei de Aruanda
Ele é o rei (2x)'),
  ('Quando os caboclos trazem as folhas da jurema', 'Caboclos', 'Quando os caboclos
Trazem as folhas da jurema
E os pretos velhos
Trazem arruda e guiné
Eles vêm trabalhar na lei de Umbanda
Tem licença de Aruanda
Pra salvar a quem tem fé (2x)
E o sabiá canta alegre na palmeira
E Xangô lá na pedreira
Os seus filhos vêm salvar
Meu pai Ogum empunhando a sua espada
Abranda o toque de alvorada
Toda linha vai chegar (2x)'),
  ('Caboclo Sete Montanhas', 'Caboclos', 'Kaô, Kaô, Sete Montanhas chegou
Bradou, bradou
Seu grito ecoou
Descendo a montanha
Pai Xangô chegou (2x)
A justiça é o seu forte
Na Umbanda ele vem trabalhar
Caboclo Sete Montanhas
Vem no terreiro
Pros seus filhos ajudar'),
  ('Oxóssi gira', 'Caboclos', 'Oxóssi gira
Ele gira macaia (2x)
Gira, gira no meu terreiro
Gira, gira na minha banda (2x)'),
  ('Lá das matas da jurema', 'Caboclos', 'Lá das matas da jurema
Seo Oxóssi me chamou (2x)
Foi então que eu chorei
Meu pai Oxóssi a minha banda saravou
Eu sou seu filho meu Pai
Também saravo a sua banda
Dai-me a sua proteção
Eu sou das matas eu sou filha(o) da umbanda
Okê Arô! Okê Arô meu Pai Oxóssi
Salve guerreiros da jurema
Com seu bodoque e sua flecha
Na mata iluminada ela é quem reina (2x)'),
  ('Ponto de Oxóssi cruzado com Ogum', 'Caboclos', 'ôÔ ôÔ ôÔÔ… ôÔ ôÔ ôÔÔ
Oxóssi gritou
Ogum ouviu
Um guerreiro mandou
O filho da lei (2x)
Ogum ou Oxóssi
Oxóssi ou Ogum
De um lado a espada
O bodoque na mão
Caboclo de Oxóssi
A flecha atirou
Oxalá atendeu
E a flecha guiou
ôÔ ôÔ ôÔÔ…'),
  ('Abre a mata Oxóssi', 'Caboclos', 'Oi Abre a mata Oxóssi
Pra eu passar
Na noite escura
Odé, clareia (2x)
Na mata eu vi
Os caboclos assobiando
Disseram que foi
Oxóssi atirando (2x)'),
  ('Cabocla Sete Tempestades', 'Caboclos', 'Oiá, Oiá, Eparrei, Oiá
Roda Aruanda chora o céu Pai Oxalá
Oiá, Oiá, Eparrei, Oiá
Sete Tempestades vem soprar nesse congá
Chacoalha o tempo
Vem no balanço do vento
Integrando toda a terra
Em um lindo movimento
Venha cabocla, traz num raio a sua força
Da pedreira traz firmeza
Pra nos dar toda clareza
Chega Iansã
Vem dançando o barravento
Alinhando o movimento
Na força do firmamento'),
  ('Cabocla Raio de Lua', 'Caboclos', 'Raio de Lua vem descendo a cachoeira
Como uma ondina
Do rio até o mar
Vem trazendo
As folhas da Jurema
Para os seus filhos abençoar
Aieiê, aieiê Mamãe Oxum
Salve a fé e a esperança
Salve a água e a sua dança
Aieiê, aieiê Mamãe Oxum
Salve o amor e a alegria
A família, a harmonia'),
  ('Bateu silêncio na cidade da Jurema', 'Caboclos', 'Bateu silêncio na cidade da Jurema
Na nossa aldeia também bateu
Bateu silêncio na cidade da Jurema
Na nossa aldeia também bateu
Está na hora de muita firmeza
Peço firmeza, pelo amor de Deus
Está na hora de muita firmeza
Peço firmeza, pelo amor de Deus'),
  ('Oxóssi assobiou', 'Caboclos', 'Oxóssi assobiou
E clareou seu congá
Chamando seus guerreiros para trabalhar
São de Aruanda, são todos seus companheiros
São lá da mata lá do Juremá
São de Aruanda, são todos seus companheiros
São lá da mata lá do Juremá'),
  ('São Miguel, São Miguel', 'Caboclos', 'São Miguel, São Miguel
São Miguel está chamando
São Miguel, São Miguel
São Miguel está chamando
Oi, dá-me força, São Miguel
Oi, para chamar os caboclos da Umbanda'),
  ('Andorinha voou, voou', 'Caboclos', 'Andorinha voou, voou
Nesse congá pousou
Andorinha voou, voou
Nesse congá pousou
Tem pena dele, andorinha
Ajude a ele, andorinha
Tem pena dele andorinha
Ajude a ele, andorinha'),
  ('Oh, Deus, oh Deus, olha um', 'Caboclos', 'Oh, Deus, oh Deus, olha um
Ele está no meio do mar
Oh, Deus, oh Deus olha um
Ele está no meio do mar
Tem gente que te atrapalha
Tem gente que te embaraça
Nós vamos desembaraçar
Oh, Deus, oh Deus, ele está no meio do mar
Oh, Deus, oh Deus, ele está no meio do mar'),
  ('Janaína menina', 'Caboclos', 'Janaína menina
Quando vem rompendo mar
Janaína menina
Quando vem rompendo mar
E rainha tem coroa
E filha de iemanjá
E rainha tem coroa
E filha de iemanjá'),
  ('Pingo d''água caiu n''água', 'Caboclos', 'Pingo d´água caiu n´agua
Na água se misturou
Pingo d´água caiu n´agua
Na água se misturou
Quem sabe mora dentro da agua
Aonde o pingo pingou'),
  ('Sua flecha é de ouro', 'Caboclos', 'Sua flecha e de ouro
É da cor do luar
Atirou sua flecha de ponta por ar
Sua flecha voou, no espaço se foi
Sua fecha firmou no congá de Oxalá'),
  ('Brinca mãe d''água', 'Caboclos', 'Brinca mãe d´agua
Brinca sereia
Brinca Janaína na areia
Brinca mãe d´agua
Brinca sereia
Brinca meus caboclos na aldeia
Brinca mãe d´agua
Brinca sereia
Brinca Janaína na areia
Brinca mãe d´agua
Brinca sereia
Brinca meus caboclos na aldeia'),
  ('Se meu pai é Oxóssi, quero ver balancear', 'Caboclos', 'Se meu pai é Oxóssi, quero ver balancear
Se meu pai e Oxóssi, quero ver balancear
Arreia, arreia capangueiro da Jurema, oi Juremá
Arreia, arreia capangueiro da Jurema, oi Juremá'),
  ('Caçador na beira do caminho', 'Caboclos', 'Caçador na beira do caminho
Oi, não me mate esse coral na estrada
Oxóssi abandonou sua choupana, caçador
Foi no romper da madrugada
Caçador'),
  ('Oh Lírio, olha a sua banda', 'Caboclos', 'Oh Lírio, olha a sua banda
Oh Lírio, olha o seu congá
Aonde o rouxinol cantava
Aonde Xangô morava
Ele é filho da cobra-coral
Ele é filho da cobra coral
Ele é filho da cobra coral, kaô.')
),
normalizados as (
  select d.*, regexp_replace(translate(lower(d.titulo), 'áàâãäéèêëíìîïóòôõöúùûüçñ', 'aaaaaeeeeiiiiooooouuuucn'), '[^a-z0-9]+', ' ', 'g') as titulo_norm from dados d
)
insert into public.sugestoes_pontos (titulo, linha, letra, link_spotify, link_youtube, sugerido_por, status, user_id)
select n.titulo, n.linha, n.letra, null, null, 'Transcrito das apostilas (conferir linha)', 'pendente', (select id from master) from normalizados n
where not exists (select 1 from public.pontos p where p.aprovado = true and regexp_replace(translate(lower(p.titulo), 'áàâãäéèêëíìîïóòôõöúùûüçñ', 'aaaaaeeeeiiiiooooouuuucn'), '[^a-z0-9]+', ' ', 'g') = n.titulo_norm)
and not exists (select 1 from public.sugestoes_pontos s where s.status = 'pendente' and regexp_replace(translate(lower(s.titulo), 'áàâãäéèêëíìîïóòôõöúùûüçñ', 'aaaaaeeeeiiiiooooouuuucn'), '[^a-z0-9]+', ' ', 'g') = n.titulo_norm);
