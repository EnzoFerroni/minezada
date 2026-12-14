@{ t = 'Dimensões'; g = 'Dimensões'; icone = 'minecraft:ender_eye'; sub = 'Outros mundos para visitar'; m = @(
    @{ t = 'Além do mundo normal'; marco = $true; sub = 'Comece por aqui'; d = @(
        'Além do Nether e do End, o pack tem outros &emundos&r, cada um com bichos, minérios, chefes e itens que só existem nele.'
        ''
        'Este capítulo mostra &ecomo entrar&r em cada um. O passo a passo de cada mundo fica no capítulo dele, neste mesmo grupo.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Antes de viajar'; depois = 'Além do mundo normal'; d = @(
        'Outro mundo é outro perigo. Leve &ecomida&r, uma arma boa, uma armadura e blocos para tampar buracos ou fugir.'
        ''
        '&cNão durma em cama no Nether nem no End:&r ela explode.'
        ''
        '&7Se morrer, os seus itens ficam no chão onde você caiu. Volte rápido para pegar, porque eles somem depois de 5 minutos.&r'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Obsidiana'; depois = 'Antes de viajar'; d = @(
        'A moldura do portal do Nether é feita de &eobsidiana&r: 4 blocos de largura e 5 de altura, com os 4 cantos vazios.'
        ''
        'Obsidiana nasce quando água cai em uma fonte de lava parada. Só quebra com picareta de &ediamante&r (ou netherite).'
        ''
        'Objetivo: 10 obsidianas.'
    ); item = 'minecraft:obsidian'; q = 10 }
    @{ t = 'Isqueiro'; depois = 'Obsidiana'; d = @(
        'O &eisqueiro&r acende o portal: aperte o botão direito na obsidiana de baixo da moldura.'
        ''
        'Aperte &eR&r no item no JEI para ver como faz.'
        ''
        'Objetivo: fazer um isqueiro.'
    ); item = 'minecraft:flint_and_steel' }
    @{ t = 'Nether'; depois = 'Isqueiro'; marco = $true; sub = 'O mundo de fogo'; d = @(
        'Monte a moldura, use o isqueiro nela e entre no portal roxo.'
        ''
        'Lá tem &aouro, quartzo e restos antigos&r (para fazer netherite). &cCuidado:&r lava e ghasts matam rápido. Ande devagar e leve blocos para se proteger.'
        ''
        'Objetivo: entrar no Nether.'
    ); dim = 'minecraft:the_nether' }
    @{ t = 'Fortaleza do Nether'; depois = 'Nether'; d = @(
        'As &efortalezas&r são construções de tijolo escuro do Nether. Nelas moram os &eblazes&r, que dão as varetas de blaze para o próximo passo.'
        ''
        'Objetivo: achar uma fortaleza do Nether.'
    ); estrutura = 'minecraft:fortress' }
    @{ t = 'Olhos de ender'; depois = 'Fortaleza do Nether'; d = @(
        'O &eolho de ender&r aponta o caminho para o portal do End. Aperte &eR&r no item no JEI para ver o que ele leva.'
        ''
        'O portal usa até 12 olhos. Leve alguns a mais, porque cada um jogado pode quebrar.'
        ''
        'Objetivo: 12 olhos de ender.'
    ); item = 'minecraft:ender_eye'; q = 12 }
    @{ t = 'Fortaleza do End'; depois = 'Olhos de ender'; d = @(
        'Jogue um olho de ender para cima (botão direito). Ele voa na direção da &efortaleza&r. Ande atrás dele e jogue de novo.'
        ''
        'Quando o olho afundar no chão, cave ali. O portal fica em uma sala lá embaixo.'
        ''
        'Objetivo: achar a fortaleza do End.'
    ); estrutura = 'minecraft:stronghold' }
    @{ t = 'End'; depois = 'Fortaleza do End'; marco = $true; sub = 'O fim do jogo normal'; d = @(
        'Coloque um olho de ender em cada moldura vazia do portal (botão direito) e pule dentro.'
        ''
        '&cCuidado:&r o End tem ilhas soltas sobre o vazio. Leve muitos blocos, arco, flechas e poções.'
        ''
        'Objetivo: entrar no End.'
    ); dim = 'minecraft:the_end' }
    @{ t = 'Dragão do End'; depois = 'End'; forma = 'diamond'; d = @(
        'O &edragão&r tem cristais nas torres que curam a vida dele. Destrua os cristais primeiro, com flechas.'
        ''
        'Depois bata nele quando descer para o portal.'
        ''
        'Objetivo: derrotar o dragão do End.'
    ); mata = 'minecraft:ender_dragon' }
    @{ t = 'Mundos do pack'; depois = 'Antes de viajar'; marco = $true; sub = 'Cada um com o seu capítulo'; d = @(
        'O pack tem cinco mundos além dos do jogo normal: &eAether&r (o céu), &eTwilight Forest&r (a floresta do crepúsculo), &eUndergarden&r (o mundo de baixo), &eOtherside&r (as profundezas escuras) e &eEspaço&r (a Lua).'
        ''
        'Faça na ordem que quiser. Cada um explica o que fazer nele no capítulo dele.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Aether'; depois = 'Mundos do pack'; sub = 'O céu'; d = @(
        'Faça uma moldura de &eglowstone&r no formato do portal do Nether e jogue um &ebalde de água&r dentro dela. O portal azul abre.'
        ''
        'Ilhas flutuantes, três masmorras e chefes. Veja o capítulo &aAether&r.'
        ''
        'Objetivo: entrar no Aether.'
    ); dim = 'aether:the_aether' }
    @{ t = 'Twilight Forest'; depois = 'Aether'; sub = 'A floresta do crepúsculo'; d = @(
        'Faça uma poça de água &e2x2&r, cerque com &eflores&r e jogue um &ediamante&r dentro (tecla &eQ&r).'
        ''
        'Uma floresta em eterno pôr do sol, cheia de chefes. Veja o capítulo &aTwilight Forest&r.'
        ''
        'Objetivo: entrar na Twilight Forest.'
    ); dim = 'twilightforest:twilight_forest' }
    @{ t = 'Undergarden'; depois = 'Twilight Forest'; sub = 'O mundo de baixo'; d = @(
        'Monte uma moldura de &etijolos de pedra&r (ou de deepslate) no formato do portal do Nether e use o &eCatalyst&r nela. Aperte &eR&r no Catalyst para ver o que ele leva.'
        ''
        'Escuro, perigoso e com metais novos. Veja o capítulo &aUndergarden&r.'
        ''
        'Objetivo: entrar no Undergarden.'
    ); dim = 'undergarden:undergarden' }
    @{ t = 'Cidade antiga'; depois = 'Undergarden'; d = @(
        'As &ecidades antigas&r ficam bem fundo, no deepslate. São escuras e silenciosas: ande agachado (&eShift&r) e evite fazer barulho.'
        ''
        '&cPerigo:&r o &eWarden&r mora lá e mata em poucos golpes. Só entre com boa armadura e saída pronta.'
        ''
        'Objetivo: achar uma cidade antiga.'
    ); estrutura = 'minecraft:ancient_city' }
    @{ t = 'Otherside'; depois = 'Cidade antiga'; sub = 'Deeper Darker'; d = @(
        'O portal do &eOtherside&r abre com o &eHeart of the Deep&r, que o Warden deixa cair quando morre. Aperte &eU&r no item no JEI para ver onde usar.'
        ''
        'Do outro lado fica um mundo escuro e silencioso, cheio de criaturas do sculk.'
        ''
        'Objetivo: entrar no Otherside.'
    ); dim = 'deeperdarker:otherside' }
    @{ t = 'Espaço'; depois = 'Otherside'; sub = 'Lua, planetas e foguetes'; d = @(
        'Com o &eAd Astra&r você monta foguetes na &eNasa Workbench&r e voa para a Lua e outros planetas.'
        ''
        'É o mundo mais demorado. Aperte &eR&r no foguete (Tier 1 Rocket) no JEI para ver o que ele leva. Veja o capítulo &aEspaço&r.'
        ''
        'Objetivo: chegar na Lua.'
    ); dim = 'ad_astra:moon' }
) }
