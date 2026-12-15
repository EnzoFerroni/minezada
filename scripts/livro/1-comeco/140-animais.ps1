@{ t = 'Animais'; g = 'Começo'; icone = 'alexsmobs:banana'; sub = 'Bichos novos, pets e dragões'; m = @(
    @{ t = 'Dicionário animal'; marco = $true; sub = 'Alex''s Mobs'; d = @(
        'O pack tem muitos bichos novos. O &eDicionário de Animais&r do Alex''s Mobs é o livro que explica os bichos do mod.'
        ''
        'Clique com o botão direito com o livro na mão para abrir e escolha o bicho na lista.'
        ''
        'Bicho desconhecido? Mire nele para ver o nome e o mod, ou procure o nome no JEI.'
        ''
        'Objetivo: pegar o Dicionário de Animais. Aperte &eR&r no livro para ver a receita.'
    ); item = 'alexsmobs:animal_dictionary'; p = 'adorablehamsterpets:sliced_cucumber'; n = 8 }
    @{ t = 'Livro dos dinossauros'; depois = 'Dicionário animal'; opcional = $true; sub = 'Tutorial do Archie''s Dinosaurs'; d = @(
        'O &eGuia do Archie&r é o livro do mod de dinossauros.'
        ''
        'Pegue o seu como prêmio desta missão. Clique em &aConcluir&r.'
    ); p = 'ec_ad:guidebook' }
    @{ t = 'Hamster'; depois = 'Dicionário animal'; marco = $true; sub = 'Adorable Hamster Pets'; d = @(
        'Hamsters vivem soltos pelo mundo. Para domesticar, dê &ePepino Fatiado&r a um hamster selvagem.'
        ''
        'Aperte &eR&r no Pepino Fatiado, no JEI, para ver como fazer.'
        ''
        'Objetivo: domesticar um hamster.'
    ); conquista = 'adorablehamsterpets:husbandry/tame_hamster'; p = 'adorablehamsterpets:cheese'; n = 2 }
    @{ t = 'Livro do hamster'; depois = 'Hamster'; opcional = $true; sub = 'Tutorial do mod'; d = @(
        'O guia do hamster é o livro do mod Adorable Hamster Pets.'
        ''
        'Pegue o seu como prêmio desta missão. Clique em &aConcluir&r.'
    ); p = 'adorablehamsterpets:hamster_guide_book' }
    @{ t = 'Hamster no ombro'; depois = 'Hamster'; opcional = $true; d = @(
        'Com um hamster domesticado, segure um &eQueijo&r e clique com o botão direito nele. O queijo é o item padrão que convence o hamster a subir no seu ombro.'
        ''
        'Não subiu? Chegue mais perto do hamster e tente de novo.'
        ''
        'Objetivo: colocar um hamster no ombro.'
    ); conquista = 'adorablehamsterpets:husbandry/shoulder_hamster' }
    @{ t = 'Banana'; depois = 'Dicionário animal'; sub = 'Alex''s Mobs'; d = @(
        'A &eBanana&r serve para domesticar macacos e gorilas.'
        ''
        'Não achou? Aperte &eU&r na banana, no JEI, para ver de onde ela vem.'
        ''
        'Objetivo: 4 Bananas.'
    ); item = 'alexsmobs:banana'; q = 4 }
    @{ t = 'Macaco-prego'; depois = 'Banana'; d = @(
        'O &eMacaco-Prego&r é domesticado com &eBananas&r.'
        ''
        'Se não achar o macaco, abra o Dicionário de Animais: ele traz a página do bicho.'
        ''
        'Objetivo: domesticar um macaco-prego.'
    ); conquista = 'alexsmobs:alexsmobs/tame_capuchin' }
    @{ t = 'Gorila'; depois = 'Banana'; d = @(
        'O &eGorila&r também é domesticado com &eBananas&r. Dê várias até ele confiar em você.'
        ''
        'Objetivo: domesticar um gorila.'
    ); conquista = 'alexsmobs:alexsmobs/tame_gorilla' }
    @{ t = 'Urso amigo'; depois = 'Dicionário animal'; opcional = $true; sub = 'Alex''s Mobs'; d = @(
        'O &eUrso-Cinzento&r é domesticado com &eMel&r e &eSalmão&r.'
        ''
        '&cUrso selvagem ataca quem chega perto.&r Leve armadura.'
        ''
        'Objetivo: domesticar um urso-cinzento.'
    ); conquista = 'alexsmobs:alexsmobs/tame_grizzly_bear' }
    @{ t = 'Elefante'; depois = 'Dicionário animal'; opcional = $true; sub = 'Alex''s Mobs'; d = @(
        'O &eElefante&r é domesticado com &eFlores de Acácia&r.'
        ''
        'Elefante adulto com presas &cnão&r pode ser domesticado. Só filhote com presas, ou elefante sem presas.'
        ''
        'Objetivo: domesticar um elefante.'
    ); conquista = 'alexsmobs:alexsmobs/tame_elephant' }
    @{ t = 'Águia caçadora'; depois = 'Dicionário animal'; opcional = $true; sub = 'Alex''s Mobs'; d = @(
        'A &eÁguia-de-Cabeça-Branca&r é domesticada com &eÓleo de Peixe&r. Aperte &eR&r no óleo, no JEI, para ver como fazer.'
        ''
        'Depois, a &eLuva de Falcoaria&r permite pegar a águia domesticada na mão e lançar.'
        ''
        'Objetivo: domesticar uma águia-de-cabeça-branca.'
    ); conquista = 'alexsmobs:alexsmobs/tame_bald_eagle' }
    @{ t = 'Rede de captura'; depois = 'Dicionário animal'; marco = $true; sub = 'Naturalist'; d = @(
        'O &eNaturalist&r traz bichos realistas: urso, leão, elefante, girafa, cobra, borboleta e mais.'
        ''
        'A &eRede de captura&r serve para pegar bichos pequenos, como borboletas e vagalumes.'
        ''
        'Objetivo: fazer 1 Rede de captura. Aperte &eR&r no item para ver a receita.'
    ); item = 'naturalist:capture_net'; p = 'minecraft:honeycomb'; n = 2 }
    @{ t = 'Urso com mel'; depois = 'Rede de captura'; opcional = $true; sub = 'Naturalist'; d = @(
        'Os ursos do Naturalist gostam de mel. Segure um &eFavo de Mel&r e clique com o botão direito em um urso.'
        ''
        '&cUrso selvagem pode atacar.&r Chegue com cuidado.'
        ''
        'Objetivo: dar um favo de mel a um urso.'
    ); conquista = 'naturalist:husbandry/feed_bear_honeycomb' }
    @{ t = 'Hipopótamo'; depois = 'Rede de captura'; opcional = $true; sub = 'Naturalist'; d = @(
        'Segure uma &eMelancia&r (o bloco inteiro) e clique com o botão direito em um &eHipopótamo&r para dar a ele.'
        ''
        'Objetivo: dar uma melancia a um hipopótamo.'
    ); conquista = 'naturalist:husbandry/feed_hippo_melon' }
    @{ t = 'Golem de cobre'; depois = 'Dicionário animal'; marco = $true; sub = 'Friends and Foes'; d = @(
        'O &eGolem de Cobre&r é um ajudante do Friends and Foes, parente do golem de ferro.'
        ''
        'A conquista do jogo marca quando você invoca um. Procure no JEI como invocar.'
        ''
        'Objetivo: invocar um golem de cobre.'
    ); conquista = 'friendsandfoes:adventure/summon_copper_golem'; p = 'minecraft:glow_berries'; n = 4 }
    @{ t = 'Moobloom'; depois = 'Golem de cobre'; opcional = $true; sub = 'Friends and Foes'; d = @(
        'A &eMoobloom&r é uma vaca com flores nas costas. Use uma &eTesoura&r nela para tosquiar.'
        ''
        'Objetivo: tosquiar uma moobloom.'
    ); conquista = 'friendsandfoes:husbandry/shear_a_moobloom' }
    @{ t = 'Glare'; depois = 'Golem de cobre'; opcional = $true; sub = 'Friends and Foes'; d = @(
        'O &eBrilhoso&r (Glare) é um bichinho de caverna. Para domesticar, dê &eBagas Brilhantes&r a ele.'
        ''
        'Procure em cavernas escuras, como as Cavernas verdejantes.'
        ''
        'Objetivo: domesticar um brilhoso.'
    ); conquista = 'friendsandfoes:husbandry/tame_a_glare' }
    @{ t = 'Gancho'; depois = 'Dicionário animal'; opcional = $true; sub = 'Critters and Companions'; d = @(
        'O &eCritters and Companions&r traz lontras, libélulas, furões e outros bichos pequenos.'
        ''
        'O &eGancho de Escalada&r puxa você até onde ele prender.'
        ''
        'Objetivo: fazer 1 Gancho de Escalada. Aperte &eR&r no item para ver a receita.'
    ); item = 'crittersandcompanions:grappling_hook' }
    @{ t = 'Vila dos sapos'; depois = 'Dicionário animal'; opcional = $true; sub = 'Ribbits'; d = @(
        'O mod Ribbits cria vilas de sapos no mundo.'
        ''
        'Procure uma vila andando pelos pântanos.'
        ''
        'Objetivo: achar uma vila de sapos.'
    ); estrutura = 'ribbits:ribbit_village' }
    @{ t = 'Troféu de caça'; depois = 'Dicionário animal'; opcional = $true; sacola = 'epica'; sub = 'Let''s Do Wilder Nature'; d = @(
        'O &eTroféu de Cervo&r é um bloco de enfeite. Ele sai de prêmio de um contrato do &eMural de Recompensas&r.'
        ''
        'O contrato de nível 3 chamado Mestre Arqueiro pede para caçar 50 cervos com arco. É um desafio longo.'
        ''
        'Objetivo: ter 1 Troféu de Cervo.'
    ); item = 'wildernature:deer_trophy' }
    @{ t = 'Dinossauros'; mod = @('archies-dinosaurs'); depois = 'Dicionário animal'; opcional = $true; sub = 'Archie''s Dinosaurs'; d = @(
        'O mod Archie''s Dinosaurs coloca dinossauros no mundo. Cada espécie vive em um bioma.'
        ''
        '&cCuidado com os dinossauros grandes.&r O Guia do Archie mostra cada um.'
        ''
        'Quando vir o primeiro, clique em &aConcluir&r.'
    ) }
    @{ t = 'Ovo de dragão'; depois = 'Dicionário animal'; marco = $true; sub = 'Dragon Mounts'; d = @(
        'O Dragon Mounts Remaster tem dragões de tipos como fogo, gelo, água e Nether.'
        ''
        'Para chocar, coloque o &eOvo de Dragão&r no chão e clique com o botão direito nele. Aperte &eU&r no ovo, no JEI, para ver de onde ele vem.'
        ''
        'Objetivo: chocar um ovo de dragão.'
    ); conquista = 'dmr:hatch_1_dragon_egg'; p = 'minecraft:cod'; n = 8 }
    @{ t = 'Domar um dragão'; depois = 'Ovo de dragão'; marco = $true; sacola = 'epica'; sub = 'Dragon Mounts'; d = @(
        'Dragão se doma dando &ePeixe&r. Depois de domado, dá para montar e voar.'
        ''
        'O &eApito de Dragão&r serve para chamar o dragão de longe. As teclas (Chamar Dragão, Descer, Atacar com Dragão) estão em &eControles&r, na categoria Dragon Mounts Remaster.'
        ''
        'Objetivo: domar um dragão.'
    ); conquista = 'dmr:tame_dragon' }
) }
