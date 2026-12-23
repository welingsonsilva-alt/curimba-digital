-- Transcrição das apostilas: Boiadeiros e Ogum
-- 102 pontos de linha/entidade clara em public.pontos (aprovado=true, links null)
-- 10 duvidosos como rascunho pendente em public.sugestoes_pontos (conferir linha)
-- Gerado a partir de transcricao-boiadeiros-ogum.md. NÃO aplicado no banco.
-- Proteção: não insere se já existir ponto aprovado com o mesmo título normalizado
-- (e, nos rascunhos, se já existir sugestão pendente com o mesmo título normalizado).

-- ===== Diretos: public.pontos =====
with dados(titulo, linha, letra, slug) as (
  values
  ('Não toque nesse boi', 'Boiadeiros', 'Não toque nesse boi
Esse boi é cruzado
Ele é de boiadeiro
Cabloco valente
tem que tomar cuidado (2x)

Se você precisar
Boiadeiro está aqui
Mas não toque boi
Que a ponta da chibata pode te ferir', 'nao-toque-nesse-boi'),
  ('Seu boiadeiro por aqui choveu', 'Boiadeiros', 'Seu boiadeiro por aqui choveu (2x)
Choveu que abarrotou
Foi tanta água
que seu boi nadou (2x)', 'seu-boiadeiro-por-aqui-choveu'),
  ('Na minha boiada', 'Boiadeiros', 'Na minha boiada
Ainda me falta um boi
Oi me falta um
Oi me faltam dois
Na minha boiada
Me falta um boi
Oi me falta dois
Oi me faltam três', 'na-minha-boiada'),
  ('Cadê minha corda', 'Boiadeiros', 'Cadê minha corda
de laçar meu boi
O meu boi sumiu
Eu não sei pra onde foi', 'cade-minha-corda'),
  ('Cadê seu Boiadeiro', 'Boiadeiros', 'Cade seu Boiadeiro
Aonde ele tá?
Ele tá fechando o corpo
Para trabalhar (2x)

Tange muito gado,
Cura muita gente.
Ele é seu Boiadeiro
que cabra valente (2x)

Cade seu Boiadeiro
Aonde ele tá?
Ele tá fechando o corpo
para trabalha (2x)', 'cade-seu-boiadeiro'),
  ('Bandolê olê olê', 'Boiadeiros', 'Bandolê olê olê
Bandolê olê olá
Bandolê seu boiadeiro
Bandolê olê olá

Da laranja eu quero um gomo
Do limão quero um pedaço
Do caboclo boiadeiro
Quero apenas um abraço', 'bandole-ole-ole'),
  ('Boia Boiadeiro', 'Boiadeiros', 'Boia Boiadeiro
Boiadeiro boia (2x)
Montado em seu cavalo
Em seu cavalo alazão
Ele é um boiadeiro
Ele é meu patrão

Boia Boiadeiro
Boiadeiro boia (2x)
Se eu contar a minha sina
Boiadeiro chora
Se eu contar a minha sina
Boiadeiro boia

Boia Boiadeiro
Boiadeiro boia (2x)', 'boia-boiadeiro'),
  ('Ê boi, ê boi, ê boi', 'Boiadeiros', 'Ê boi, ê boi, ê boi
Eu vou mostrar meu laço
Ê boi, ê boi, ê boi
Eu vou mostrar meu laço
Eu perdi minha boiada
Na virada do compasso
Eu perdi minha boiada
Na virada do compasso
Eu fui boiadeiro
Eu fui sim, senhor
Eu fui boiadeiro
Eu fui sim, senhor

Mas perdi tudo o que eu tinha
Por causa de um grande amor (2x)', 'e-boi-e-boi-e-boi'),
  ('Eu vou jogar meu laço', 'Boiadeiros', 'Eu vou jogar meu laço
Vou pegar minha boiada (2x)

Eu sou Maria Campina
Minha fé não tem quem laça (2x)

Meu laço quando eu jogo
É pra boi brabo pegar (2x)

Aqui neste terreiro
Boi brabo vou amansar (2x)', 'eu-vou-jogar-meu-laco'),
  ('Aqui nesse terreiro', 'Boiadeiros', 'Aqui nesse terreiro
Tem uma cabra feiticeiro
Boiadeiro vai laçar
Joga o laço Boiadeiro
Jogue ele bem certeiro
Que você não pode errar
Você vem de muito longe
Você vem de Aruanda
Oxalá mandou chamar

Obrigado Boiadeiro
Sua laçada foi certeira
E defendeu nosso conga (2x)', 'aqui-nesse-terreiro'),
  ('Me chamam boiadeiro', 'Boiadeiros', 'Me chamam boiadeiro
Boiadeiro eu não sou não (2x)
Eu sou tocador de boi
Boiadeiro é meu patrão', 'me-chamam-boiadeiro'),
  ('Tava na venda', 'Boiadeiros', 'Tava na venda
Quando tudo estremeceu (2x)

Eu pergunto quem vem lá
Boiadeiro amigo meu (2x)

Quem vem lá, é ele (3x)
Boiadeiro é
Quem vem lá, é ele (3x)
Boiadeiro é', 'tava-na-venda'),
  ('Fui chamado aqui no reino', 'Boiadeiros', 'Fui chamado aqui no reino
Ai meu Deus o que será (2x)

É o grito dos boiadeiros
Vai passando no congá (2x)', 'fui-chamado-aqui-no-reino'),
  ('Cheguei morena, cheguei', 'Boiadeiros', 'Cheguei morena, Cheguei
Cheguei, vou firmar agora

Foi no Roncar do tambor
Que eu vim
Sou Boiadeiro,
Caboclo de Sabangola (2x)

Não tenho pai nem mãe
Ninguém pra rezar por mim

A minha mãe é nossa senhora
E meu pai senhor do Bonfim (2x)', 'cheguei-morena-cheguei'),
  ('De lá vem vindo', 'Boiadeiros', 'De lá vem vindo
De lá vem só
De lá vem vindo
As força maior
De lá vem vindo, boiadeiro
De lá vem só
De lá trazendo
As força maior', 'de-la-vem-vindo'),
  ('A menina do sobrado', 'Boiadeiros', 'A menina do sobrado
Mandou me chamar
pelo seu criado (2x)

Eu mandei dizer a ela
Que estava vaquejando
o meu gado (2x)

Eu sou boiadeiro
Gosto de um samba arrojado (2x)

A menina do sobrado
Não penteia mas cabelo
Não penteia mas cabelo

Ela fica na janela
Esperando boiadeiro (2x)

Mas eu sou boiadeiro
Gosto de um samba arrojado (2x)', 'a-menina-do-sobrado'),
  ('Jetruê jetrua', 'Boiadeiros', 'Jetruê jetrua
a minha corda é de laçar (2x)

Jetruê jetrua
aonde for eu vou buscar (2x)', 'jetrue-jetrua'),
  ('Boiadeiro toca o berrante', 'Boiadeiros', 'Boiadeiro toca o berrante
Chama a boiada pra cá (2x)

Na pisada da boiada
Todo mal vai desmanchar (2x)

Boiadeiro toca o berrante
Chama a boiada pra cá (2x)

Quando passar a boiada
Só o bem irá ficar (2x)', 'boiadeiro-toca-o-berrante'),
  ('Meu pai que barulho é esse', 'Boiadeiros', 'Meu pai que barulho é esse
Que vem lá daquela mata? (2x)
A boiada vai subindo
e o vento vai zunindo
Quem é que ele é?

Ele é boiadeiro da jurema (3x)', 'meu-pai-que-barulho-e-esse'),
  ('Oi lá na mata', 'Boiadeiros', 'Oi Lá na mata
tem um Boiadeiro (2x)

Ele é bonito e formoso
como um raio de Sol (4x)', 'oi-la-na-mata'),
  ('Nas tranças dos seus cabelos', 'Boiadeiros', 'Nas tranças dos seus cabelos
Eu bebi água no gravatá
Seu Boiadeiro (2x)

Eu bebi água no gravatá
Seu Boiadeiro
E no chapéu de couro (2x)', 'nas-trancas-dos-seus-cabelos'),
  ('Ê boi, ê laço', 'Boiadeiros', 'Ê boi, Ê Laço
Boiadeiro está chamando (2x)
Olha o boi que não responde
Boiadeiro vai laçando (2x)
Seja à cavalo
Seja montado no touro
Boiadeiro vai na cela
Boiadeiro vai no couro
Ele é laço, ele é gado, ele é berrante
Ele é céu, ele é estrela
E da Lua
Ele é amante

Ê boi, Ê Laço
Boiadeiro está chamando (2x)
Olha o boi que não responde
Boiadeiro vai laçando', 'e-boi-e-laco'),
  ('Firmei meu ponto', 'Boiadeiros', 'Firmei meu ponto
Na porteira do Curral
Joguei meu laço
E peguei meu alazão

Jibão de Couro e
Perfume da Jurema
É na jurema
Que eu Busco a Proteção (2x)

É o Boiadeiro, oi
É o Boiadeiro
É da Jurema,
É da Jurema

Boi êh Boi
êh Boi, ôh Boi', 'firmei-meu-ponto'),
  ('Tava na mata', 'Boiadeiros', 'Tava na mata
Tava trabalhando
Seu boiadeiro
Passou me chamando
Eu vou, eu vou
Aonde ele mora,
Mora na mata de nossa senhora', 'tava-na-mata'),
  ('Boa noite, meus senhores', 'Boiadeiros', 'Boa noite, meus senhores (2x)
Dai licença para um cavaleiro
Dai-me licença para um cavaleiro
Eu moro em mata serrada (2x)
O meu nome é Caboclo Vaqueiro (2x)

Boa noite, meus senhores
Dai licença para um cavaleiro
Eu moro em mata serrada
O meu nome é Caboclo Vaqueiro

Boa noite, meus senhores (2x)
Dai licença para um cavaleiro
Dai-me licença para um cavaleiro
Deus nos salve, Casa Santa (2x)
Onde Deus fez a morada (2x)

Boa noite, meus senhores (2x)
Dai licença para um cavaleiro
Dai-me licença para um cavaleiro
Onde mora o Cálice Bento (2x)
E a hóstia consagrada (2x)

Boa noite, meus senhores (2x)
Dai licença para um cavaleiro
Dai-me licença para um cavaleiro', 'boa-noite-meus-senhores'),
  ('Eu tenho meu chapéu de couro', 'Boiadeiros', 'Eu tenho meu chapéu de couro
Eu tenho minha guiada
Eu tenho meu lenço vermelho
Para tocar minha vaquejada

Eu tenho meu chapéu de couro
Eu tenho minha guiada
Eu tenho meu lenço vermelho
Para tocar minha vaquejada', 'eu-tenho-meu-chapeu-de-couro'),
  ('Ele veio pelo rio de contas', 'Boiadeiros', 'Ele veio pelo rio de contas
Caminhando pela aquela rua (2x)

Olha que beleza!
Seu boiadeiro no clarão da lua (2x)', 'ele-veio-pelo-rio-de-contas'),
  ('Xô, xô, xô andorinha', 'Boiadeiros', 'Xô, xô, xô andorinha
Saia do meio da estrada
Aí vem seu boiadeiro
tocando a sua boiada', 'xo-xo-xo-andorinha'),
  ('A minha boiada é de 31', 'Boiadeiros', 'A minha boiada é de 31 (2x)

Mas eu já contei só trinta
Está faltando um (2x)', 'a-minha-boiada-e-de-31'),
  ('Abra esse campestre', 'Boiadeiros', 'Abra esse campestre
Que eu quero passar
Quero ver meu gado
Aonde ele está', 'abra-esse-campestre'),
  ('Êhhh, boiadeiro', 'Boiadeiros', 'Êhhh, boiadeiro
Pega o berrante e chama sua boiada
Êh, boiadeiro, estão te esperando
no meio da estrada (2x)
Homem valente é forte, é brasileiro
E morador do meu lindo sertão
Todo garboso monta em seu cavalo
Com chapéu de couro
E um laço na mão
E na janela avista uma menina
Que abre um sorriso ao vê-lo passar
Ouvindo longe o toque da viola
Desce e convida ela pra dançar

Êhhh, boiadeiro
Pega o berrante e chama sua boiada
Êh, boiadeiro, estão te esperando
no meio da estrada (2x)
É lindo ver esse caboclo de couro
firma seu ponto e nos trazer axé
rodando firme seu laço encantado
resolver problemas dos filhos de fé
Eu agradeço a pai Oxalá
pela missão que a ele confiou
bato cabeça pra seu boiadeiro
que com seu berrante a boiada tocou

Êhhh, boiadeiro
Pega o berrante e chama sua boiada
Êh, boiadeiro, estão te esperando
no meio da estrada (2x)', 'ehhh-boiadeiro'),
  ('Cheguei no terreiro de Umbanda', 'Boiadeiros', 'Cheguei no terreiro de Umbanda,
cantei saravei
Angola gritou Monbaxé,
Boiadeiro sou eu.
Sou eu, sou eu, quem vem lá sou eu.
Sou eu, sou eu, Boiadeiro sou eu. (2x)
Onde toca o tambor, seja lá onde for.
Congo, Djedi ou Nagô.
Eu recebo a resposta do meu mentor.

Somos todos filhos do criador (2x)
Eu fui lá no Babá consultar Ifá,
pra me ajudar.
Fui ouvir esses bons conselhos
e deste mensageiro de Orunmilá.
Uma indicação para o povo santo se
harmonizar,
Arroboboi, Vodum, Kolofé, Olorum.
E o povo de Djedi,
chamado por todos
para sermos só um.
Somos todos iguais,
carregando a missão
Só não dá pra entender
qual o grande motivo da desunião.

Somos todos iguais
nessa missão (2x)', 'cheguei-no-terreiro-de-umbanda'),
  ('É hora, é hora', 'Boiadeiros', 'É hora, é hora
É hora de rezar (2x)
A certeza que eu tenho
De morrer para viver
É a certeza que na mata
Folha verde vai nascer
Boiadeiro no sertão
Vence tudo que vier
Vence a mata e touro bravo
Vence o mal se Deus quiser

É hora, é hora
É hora de rezar (2x)
Manhãzinha quando surge
Boiadeiro já acordou
Já fez reza, já fez prece
E o mundo então ganhou
Gira o tempo gira o dia
Gira o laço pelo ar
Atacando usando o peito
Louvando Pai Oxalá

É hora, é hora
É hora de rezar (2x)', 'e-hora-e-hora'),
  ('E boiadeiro, e boi', 'Boiadeiros', 'E boiadeiro, e boi
Boiadeiro joga o laço
Pra guiar sua boiada
Boiadeiro, boiadeiro
Venha aqui nos ensinar
A domar o boi valente
E a demanda desmanchar

E boiadeiro, e e boi (2x)
Boiadeiro não vacila
Boiadeiro é demais
Joga o laço com firmeza
Pega o boi pra amansar
Quando o boi já está mansinho
Solta o laço devagar
Fica atento o tempo todo
Prá boiada não estourar

E boiadeiro, e e boi (2x)
Boiadeiro, boiadeiro
Boiadeiro é bom demais
Boiadeiro não vacila
Porque sabe o que faz

E boiadeiro, e e boi (2x)', 'e-boiadeiro-e-boi'),
  ('Valei-me meu bom Boiadeiro', 'Boiadeiros', 'Valei-me meu bom Boiadeiro
Dai-me forças pra tristeza suportar
Vou soltar o nó da boleadeira

Boiadeiro
Pra prenda poder voar (2x)

Toca o berrante Boiadeiro
Toca forte que é pra Prenda escutar
E guia a Prenda em segurança

Boiadeiro
Pra plagas do Pai Oxalá (2x)', 'valei-me-meu-bom-boiadeiro'),
  ('Riscar ponto', 'Boiadeiros', 'Zás, zás, zás,
boa noite meus senhores
Zás, zás, zás, boa noite venho dar
Zás, zás, zás, eu me chamo boiadeiro
Zás, zás, zás, aqui e em qualquer
lugar
Zás, zás, zás, boa noite meus
senhores
Zás, zás, zás, boa noite venho dar
Zás, zás, zás, eu me chamo boiadeiro
Zás, zás, zás, não nego o meu natural', 'riscar-ponto'),
  ('Boiadeiro do vento', 'Boiadeiros', 'Oi, abre espaço,
Que no terreiro eu vou chegar
Que com vento e com a palha
Todo mal eu vou levar
Sou boiadeiro
E não sou de brincadeira
Não tem trabalho forte
Que eu não envergue a madeira

Boiadeiro do vento
E do vento sou eu (4x)', 'boiadeiro-do-vento'),
  ('Oi quem vem lá, sou eu', 'Boiadeiros', 'Oi quem vem lá, sou eu
Quem vem lá, sou eu
Quem vem lá, sou eu
Boiadeiro eu sou
Quem vem lá, sou eu
Boiadeiro eu sou', 'oi-quem-vem-la-sou-eu'),
  ('Seu boiadeiro, por Deus, eu lhe peço', 'Boiadeiros', 'Seu boiadeiro, por Deus, eu lhe peço
Meu pai, eu lhe peço
E vou implorar
Que saia de sua macaia
E venha para o lado de cá', 'seu-boiadeiro-por-deus-eu-lhe-peco'),
  ('Ê boiadeiro ê, boiadeiro á', 'Boiadeiros', 'Ê boiadeiro ê, boiadeiro á
Ê boiadeiro ê, boiadeiro á
Seu boiadeiro traz notícia do povo de lá
Seu boiadeiro traz o povo de lá
Ê boiadeiro ê, boiadeiro á
Ê boiadeiro ê, boiadeiro á
Seu boiadeiro traz notícia do povo de lá
Seu boiadeiro traz o povo de lá', 'e-boiadeiro-e-boiadeiro-a'),
  ('E boiadeiro que é meu, meu irmão', 'Boiadeiros', 'E boiadeiro que é meu, meu irmão
Meu irmão, irmão de coração
E boiadeiro que é meu, meu irmão
Meu irmão, irmão de coração
E boiadeiro que é meu, meu irmão
Meu irmão, irmão de coração', 'e-boiadeiro-que-e-meu-meu-irmao'),
  ('E meu pai é homem', 'Boiadeiros', 'E meu pai é homem
Três vezes homem
Matou um boi sem usar facão

E meu pai é homem
Três vezes homem
Matou um boi, sem usar facão
Aonde ele matou o boi
Lá mesmo ele tira o couro
Aonde ele matou o boi
Lá mesmo ele tira o couro', 'e-meu-pai-e-homem'),
  ('Seu boiadeiro, cadê sua boiada', 'Boiadeiros', 'Seu boiadeiro, cadê sua boiada
Seu boiadeiro, cadê sua boiada
Ficou lá em Belém
Seu chapéu ficou também', 'seu-boiadeiro-cade-sua-boiada'),
  ('Ô boiadeiro, cadê seu boi?', 'Boiadeiros', 'Ô boiadeiro, cadê seu boi?
Ô boiadeiro cadê seu boi?
Oi, na boiada está faltando um
Na boiada está faltando um
Cha cha cha
Na boiada falta um
Cha cha cha
Na boiada falta um', 'o-boiadeiro-cade-seu-boi'),
  ('João Boiadeiro', 'Boiadeiros', 'Vem cá guria depressa
Venha ventando
Que é pra ver João Boiadeiro
Cachaça que desce queimando (2x)
Pega as coisas lá pro homem
Chicote ele estala no peito
Não tem boi que seja bobo
De faltar-lhe com respeito
Chegou, chegou, chegou
João Boiadeiro no terreiro chegou (2x)
Chegou João Boiadeiro
No terreiro chegou (2x)', 'joao-boiadeiro'),
  ('Velha Boiadeira', 'Boiadeiros', 'Junta boiada lenha o fogo
Aperta o laço
Tempera boia no tacho
Que ela vem pra trabalhar
Ela é a Velha Boaideira, vem ligeiro
Riscando rima de ponto
Pra firmar esse congá
Na cavalgada ela vem
Vem nesse terreiro
Vem trazendo seu axé
Pra salvar filhos de fé!
Ela é a Velha Boaideira, vem ligeiro
Riscando rima de ponto
Pra firmar esse congá', 'velha-boiadeira'),
  ('Seu Zé do Pito', 'Boiadeiros', 'Toca a boiada na estrada
Joga o laço e dá seu grito
Abre a porteira quebrada
Esse é seu Zé do Pito (2x)
De São Luís do Purunã
Ele foi prá Aruanda numa linda manhã
Viver pertinho de Oxalá
Pra vir aqui ajudar a resolver as demandas
Com seu chapéu de boiadeiro
Zé do Pito vem cá
Vem trabalhar no terreiro', 'seu-ze-do-pito'),
  ('Zé do Laço', 'Boiadeiros', 'Meus senhores eu sou boiadeiro
Dai-me licença para eu passar
Há muito tempo estou na estrada
De mata cerrada venho a aboiar
Eu cresci sem pai nem mãe
E a boiada foi minha companhia
Acompanhada de Pai Oxalá
Atravessei noite e dia
Vocês devem estar se perguntando
O meu nome vou lhes dizer
Eu me chamo Zé do Laço,
Sou boiadeiro com muito prazer!', 'ze-do-laco'),
  ('Boiadeiro Venâncio', 'Boiadeiros', 'Cem anos se passaram
Venâncio viveu a vida
De amor e alegria
Era festa todo dia
Eêê Boiadeiro, êêê Boiadeiro (2x)
Então do céu a voz de Deus falou (2x)
Do cavalo a viola, do sol a lua
Do vento a chuva
Você boiadeiro viveu
E hoje no terreiro
Abençoa os filhos de Umbanda
Velho sábio, verdadeiro
Em nome de Oxalá, Nosso Senhor (2x)
Eêê Boiadeiro, êêê Boiadeiro (2x)', 'boiadeiro-venancio'),
  ('Boiada boa, boiada de São Vicente', 'Boiadeiros', 'Boiada boa, boiada de São Vicente (2x)
Com tanto boi bonito
Me mandaram um boi doente (2x)', 'boiada-boa-boiada-de-sao-vicente'),
  ('Eu atirei, eu atirei ninguém viu', 'Boiadeiros', 'Eu atirei, eu atirei ninguém viu
Só boiadeiro é quem sabe
Aonde o laço caiu', 'eu-atirei-eu-atirei-ninguem-viu'),
  ('Tum, tum, tum, bateu na porteira', 'Boiadeiros', 'Tum, tum, tum
Bateu na porteira
Tum, tum, tum
Bateu na cancela
Chegou Boiadeiro de Umbanda
Menina, saia desta janela
Vestindo gibão de couro
Ele é bom versejador
Você ta correndo perigo, moça
Ele é bom namorador
Ele é boiadeiro da mina
Da mina de ouro em pó
Quando a viola esquenta a umbanda
Sabe dançar até num pé só', 'tum-tum-tum-bateu-na-porteira'),
  ('Lua bonita que clareia', 'Ogum', 'Lua bonita que clareia
O mundo inteiro
É São Jorge no espaço
Iluminai esse terreiro
Ó meu São Jorge
Os seus filhos vêm chegando
Os seus filhos vêm descendo
Protegei esses irmãos

Ele é guerreiro,
ele quebra macumbeiro
Ele quebra feiticeiro
debaixo do alazão (2x)', 'lua-bonita-que-clareia'),
  ('Cavaleiro na porta bateu', 'Ogum', 'Cavaleiro na porta bateu
Passei a mão na pemba
Para ver quem era (2x)

Era São Jorge guerreiro,
minha gente cavaleiro
Da força e da fé (2x)', 'cavaleiro-na-porta-bateu'),
  ('Eu não seria nada se não fosse Ogum', 'Ogum', 'Eu não seria nada
Se não fosse Ogum
Para abrir a minha Estrada (2x)

Valente guerreiro aqui chegou
Vencedor de demanda, meu protetor
Na sua trajetória,
Meu Pai luta contra o mal
Foi nos campos de batalha
Que se tornou General

Eu não seria nada
Se não fosse Ogum
Para abrir a minha Estrada (2x)

Salve Ogum de Ronda,
Salve Ogum Megê, Saravá Beira
Mar, Ogum Iara
Ogum de Lei
Salve toda falange do
Glorioso guerreiro
Que corta toda a demanda
Aqui dentro do terreiro

Eu não seria nada
Se não fosse Ogum
Para abrir a minha Estrada (2x)', 'eu-nao-seria-nada-se-nao-fosse-ogum'),
  ('Nesta casa de guerreiro, Ogum', 'Ogum', 'Nesta casa de guerreiro, Ogum
Vim de longe pra rezar, Ogum
Rogo a Deus pelos doentes, Ogum
Na fé de Obatalá, Ogum
Ogum salve a casa santa, Ogum
Os presentes e os ausentes, Ogum
Salve nossas esperanças, Ogum
Salve velhos e crianças, Ogum
Negro velho ensinou, Ogum
Na cartilha de Aruanda, Ogum
E Ogum não esqueceu, Ogum
Como vencer a demanda, Ogum
A tristeza foi embora, Ogum
Na espada de um guerreiro, Ogum
E a luz do romper da aurora, Ogum
Vai brilhar nesse terreiro, Ogum', 'nesta-casa-de-guerreiro-ogum'),
  ('Choramingando', 'Ogum', 'Choramingando
as minhas mágoas
Não vou a lugar nenhum
Antes eu berrasse
Antes eu gritasse
chamando por Ogum, Ogum, Ogum', 'choramingando'),
  ('Oh Iemanjá cadê Ogum', 'Ogum', 'Oh Iemanjá cadê Ogum
Foi com Oxóssi até o Rio Jordão
Foram saudar S. João Batista
E batizar Cosme e Damião', 'oh-iemanja-cade-ogum'),
  ('Filho de pemba', 'Ogum', 'Filho de pemba
bebe água no rochedo
Filho de Ogum
corre campo e não tem medo (2x)

Vou pedir ao criador
Que derrame o seu amor

Aos nossos guias e
ao nosso Babalaô (2x)', 'filho-de-pemba'),
  ('Eu sou filha de Naruê', 'Ogum', 'Eu sou filha de Naruê
Armada com as espadas de Megê
Ungida pelas mãos de Matinata
Regida pelas leis de Ogum de Lei
Meu protetor é Beira Mar
Iara no caminho a me guiar
Coragem quem me deu foi
Rompe-Mato
Ogum me ensinou o que é amar
Ogum, meu pai, vem me valer
Na fé de Zambi, nada vou temer
Ogum, meu pai, vem me guiar
Na minha estrada caminhar

Ogum, meu pai, vem me valer
Na fé de Zambi, nada vou temer
Ogum, meu pai, vem me guiar
Na minha estrada caminhar', 'eu-sou-filha-de-narue'),
  ('Pai Ogum, general lá de Aruanda', 'Ogum', 'Pai Ogum, general lá de
Aruanda Pai Ogum
É vencedor de demanda
Pai Ogum vence todo quimbandeiro
Pai Ogum, herói do nosso terreiro
Em seu cavalo vem da
Aruanda (2x)', 'pai-ogum-general-la-de-aruanda'),
  ('A Umbanda clareou', 'Ogum', 'A Umbanda clareou (2x)
Clareou, clareou
esse grande Orixá
Clareou, clareou
Sob a luz da Lua cheia,
Lá no alto da pedreira,
olhando a cachoeira

Quem é o cavaleiro (2x)
Que veio a cavalgar
Montado em seu cavalo branco
Com sua espada a empunhar
É Ogum, meu pai
Ogunhê, meu pai
Cavaleiro de Oxalá, Oxalá
Com sua espada suprema
Ele é o senhor dos caminhos
Ele é o rei do Humaitá

Saravá, Pai Ogum
Ogunhê, Ogunhê
Ele é o Tatá, ele é o Tata
Ele é o Tatá no Arerê (2x)', 'a-umbanda-clareou'),
  ('Quando eu vim pra esse chão', 'Ogum', 'Quando eu vim pra esse chão
Foi pra ser menestrel
De viola, brazão e anel
Cruzei mar e sertão
Com uma estrela do céu
Reluzindo no meu chapéu
Me mostra a beleza,
Mas só vi tristeza
E essa estrela acesa
Virou na noite um fogaréu
Pra lutar contra o mal,
Me tornei capitão
Parabelo e punhal na mão
Pus em cada arraial
Uma estrela no chão
Com a ponta do meu facão
Nos campos de guerra
Lutei por meus irmãos
Por essa terra, Ogunhê
Tombei na serra, Ogum
Mas meu sonho não aruanda
chamou [trecho incerto]
Eu virei Orixá, Cavaleiro de Oxalá

Hoje eu sou defensor,
Guardião do luar
Sou São Jorge, Ogum Beira Mar', 'quando-eu-vim-pra-esse-chao'),
  ('Por sete vezes Pai Ogum', 'Ogum', 'Por sete vezes Pai Ogum
Me levantou sete caminhos
Com sua mão me guiou
Com sua espada
Pronto pra me defender
Meu Pai Ogum
Não deixe seu filho sofrer
E quando a lua brilhar
Nos campos de Humaitá
Está na hora de saudar
Bravo guerreiro de Umbanda
No toque da alvorada
Não teme inimigo algum
É vencedor de demanda
General de Umbanda
Salve meu Pai Ogum
Ogum Ogum de Lei
Ogum Megê
Seu Matinata vem também
Salve Ogum Rompe Mato
Seu Ogum Iara no Congá
Salve Ogum Sete espadas
Salve Ogum Beira Mar', 'por-sete-vezes-pai-ogum'),
  ('Ogum é general da Umbanda', 'Ogum', 'Ogum é general da Umbanda
Cavaleiro de Aruanda
Vem pra Umbanda vem cá
Não há mal e nem demanda
Que Ogum com sua força
Não consiga derrubar
Vem montado em seu cavalo
7 lanças , Rompe Mato
Ogum Iara vem cá
Tenha medo feiticeiro
Salve São Jorge Guerreiro
Que chegou pra trabalhar
Oô Ogum !
Grande general da Umbanda
Eu vou louvar !
Tenha fé nesse guerreiro
O amor de Sr Ogum espalha luz
Ao mundo inteiro
Oô Ogum !
Grande general da Umbanda
Eu vou louvar
Tenha medo Feiticeiro
É do ouro de Oxum
a armadura do guerreiro

Saravá Ogum, Vem me ajudar
Saravá Ogum, Vem me proteger
Oi salve Ogum ,
Salve o povo de Aruanda
Saravá seu Ogum da Lua
Que chegou no meu terreiro

Saravá Ogum, Vem me ajudar
Saravá Ogum, Vem me proteger
Oi salve Ogum ,
Salve o povo de Aruanda
Saravá seu Ogum Megê que já
chegou no meu terreiro

Saravá Ogum', 'ogum-e-general-da-umbanda'),
  ('Seu Ogum me disse', 'Ogum', 'Seu Ogum me disse
Que dançar nagô é bom (2x)
Que dançar nagô é bom (4x)', 'seu-ogum-me-disse'),
  ('Ele é cavaleiro santo', 'Ogum', 'Ele é cavaleiro santo
Seu cavalo é branco
Ele é general
É forte
Usa armadura
Ele é valente
Luta contra o mal (2x)

A sua espada é reluzente
Pra defender a gente
Não nos deixar cair
Ele é nosso pai ogum
Ele é jeci jeci
Ele é patacori

Ele é jeci jeci
Ele é patacori (2x)', 'ele-e-cavaleiro-santo'),
  ('Na lua nova', 'Ogum', 'Na lua nova
E na Umbanda ele é Ogum (2x)

Ogunhê, Zambi ele é Ogum (2x)', 'na-lua-nova'),
  ('Ogum Cavaleiro de Umbanda', 'Ogum', 'Ogum Cavaleiro de Umbanda
Vencedor de Demandas
Não deixa filho tombar (2x)

No luar ele chama a sereia
Risca o ponto na areia
Unindo as forças com o mar
E quando ele chega na aldeia
As estrelas clareiam
Pra ver Ogum trabalhar (2x)', 'ogum-cavaleiro-de-umbanda'),
  ('Oôoôoôh', 'Ogum', 'OôoôoôH

Oxóssi gritou, Ogum ouviu
Um guerreiro mandou
O filho da lei (2x)
Ogum e Oxóssi Oxóssi e Ogum
De um lado a espada
O bodoque na mão
Caboclo de Oxóssi A flecha atirou
Oxalá atendeu
E a flecha guiou', 'ooooooh'),
  ('Ogum é meu santo guerreiro', 'Ogum', 'Ogum é meu santo guerreiro
Ogum é meu protetor
É o Orixá das batalhas,
É o escudeiro da dor
Filho de Ogum não bambeia
É forte é batalhador', 'ogum-e-meu-santo-guerreiro'),
  ('Ogum já venceu', 'Ogum', 'Ogum já venceu,
já venceu, já venceu
Ogum vem de Aruanda
E quem lhe manda é Deus (2x)

Ele vem beirando o rio
Ele vem beirando o mar (2x)

Oi, salve
Santo Antônio da Calunga
Benedito e Beira Mar (2x)', 'ogum-ja-venceu'),
  ('Meu pai Ogum olha seus filhos na batalha', 'Ogum', 'Meu pai Ogum olha seus filhos na batalha
Sua bandeira é a bandeira da paz
A sua espada brilha num raio de amor
Olha seus filhos, que sou filho do Senhor
Ogum me coroou
Ogum me coroou
Ogum me coroou, meu pai Ogum
Ogum já me coroou (2x)', 'meu-pai-ogum-olha-seus-filhos-na-batalha'),
  ('Ogum Akuan 1', 'Ogum', 'Ogum chamou das matas
Akuan pra trabalhar
Sua lança e sua flecha
São armas deste Congá
É vencedor de demanda
Os seus filhos vem salvar
É guerreiro, é valente
Vamos todos saravar', 'ogum-akuan-1'),
  ('Ogum Akuan 2', 'Ogum', 'Cura, Cura Akuan
Com a luz do sol da manhã (2x)

Traz a paz, traz a luz, traz o amor
Traz a cura do vencedor', 'ogum-akuan-2'),
  ('Ogum Akuan 3', 'Ogum', 'Pai Akuan
Guerreiro de Ogum (2x)

Essa corrente é de ferro é de aço
Com alma e coração
Elos batem no compasso da fé
Elos batem no compasso do amor

Não há demanda ou despacho
Sob a luz da sua proteção (2x)', 'ogum-akuan-3'),
  ('Ogum Beira Mar 1', 'Ogum', 'A sua espada brilha
no raiar do dia
Seu Beira Mar
é filho da Virgem Maria (2x)

Seu Beira Mar beirando a areia
Seu Beira Mar é filho da
Mamãe Sereia', 'ogum-beira-mar-1'),
  ('Ogum Beira Rio', 'Ogum', 'Beira rio, Beira Rio, Beira Mar
O que se ganha de Ogum
Só Ogum pode tirar (2x)

Seu Ogum de Ronda
É quem vem girar
Vem trazendo folhas
Pra descarregar (2x)', 'ogum-beira-rio'),
  ('Ogum da lua', 'Ogum', 'Ogum da lua mora na mata escura
Sentado no toco
ele olha e vê a lua (2x)

Lá onde a cobra venenosa,
sucuri assoviou.
Ogum da Lua ele
É um vencedor. (2x)', 'ogum-da-lua'),
  ('Ogum das Matas', 'Ogum', 'São Miguel chamou
Ogum das Matas
Dos campos de Humaitá
Caboclo guerreiro, filho de Zambi
Oxóssi, Ogum e Oxalá

Estandarte verde
São Miguel chamou
Todos os guerreiros
São Miguel chamou (2x)

Ogum das Matas
arqueiro divino
Venha nos salvar (2x)', 'ogum-das-matas'),
  ('Ogum das Pedreiras', 'Ogum', 'Ogum guarda pedreira
Mandado por Oxalá
Com a espada e com a lança, Ogum
Seus filhos vem ajudar, Ogum', 'ogum-das-pedreiras'),
  ('Ogum Iara 1', 'Ogum', 'Se meu pai é Ogum (Ogum)
Vencedor de demanda
Quando chega no reino é
Pra saudar filhos de Umbanda (2x)

Ogum Ogum Ogum Iara
Ogum Ogum Ogum Iara
Salve os campos de batalha
Salve a sereia do mar
Ogum Ogum Ogum Iara
Saravá,
Ogum Ogum Ogum Iara', 'ogum-iara-1'),
  ('Ogum Iara 2', 'Ogum', 'O seu cavalo corre
Sua espada reluz
Sua bandeira cobre
Todos os filhos de Jesus
O seu cavalo corre
Sua espada reluz

Auê Ogum Iara
Aos pés da Santa Cruz (2x)', 'ogum-iara-2'),
  ('Ogum Matinata', 'Ogum', 'Que Ogum é aquele
Que vem cavalgando no céu azul
É Ogum Matinata
Ele é o defensor do cruzeiro do sul
Com a espada na cinta, escudo no braço
Ele vem cavalgando
É Ogum Matinata
Ele é o defensor do Cruzeiro do sul', 'ogum-matinata'),
  ('Ogum Naruê', 'Ogum', 'Magia, magia que
Faz o meu corpo tremer
Magia, magia que
Chega em silêncio sem a gente ver
É o Senhor Ogum
É o rei da magia
Que vem nos socorrer
É o Senhor Ogum
Quem vence a magia é Ogum
Naruê Ogunhê, Ogunhê!', 'ogum-narue'),
  ('Ogum Tucuaré Peti', 'Ogum', 'Quando vem trotando
O cavalo de Ogum (2x)
Corre o rio para o mar
Cobre o mar o mundo inteiro
Treme terra, rompe raio,
Caem as folhas do cajueiro

Eu lhe pedi, eu lhe pedi,
Chegou aqui Tucuaré Peti (2x)', 'ogum-tucuare-peti'),
  ('Ogum Xoroquê', 'Ogum', 'Ô Ogum, ô ogunhê ê ê
Ô Ogum, Ogum Xoroquê (2x)
É o Senhor das Estradas, Ogunhê!
Abra meus caminhos, Ogunhê!
É o senhor da porteira, Ogunhê!
Ele é meu pai Ogum Xoroquê', 'ogum-xoroque'),
  ('Olha Ogum está de ronda', 'Ogum', 'Olha Ogum está de ronda
Quem está chamando é São Miguel
Réu, réu, réu, na linha de Umbanda
Quem está chamando é São Miguel', 'olha-ogum-esta-de-ronda'),
  ('Pólvora', 'Ogum', 'Só bota fogo quem sabe botar
Seu ponto é seguro não pode falhar', 'polvora'),
  ('Riscar ponto', 'Ogum', 'Estrela clareia a terra
Estrela clareia o mar (2x)
Clareia o Ogum (nome).
Clareia para todo mal levar. (2x)', 'riscar-ponto-2'),
  ('Rompe-Mato', 'Ogum', 'Mandei chamar
Mandei chamar
Seu Ogum Rompe Mato
Seu Rompe Mato cadê saravar (2x)

Ogunhê olha as ondas do mar
Seu Ogum já chegou
Deixa as ondas rolar (2x)', 'rompe-mato'),
  ('Saravá meu Pai, girar é bom', 'Ogum', 'Saravá meu Pai, Saravá meu Pai
Girar é bom, girar é bom, girar é bom
É bom girar', 'sarava-meu-pai-girar-e-bom'),
  ('Saravá São Jorge, Ogum-nhê-ô', 'Ogum', 'Saravá São Jorge, Ogum-nhê-ô
Saravá Ogum, Ogum-nhê-ô (2x)
Ô-ô, ô-ô, Ogum-nhê-ô (4x)

Salve Ogum Akuan, Ogum-nhê-ô
Salve Ogum Yara, Ogum-nhê-ô
Salve Ogum Naruê, Ogum-nhê-ô
E Seo Beira Mar, Ogum-nhê-ô
Ô-ô, Ô-ô, Ogum-nhê-ô (4x)

Salve Ogum de Lei, Ogum-nhê-ô
Salve Ogum Nagô, Ogum-nhê-ô
Salve Ogum Megê, Ogum-nhê-ô
E Seo Matinata, Ogum-nhê-ô
Ô-ô, Ô-ô, Ogum-nhê-ô (4x)', 'sarava-sao-jorge-ogum-nhe-o'),
  ('Quem está de ronda é São Jorge', 'Ogum', 'Quem está de ronda é São Jorge
Meu Pai me diz aonde é
Quem está de ronda é São Jorge
Jesus, Maria e José

Quem está de ronda é São Jorge
Deixa São Jorge rondar
São Jorge é guerreiro
Que manda na terra e manda no mar', 'quem-esta-de-ronda-e-sao-jorge'),
  ('Ogum Sete Ondas', 'Ogum', 'Ogum de Lei
Não me deixe sofrer
Tanto assim meu pai (2x)

Quando eu morrer
Vou passar lá na Aruanda
Saravá Ogum,
saravá seu Sete Ondas', 'ogum-sete-ondas'),
  ('Sete Ponteiras do Mar', 'Ogum', 'Sete vezes cantar,
Sete beiras abrir
Sete ponteiras no mar,
Sete cores por vir,
Sete mares em um
Com a força de Ogum
O amor de Iemanjá
O mistério das sereias
E a lua que mareia
Sete ponteiras no mar', 'sete-ponteiras-do-mar'),
  ('Subida de Ogum', 'Ogum', 'Selei, selei
O seu cavalo eu selei (2x)
Meu Pai Ogum já vai (foi) embora
O seu cavalo eu selei', 'subida-de-ogum'),
  ('Ogum já me saravou', 'Ogum', 'Ogum já me saravou,
Ogum já me abençoou (2x)

Filho de pemba, a Umbanda chora,
É seu ogum
que já vai (foi) embora (2x)', 'ogum-ja-me-saravou'),
  ('Vou acender velas para São Jorge', 'Ogum', 'Vou acender velas para São Jorge
A ele eu quero agradecer
E vou plantar comigo-ninguém-pode
Para que o mal não possa então vencer (2x)

Olho grande em mim não pega,
Não pega não
Não pega em quem tem fé,
No coração

Olho grande em mim não pega
Não pega não
Não pega em quem tem fé
No coração', 'vou-acender-velas-para-sao-jorge'),
  ('Ele jurou bandeira', 'Ogum', 'Ele jurou bandeira
Ele tocou clarim
E o exército todo
É comandado por Ogum (2x)

Salve Ogum Iara
Salve Ogum Megê
Salve Ogum Matinata
Salve Ogum Naruê (2x)', 'ele-jurou-bandeira'),
  ('Salve Ogum Megê', 'Ogum', 'Salve, Ogum Megê
Ogum Rompe Mato
Ogum Beira Mar
Salve Ogum Megê
Ogum Rompe Mato
Ogum Beira Mar
Ele trabalhar na areia, meu pai
Ele trabalha no mar
Ele trabalhar na areia, meu pai
Ele é Ogum Beira Mar', 'salve-ogum-mege'),
  ('Sete ondas', 'Ogum', 'Estava na beira da praia
Quando eu vi
Sete Ondas, passar (2x)

Abre a porta, oh gente
Que aí vem Ogum
Em seu cavalo marinho
Ele vem saravar (2x)', 'sete-ondas')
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

-- ===== Duvidosos: public.sugestoes_pontos (rascunho, conferir linha) =====
-- Pedrinha miudinha (Boiadeiros): letra curta e sem entidade nomeada além do verso final “Cadê seu boiadeiro”; pedrinha/lageiro também aparece em ponto de outras linhas, conferir se é de Boiadeiros
-- Ó Deus salve esta casa santa (Boiadeiros): louvação genérica da casa, sem boiadeiro na letra; nas apostilas está na seção de Boiadeiros, mas pode ser ponto de abertura/louvação
-- Laçador da Encruza (Boiadeiros): entidade da encruza que “só trabalho com a Magia” pode ser boiadeiro cruzado com Exu; na apostila está em BOIADEIRO – Chefes, conferir a linha
-- Oh lá nas matas, lá na Jurema (Boiadeiros): letra sem boiadeiro nomeado, fala da Jurema e de “lei severa”; pode ser de Caboclos/Jurema, conferir a linha
-- Asa Branca (Boiadeiros): música popular (Luiz Gonzaga, creditado na apostila) cantada na gira, não é ponto de entidade; conferir se entra no site e em qual linha
-- Cabocla do Mar (Ogum): entidade é a Cabocla do Mar, com Iemanjá/Mãe Sereia na letra; está na seção de Ogum da apostila, mas pode pertencer a Caboclos ou Iemanjá, conferir a linha
-- Caboclo do Mar (Ogum): entidade nomeada é Caboclo do Mar, ligado a Ogum Beira Mar e Iemanjá; conferir se fica em Ogum ou vai para Caboclos
-- Caboclo Pantera (Ogum): entidade é Caboclo Pantera, com Akuan como guardião; está na seção de Ogum, mas pode pertencer a Caboclos, conferir a linha
-- Mandei encilhar o seu cavalo (Ogum): o item “Nossa Senhora da Glória” da análise é só o verso final deste ponto de subida, não um ponto separado; conferir título e se entra como subida de Ogum
-- Ogum Meu Pai (Ogum): só dois versos na apostila, sem nomear Ogum na letra, logo depois do ponto Sete Ponteiras do Mar nº 2; pode ser fragmento de outro ponto, conferir entidade e letra completa
with master as (
  select id from public.profiles where tipo_acesso = 'master' order by created_at limit 1
),
dados(titulo, linha, letra) as (
  values
  ('Pedrinha miudinha', 'Boiadeiros', 'Pedrinha miudinha
Pedrinha na aruanda eee
Lageiro tão grande
Tão grande na aruanda eee
Cadê seu boiadeiro'),
  ('Ó Deus salve esta casa santa', 'Boiadeiros', 'Ó Deus salve esta casa santa
Ó santa, ó santa
Onde Deus fez a sua morada
Morada, morada
Onde mora o cálice bento
E a hóstia consagrada (2x)'),
  ('Laçador da Encruza', 'Boiadeiros', 'O laço da meia-noite
Só abre ao meio-dia (2x)

Sou Laçador da encruza
Só trabalho com a Magia (2x)'),
  ('Oh lá nas matas, lá na Jurema', 'Boiadeiros', 'Oh lá nas matas
Lá na Jurema
É uma lei severa
É uma lei sem pena'),
  ('Asa Branca', 'Boiadeiros', 'Quando olhei a terra ardendo
Qual fogueira de São João
Eu perguntei a Deus do céu, ai
Por que tamanha judiação (2x)
Que braseiro, que fornalha
Nem um pé de plantação
Por falta d''água perdi meu gado
Morreu de sede meu alazão (2x)
Até mesmo a asa branca
Bateu asas do sertão
Então eu disse adeus Rosinha
Guarda contigo meu coração
Quando o verde dos teus olhos
Se espalhar na plantação
Eu te asseguro não chores não, viu
Que eu voltarei, viu… meu coração
Hoje longe muitas léguas
Numa triste solidão
Espero a chuva cair de novo
Para eu voltar pro meu sertão'),
  ('Cabocla do Mar', 'Ogum', 'Quando as águas do rio
Encontrarem as ondas do mar
Eu farei um pedido
Pra cabocla na areia firmar
A lua no céu clareou
Os filhos de Iemanjá

Salve a Mãe Sereia
Saravá a Cabocla do Mar (2x)'),
  ('Caboclo do Mar', 'Ogum', 'Na onda do mar, navega Beira Mar
Na onda do mar, vem o Caboclo do Mar

Iemanjá traz a força do mar
Da sua força nasceu Ogum Beira
Mar (2x)

Ogum respeita o céu,
Respeita a terra, respeita o ar
Ogum na água, é o Caboclo do
Mar (2x)'),
  ('Caboclo Pantera', 'Ogum', 'Ninguém segura o bicho
Ninguém domina a fera
Porque ninguém pode
Com o Caboclo Pantera
Caboclo não veio
Nem com risco do trovão
Mas mandou seu Akuan
Que é o seu guardião.'),
  ('Mandei encilhar o seu cavalo', 'Ogum', 'Mandei encilhar o seu cavalo,
Para seu Ogum ir viajar
Ele vai com
Nossa Senhora da Glória
Ele vai e torna a voltar'),
  ('Ogum Meu Pai', 'Ogum', 'Chega dançando e levando onde vai
Alegria e beleza lá do mar.')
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
