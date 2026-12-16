@{ t = 'Desafios finais'; g = 'Era do End'; era = 5; icone = 'minecraft:target'; sub = 'Itens raros e os maiores desafios do jogo'; m = @(
    @{ t = 'Catálogo de itens'; id = 'Colecionador > Catálogo de itens'; mod = @('completionists-index'); depois = ''; sub = 'Completionist''s Index'; d = @(
        'O &ecatálogo&r reúne todos os itens do jogo e dos mods, separados por mod, com uma barra de progresso.'
        ''
        'Ele tem campo de busca e pode ser aberto pelo &ebotão no inventário&r ou pelo &emenu de pausa&r.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Hora do desafio'; id = 'Desafios > Hora do desafio'; marco = $true; depois = 'Catálogo de itens'; sub = 'Provas avançadas do livro'; d = @(
        'As missões deste ramo são difíceis de propósito, mas nenhuma delas trava o restante do livro.'
        ''
        'Cada desafio concluído entrega uma &esacola lendária&r de Aventura. Chame os amigos para ajudar, pois o progresso conta para o time.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:golden_apple'; n = 2 }
    @{ t = 'Duelo de atiradores'; id = 'Desafios > Duelo de atiradores'; conquista = 'minecraft:adventure/sniper_duel'; sacola = 'lendaria'; depois = 'Hora do desafio'; d = @(
        'Para completar este desafio, você precisa acertar e matar um esqueleto usando uma &eflecha&r a longa distância.'
        ''
        'Afaste-se pelo menos 50 blocos do alvo antes de disparar o tiro fatal.'
        ''
        'Objetivo: ganhar a conquista Duelo de atiradores.'
    ) }
    @{ t = 'Dois a dois'; id = 'Desafios > Dois a dois'; conquista = 'minecraft:husbandry/bred_all_animals'; sacola = 'lendaria'; depois = 'Hora do desafio'; d = @(
        'Faça filhotes de todos os bichos do Minecraft que podem cruzar para completar toda a lista de criação.'
        ''
        'Confira a conquista para acompanhar quais animais ainda faltam cruzar.'
        ''
        'Objetivo: ganhar a conquista De dois em dois.'
    ) }
    @{ t = 'Dieta balanceada'; id = 'Desafios > Dieta balanceada'; conquista = 'minecraft:husbandry/balanced_diet'; sacola = 'lendaria'; depois = 'Dois a dois'; d = @(
        'Experimente todas as comidas que existem no Minecraft, inclusive aquelas que fazem mal ao personagem.'
        ''
        'Tenha cuidado especial na hora de comer a &cBatata Venenosa&r e o &cOlho de Aranha&r.'
        ''
        'Objetivo: ganhar a conquista Uma dieta equilibrada.'
    ) }
    @{ t = 'Totem da imortalidade'; id = 'Colecionador > Totem'; marco = $true; item = 'minecraft:totem_of_undying'; depois = 'Catálogo de itens'; sub = 'Segunda chance'; d = @(
        'O &etotem da imortalidade&r evita sua morte uma única vez, desde que você o segure na mão.'
        ''
        'Ele é obtido ao derrotar &eevocadores&r, que aparecem nas mansões dos exploradores e durante invasões.'
        ''
        'Objetivo: 1 totem da imortalidade.'
    ) }
    @{ t = 'Tridente'; id = 'Colecionador > Tridente'; opcional = $true; item = 'minecraft:trident'; depois = 'Totem da imortalidade'; d = @(
        'Os &eafogados&r que carregam um &etridente&r têm chance de soltar a arma quando são derrotados.'
        ''
        'Procure esses inimigos nadando nos rios e no mar, especialmente durante a noite.'
        ''
        'Objetivo: 1 tridente.'
    ) }
    @{ t = 'Cabeça de dragão'; id = 'Colecionador > Cabeça de dragão'; opcional = $true; item = 'minecraft:dragon_head'; depois = 'Tridente'; d = @(
        'Você encontra a &ecabeça de dragão&r presa na frente, na proa, dos navios das cidades do End.'
        ''
        'Para coletar o troféu, basta quebrá-la usando uma picareta ou qualquer ferramenta que você tiver à mão.'
        ''
        'Objetivo: 1 cabeça de dragão.'
    ) }
    @{ t = 'Hora da aventura'; id = 'Desafios > Hora da aventura'; opcional = $true; conquista = 'minecraft:adventure/adventuring_time'; sacola = 'lendaria'; depois = 'Hora do desafio'; d = @(
        'Explore o mapa e pise em todos os biomas que existem no mundo normal do Minecraft.'
        ''
        'Use a &eBússola da Natureza&r para localizar com facilidade cada bioma que você ainda precisa visitar.'
        ''
        'Objetivo: ganhar a conquista Hora de aventura.'
    ) }
    @{ t = 'Monstros caçados'; id = 'Desafios > Monstros caçados'; conquista = 'minecraft:adventure/kill_all_mobs'; sacola = 'lendaria'; depois = 'Duelo de atiradores'; d = @(
        'Derrote pelo menos um exemplar de cada tipo de monstro existente no Minecraft.'
        ''
        'Para ver quem falta, abra os &eProgressos&r com a tecla &eL&r e procure a conquista Sem piedade.'
        ''
        'Objetivo: ganhar a conquista Sem piedade.'
    ) }
    @{ t = 'Aliança incômoda'; id = 'Desafios > Aliança incômoda'; opcional = $true; conquista = 'minecraft:nether/uneasy_alliance'; sacola = 'lendaria'; depois = 'Monstros caçados'; d = @(
        'Leve um &eGhast&r vivo do Nether até o mundo normal e só o derrote depois de chegar lá.'
        ''
        'Você pode prendê-lo com um &elaço&r ou colocar em um &ebarco&r para atravessar o portal.'
        ''
        'Objetivo: ganhar a conquista Falsa aliança.'
    ) }
    @{ t = 'Sinalizador'; id = 'Colecionador > Sinalizador'; marco = $true; item = 'minecraft:beacon'; depois = 'Totem da imortalidade'; sub = 'Efeitos para todos'; d = @(
        'Para fazer o &esinalizador&r, você precisa de vidro, obsidiana e uma &eestrela do Nether&r, que cai do &eWither&r ao morrer (veja o capítulo &aChefes e abismo&r).'
        ''
        'Aperte &eR&r no item para ver a receita. Colocado em uma pirâmide de blocos de ferro, ouro, esmeralda ou diamante, ele dá efeitos bons por perto.'
        ''
        'Objetivo: 1 sinalizador.'
    ) }
    @{ t = 'Sinalizador completo'; id = 'Desafios > Sinalizador completo'; conquista = 'minecraft:nether/create_full_beacon'; sacola = 'lendaria'; depois = 'Sinalizador'; d = @(
        'Construa a base máxima para o seu &esinalizador&r montando uma pirâmide completa com 4 andares.'
        ''
        'A estrutura inteira consome 164 blocos de minério antes de você colocar o sinalizador no topo.'
        ''
        'Objetivo: ganhar a conquista E houve luz!.'
    ) }
    @{ t = 'Fábrica de precisão'; id = 'Desafios > Fábrica de precisão'; opcional = $true; item = 'create:precision_mechanism'; motivoQ = 'so da com automacao'; q = 64; sacola = 'lendaria'; depois = 'Hora do desafio'; d = @(
        'Construa uma linha automatizada do Create para produzir &eMecanismos de Precisão&r sozinha, pois fazer tudo à mão leva horas.'
        ''
        'Use a tecla &eW&r no item para abrir o Ponder e ver como funciona a montagem.'
        ''
        'Objetivo: 64 Mecanismos de Precisão.'
    ) }
    @{ t = 'Como chegamos aqui'; id = 'Desafios > Como chegamos aqui'; marco = $true; conquista = 'minecraft:nether/all_effects'; sacola = 'lendaria'; depois = 'Sinalizador completo'; sub = 'Desafio supremo'; d = @(
        'Ative todos os efeitos do Minecraft no seu personagem ao mesmo tempo.'
        ''
        'Este é o desafio mais difícil do jogo, então planeje com calma o uso de poções, &esinalizador&r e bichos.'
        ''
        'Objetivo: ganhar a conquista A que ponto chegamos?.'
    ) }
) }
