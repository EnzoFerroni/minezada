@{ t = 'Desafios'; g = 'Aventura'; icone = 'minecraft:nether_star'; sub = 'Para quem quer suar'; m = @(
    @{ t = 'Hora do desafio'; marco = $true; sub = 'Tudo aqui é opcional'; p = 'minecraft:golden_apple'; n = 2; d = @(
        'Estas missões são difíceis de propósito. Nenhuma trava o resto do livro.'
        ''
        'Cada uma dá uma &6sacola lendária&r de Aventura. Faça com os amigos: o progresso é do time.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Monstros caçados'; depois = 'Hora do desafio'; opcional = $true; sacola = 'lendaria'; d = @(
        'Mate pelo menos um de cada monstro do Minecraft. A conquista mostra quais faltam: abra os &eProgressos&r (tecla &eL&r) e procure "Sem piedade".'
        ''
        'Objetivo: ganhar a conquista Sem piedade.'
    ); conquista = 'minecraft:adventure/kill_all_mobs' }
    @{ t = 'Dois a dois'; depois = 'Hora do desafio'; opcional = $true; sacola = 'lendaria'; d = @(
        'Faça filhotes de todos os bichos do Minecraft que podem cruzar. A conquista mostra os que faltam.'
        ''
        'Objetivo: ganhar a conquista De dois em dois.'
    ); conquista = 'minecraft:husbandry/bred_all_animals' }
    @{ t = 'Hora da aventura'; depois = 'Hora do desafio'; opcional = $true; sacola = 'lendaria'; d = @(
        'Pise em todos os biomas do mundo normal do Minecraft. A &eBússola da Natureza&r ajuda a achar cada um.'
        ''
        'Objetivo: ganhar a conquista Hora de aventura.'
    ); conquista = 'minecraft:adventure/adventuring_time' }
    @{ t = 'Dieta balanceada'; depois = 'Hora do desafio'; opcional = $true; sacola = 'lendaria'; d = @(
        'Coma todas as comidas do Minecraft, até as ruins. Cuidado com a &cBatata Venenosa&r e o &cOlho de Aranha&r.'
        ''
        'Objetivo: ganhar a conquista Uma dieta equilibrada.'
    ); conquista = 'minecraft:husbandry/balanced_diet' }
    @{ t = 'Sinalizador completo'; depois = 'Hora do desafio'; opcional = $true; sacola = 'lendaria'; d = @(
        'Monte um &esinalizador&r em cima de uma pirâmide completa de 4 andares. São 164 blocos de minério.'
        ''
        'Objetivo: ganhar a conquista E houve luz!.'
    ); conquista = 'minecraft:nether/create_full_beacon' }
    @{ t = 'Aliança incômoda'; depois = 'Hora do desafio'; opcional = $true; sacola = 'lendaria'; d = @(
        'Traga um &eGhast&r vivo do Nether para o mundo normal e mate ele lá. Prenda com laço ou barco e passe pelo portal.'
        ''
        'Objetivo: ganhar a conquista Falsa aliança.'
    ); conquista = 'minecraft:nether/uneasy_alliance' }
    @{ t = 'Duelo de atiradores'; depois = 'Hora do desafio'; opcional = $true; sacola = 'lendaria'; d = @(
        'Mate um esqueleto com uma flecha de pelo menos 50 blocos de distância.'
        ''
        'Objetivo: ganhar a conquista Duelo de atiradores.'
    ); conquista = 'minecraft:adventure/sniper_duel' }
    @{ t = 'Catálogo completo'; depois = 'Hora do desafio'; opcional = $true; sacola = 'lendaria'; d = @(
        'Dome um gato de cada tipo. Gatos aparecem nas vilas e nas cabanas de bruxa.'
        ''
        'Objetivo: ganhar a conquista Um gatálogo completo.'
    ); conquista = 'minecraft:husbandry/complete_catalogue' }
    @{ t = 'Como chegamos aqui'; depois = 'Hora do desafio'; opcional = $true; sacola = 'lendaria'; d = @(
        'Tenha todos os efeitos do Minecraft ao mesmo tempo. É o desafio mais difícil do jogo: planeje poções, sinalizador e bichos.'
        ''
        'Objetivo: ganhar a conquista A que ponto chegamos?.'
    ); conquista = 'minecraft:nether/all_effects' }
    @{ t = 'Fábrica de precisão'; depois = 'Hora do desafio'; opcional = $true; sacola = 'lendaria'; q = 64; motivoQ = 'so da com automacao'; d = @(
        'Faça uma linha do Create que monte &eMecanismos de Precisão&r sozinha. Na mão, isso leva horas.'
        ''
        'Veja a montagem com &eW&r no item (Ponder).'
        ''
        'Objetivo: ter 64 Mecanismos de Precisão.'
    ); item = 'create:precision_mechanism' }
) }
