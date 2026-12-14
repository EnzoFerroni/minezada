@{ t = 'Animais'; g = 'Começo'; icone = 'alexsmobs:banana'; sub = 'Bichos novos, pets e dragões'; m = @(
    @{ t = 'Dicionário animal'; marco = $true; sub = 'Alex''s Mobs'; d = @(
        'O pack tem muitos bichos novos. O &eDicionário Animal&r do Alexs Mobs explica cada um: onde vive, o que come e como domesticar.'
        ''
        'Clique com o botão direito com o livro na mão para abrir e escolha o bicho na lista.'
        ''
        'Bicho desconhecido? Mire nele para ver o nome e o mod, ou procure o nome no JEI (aperte &eU&r em um item dele).'
        ''
        'Objetivo: pegar o Dicionário Animal. Aperte &eR&r no livro para ver a receita.'
    ); item = 'alexsmobs:animal_dictionary' }
    @{ t = 'Livro dos dinossauros'; depois = 'Dicionário animal'; opcional = $true; sub = 'Tutorial do Archie''s Dinosaurs'; d = @(
        'O &eGuia do Archie&r mostra cada espécie de dinossauro: onde aparece e o que come.'
        ''
        'Pegue o seu como prêmio desta missão. Clique em &aConcluir&r.'
    ); p = 'ec_ad:guidebook' }
    @{ t = 'Hamster'; depois = 'Dicionário animal'; marco = $true; sub = 'Adorable Hamster Pets'; d = @(
        'Hamsters vivem nos campos. Para domesticar, dê &ePepino Fatiado&r.'
        ''
        'Aperte &eR&r no Pepino Fatiado, no JEI, para ver como fazer.'
        ''
        'O hamster domesticado pode ir para o seu ombro e avisa quando há creeper perto.'
        ''
        'Objetivo: domesticar um hamster.'
    ); conquista = 'adorablehamsterpets:husbandry/tame_hamster'; p = 'adorablehamsterpets:sliced_cucumber'; n = 8 }
    @{ t = 'Livro do hamster'; depois = 'Hamster'; opcional = $true; sub = 'Tutorial do mod'; d = @(
        'O guia do hamster explica o mod: domesticar, comidas, camas e armadura.'
        ''
        'Pegue o seu como prêmio desta missão. Clique em &aConcluir&r.'
    ); p = 'adorablehamsterpets:hamster_guide_book' }
    @{ t = 'Hamster no ombro'; depois = 'Hamster'; opcional = $true; d = @(
        'Com um hamster domesticado, segure um &equeijo&r e clique com o botão direito nele: ele sobe no seu ombro. Queijo é o item padrão de atração.'
        ''
        'Não subiu? Aperte &eU&r no queijo, no JEI, para confirmar o item, e chegue perto do hamster.'
        ''
        'Objetivo: colocar um hamster no ombro.'
    ); conquista = 'adorablehamsterpets:husbandry/shoulder_hamster' }
    @{ t = 'Banana'; depois = 'Dicionário animal'; sub = 'Alex''s Mobs'; d = @(
        'As &eBananas&r caem das &efolhas da selva&r quando você quebra elas. Servem para domesticar macacos e gorilas.'
        ''
        'Quebre folhas de árvores da selva até cair uma banana.'
        ''
        'Objetivo: 4 Bananas.'
    ); item = 'alexsmobs:banana'; q = 4 }
    @{ t = 'Macaco-prego'; depois = 'Banana'; d = @(
        'O &eMacaco-prego&r vive na selva. Dê &ebananas&r para domesticar.'
        ''
        'Domesticado, ele segue, fica parado ou passeia, e pode subir no seu ombro e jogar pedras nos inimigos.'
        ''
        'Objetivo: domesticar um macaco-prego.'
    ); conquista = 'alexsmobs:alexsmobs/tame_capuchin' }
    @{ t = 'Gorila'; depois = 'Banana'; d = @(
        'O &eGorila&r vive em grupos na selva. Dê &ebananas&r para ele ganhar confiança.'
        ''
        'Dando bananas o suficiente, você pode mandar o gorila sentar ou passear, e ele defende você.'
        ''
        'Objetivo: domesticar um gorila.'
    ); conquista = 'alexsmobs:alexsmobs/tame_gorilla' }
    @{ t = 'Urso amigo'; depois = 'Dicionário animal'; opcional = $true; sub = 'Alex''s Mobs'; d = @(
        'O &eUrso-pardo&r vive em florestas e vira hostil se você chegar perto. Se ele acabou de comer mel (de uma colmeia), fica seguro.'
        ''
        'Depois que ele comeu mel, dê &esalmão&r para ele confiar em você. Isso é perigoso: leve armadura.'
        ''
        'Objetivo: domesticar um urso-pardo.'
    ); conquista = 'alexsmobs:alexsmobs/tame_grizzly_bear' }
    @{ t = 'Elefante'; depois = 'Dicionário animal'; opcional = $true; sub = 'Alex''s Mobs'; d = @(
        'O &eElefante&r vive na savana. Elefante selvagem com presas &cnão&r pode ser domesticado: só filhotes e elefantes sem presas.'
        ''
        'Dê &eFlores de Acácia&r (raras, caem das acácias). Domesticado, clique nele para montar; com um baú ele carrega itens.'
        ''
        'Objetivo: domesticar um elefante.'
    ); conquista = 'alexsmobs:alexsmobs/tame_elephant' }
    @{ t = 'Águia caçadora'; depois = 'Dicionário animal'; opcional = $true; sub = 'Alex''s Mobs'; d = @(
        'A &eÁguia-careca&r vive em montanhas com árvores. Para domesticar, use &eÓleo de Peixe&r (Fish Oil).'
        ''
        'Depois faça a &eLuva de Falcoaria&r e segure: ela pega a águia na mão. Soque para soltar; se estiver mirando um bicho, a águia ataca.'
        ''
        'Aperte &eR&r no Óleo de Peixe para ver a receita.'
        ''
        'Objetivo: treinar uma águia-careca.'
    ); conquista = 'alexsmobs:alexsmobs/tame_bald_eagle' }
    @{ t = 'Rede de captura'; depois = 'Dicionário animal'; marco = $true; sub = 'Naturalist'; d = @(
        'O &eNaturalist&r traz bichos realistas: urso, cervo, leão, elefante, cobra, borboleta.'
        ''
        'A &eRede de captura&r pega bichinhos (borboletas, vagalumes, caracóis) para levar para casa. Receita: 4 bambus e 3 linhas (aperte &eR&r para ver o desenho).'
        ''
        'Objetivo: fazer 1 Rede de captura.'
    ); item = 'naturalist:capture_net' }
    @{ t = 'Urso com mel'; depois = 'Rede de captura'; opcional = $true; sub = 'Naturalist'; d = @(
        'Os ursos do Naturalist gostam de mel. Segure um &eFavo de mel&r e clique com o botão direito em um urso.'
        ''
        'Faça isso de perto, mas com cuidado: ursos selvagens podem atacar.'
        ''
        'Objetivo: dar um favo de mel a um urso.'
    ); conquista = 'naturalist:husbandry/feed_bear_honeycomb' }
    @{ t = 'Hipopótamo'; depois = 'Rede de captura'; opcional = $true; sub = 'Naturalist'; d = @(
        'Hipopótamos vivem em rios e pântanos. Segure uma &eMelancia&r e clique com o botão direito em um hipopótamo para dar a ele.'
        ''
        'Objetivo: dar uma melancia a um hipopótamo.'
    ); conquista = 'naturalist:husbandry/feed_hippo_melon' }
    @{ t = 'Golem de cobre'; depois = 'Dicionário animal'; marco = $true; sub = 'Friends and Foes'; d = @(
        'O &eGolem de cobre&r aperta botões de cobre sozinho. Monte no mundo com blocos de cobre e uma abóbora, como o golem de ferro. Aperte &eU&r em um Bloco de Cobre no JEI para ver mais.'
        ''
        'Cuidado: ele enferruja com o tempo.'
        ''
        'Objetivo: criar um golem de cobre.'
    ); conquista = 'friendsandfoes:adventure/summon_copper_golem' }
    @{ t = 'Moobloom'; depois = 'Golem de cobre'; opcional = $true; sub = 'Friends and Foes'; d = @(
        'A &eMoobloom&r é uma vaca com flores nas costas. Use a &etesoura&r nela para pegar flores.'
        ''
        'Objetivo: tosquiar uma moobloom.'
    ); conquista = 'friendsandfoes:husbandry/shear_a_moobloom' }
    @{ t = 'Glare'; depois = 'Golem de cobre'; opcional = $true; sub = 'Friends and Foes'; d = @(
        'O &eGlare&r é um bichinho de musgo que vive em lugares escuros. Dê &eFrutas brilhantes&r (glow berries) para domesticar.'
        ''
        'Procure em cavernas com musgo (cavernas exuberantes).'
        ''
        'Objetivo: domesticar um glare.'
    ); conquista = 'friendsandfoes:husbandry/tame_a_glare' }
    @{ t = 'Gancho'; depois = 'Dicionário animal'; opcional = $true; sub = 'Critters and Companions'; d = @(
        'O &eCritters and Companions&r traz lontras, libélulas, furões e outros bichos.'
        ''
        'O &eGancho de Escalada&r puxa você até onde ele prender. Receita: 4 sedas (Silk) e 1 barra de ferro (aperte &eR&r para ver o desenho).'
        ''
        'Objetivo: fazer 1 Gancho de Escalada.'
    ); item = 'crittersandcompanions:grappling_hook' }
    @{ t = 'Vila dos sapos'; depois = 'Dicionário animal'; opcional = $true; sub = 'Ribbits'; d = @(
        'Nos &epântanos&r existem vilas de sapos (Ribbits).'
        ''
        'Procure uma vila de sapos andando pelo pântano. O mapa e o JEI ajudam a ver onde ela pode estar.'
        ''
        'Objetivo: achar uma vila de sapos.'
    ); estrutura = 'ribbits:ribbit_village' }
    @{ t = 'Troféu de caça'; depois = 'Dicionário animal'; opcional = $true; sub = 'Wilder Nature'; d = @(
        'O &eLets Do Wildernature&r traz bisões, cervos e lobos-vermelhos. O &eTroféu de Cervo&r não tem receita: sai de prêmio de um contrato.'
        ''
        'Faça um &eMural de Recompensas&r (6 tábuas e 2 gravetos; aperte &eR&r) e pegue um contrato nível 3 de cervo com arco. É difícil: precisa caçar 50 cervos com arco.'
        ''
        'Objetivo: ter 1 Troféu de Cervo.'
    ); item = 'wildernature:deer_trophy' }
    @{ t = 'Dinossauros'; mod = @('archies-dinosaurs'); depois = 'Dicionário animal'; opcional = $true; sub = 'Archie''s Dinosaurs'; d = @(
        'Dinossauros vivem soltos pelo mundo, dos herbívoros grandes aos predadores. &cCuidado&r com os carnívoros.'
        ''
        'O Guia do Archie mostra cada espécie.'
        ''
        'Quando vir o primeiro, clique em &aConcluir&r.'
    ) }
    @{ t = 'Ovo de dragão'; depois = 'Dicionário animal'; marco = $true; sub = 'Dragon Mounts'; d = @(
        'Dragões nascem no mundo normal, no Nether e no End.'
        ''
        'Para chocar: coloque o &eOvo de Dragão&r no chão e clique com o botão direito nele. Aperte &eU&r no ovo no JEI para ver de onde ele vem.'
        ''
        'Objetivo: chocar um ovo de dragão.'
    ); conquista = 'dmr:hatch_1_dragon_egg' }
    @{ t = 'Domar um dragão'; depois = 'Ovo de dragão'; marco = $true; sub = 'Dragon Mounts'; d = @(
        'Dragão se doma dando &epeixe&r até aparecerem corações. Depois monte e voe.'
        ''
        'Para chamar o dragão de longe, faça o &eApito de Dragão&r (ferro, tábuas e 1 tintura; aperte &eR&r para ver o desenho). Use o apito para ligar ao dragão e depois para chamar.'
        ''
        'As teclas (Chamar Dragão, Descer, Ataque, Menu de comandos) estão em &eControles&r > Dragon Mounts Remaster.'
        ''
        'Objetivo: domar um dragão.'
    ); conquista = 'dmr:tame_dragon'; p = 'minecraft:saddle' }
) }
