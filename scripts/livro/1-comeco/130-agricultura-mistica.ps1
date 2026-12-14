@{ t = 'Agricultura mística'; g = 'Começo'; icone = 'mysticalagriculture:inferium_essence'; sub = 'Mystical Agriculture: plantar minério'; m = @(
    @{ t = 'Minério que se planta'; marco = $true; sub = 'Comece por aqui'; d = @(
        'O &eMystical Agriculture&r faz &esementes de recursos&r: ferro, carvão, diamante e até bichos. Elas crescem como trigo e dão o recurso de volta.'
        ''
        'Tudo começa com a &eEssência de Inferium&r. Procure o &eMinério de Inferium&r nas cavernas (de Y -32 a 64) ou mate bichos: eles também soltam essência.'
        ''
        'Aperte &eU&r em uma essência, no JEI, para ver para que ela serve.'
        ''
        'Objetivo: 16 Essências de Inferium.'
    ); item = 'mysticalagriculture:inferium_essence'; q = 16; p = 'mysticalagriculture:inferium_essence'; n = 16 }
    @{ t = 'Livro da agricultura'; depois = 'Minério que se planta'; opcional = $true; sub = 'Tutorial do mod'; d = @(
        'O &eguia do Mystical Agriculture&r mostra as sementes, as essências, as máquinas e como subir de nível.'
        ''
        'Pegue o seu como prêmio desta missão e clique com o botão direito para abrir.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'patchouli:guide_book'; livro = 'mysticalagriculture:guide' }
    @{ t = 'Prosperidade'; depois = 'Minério que se planta'; d = @(
        'O &eMinério de Prosperidade&r fica fundo, de Y -60 a 24. Ele solta &eFragmentos de Prosperidade&r.'
        ''
        'Na mesa de trabalho, 4 fragmentos em cruz em volta de uma semente de trigo fazem a &eBase de Semente de Prosperidade&r, o corpo de toda semente de recurso.'
        ''
        'Objetivo: 8 Fragmentos de Prosperidade.'
    ); item = 'mysticalagriculture:prosperity_shard'; q = 8 }
    @{ t = 'Cristal de infusão'; depois = 'Prosperidade'; marco = $true; sub = 'Subir de nível'; d = @(
        'O &eCristal de Infusão&r faz a essência subir de nível. Aperte &eR&r nele, no JEI, para ver a receita (leva fragmentos, essências e um diamante).'
        ''
        'Para subir: na mesa de trabalho, ponha &e4 essências do mesmo nível&r em cruz (cima, baixo e lados) e o cristal no meio. Sai 1 essência do nível seguinte.'
        ''
        'Os níveis: &eInferium&r, &ePrudentium&r, &eTertium&r, &eImperium&r e &eSupremium&r.'
        ''
        'O cristal comum gasta com o uso. O &eCristal de Infusão Mestre&r, mais tarde, tem durabilidade infinita.'
        ''
        'Objetivo: fazer 1 Cristal de Infusão.'
    ); item = 'mysticalagriculture:infusion_crystal' }
    @{ t = 'Altar de infusão'; depois = 'Cristal de infusão'; marco = $true; sub = 'Onde as sementes nascem'; d = @(
        'O &eAltar de Infusão&r é o centro de uma estrutura com &e8 Pedestais de Infusão&r em volta. Aperte &eR&r no altar para ver a receita (pedra, lã vermelha e ouro).'
        ''
        'Ponha o altar no chão: o jogo mostra onde vão os pedestais. Você ganha 8 pedestais de prêmio.'
        ''
        'Ponha o item principal da receita no altar e os ingredientes nos pedestais.'
        ''
        'Objetivo: fazer 1 Altar de Infusão.'
    ); item = 'mysticalagriculture:infusion_altar'; p = 'mysticalagriculture:infusion_pedestal'; n = 8 }
    @{ t = 'Varinha'; depois = 'Altar de infusão'; d = @(
        'A &eVarinha&r liga o altar: com a receita montada, clique com o botão direito no altar. Um sinal de redstone também liga.'
        ''
        'Receita: um graveto, uma pedra e uma Essência de Inferium (aperte &eR&r no item).'
        ''
        'Objetivo: fazer 1 Varinha.'
    ); item = 'mysticalagriculture:wand' }
    @{ t = 'Primeira semente'; depois = 'Varinha'; marco = $true; sub = 'A primeira colheita'; d = @(
        'Comece pela &eSemente de Inferium&r: 8 Essências de Inferium em volta de 1 semente de trigo, na mesa de trabalho. Ela dá mais essência.'
        ''
        'Para uma semente de recurso (ferro, carvão), aperte &eR&r na semente, no JEI. A receita na mesa leva a Base de Semente de Prosperidade no meio, o material e a essência em volta.'
        ''
        'Plante em terra arada e espere crescer. Colha a planta pronta e a essência do recurso cai.'
        ''
        'Colheu a primeira? Clique em &aConcluir&r.'
    ) }
    @{ t = 'Prudentium'; depois = 'Cristal de infusão'; d = @(
        'O segundo nível de essência. Receita: 4 Essências de Inferium em cruz e um Cristal de Infusão no meio, na mesa de trabalho.'
        ''
        'Sementes melhores pedem essência de nível mais alto. Aperte &eU&r na essência para ver quais.'
        ''
        'Objetivo: 8 Essências de Prudentium.'
    ); item = 'mysticalagriculture:prudentium_essence'; q = 8 }
    @{ t = 'Tertium'; depois = 'Prudentium'; d = @(
        'O terceiro nível. Receita: 4 Essências de Prudentium em cruz e o cristal no meio.'
        ''
        'Objetivo: 8 Essências de Tertium.'
    ); item = 'mysticalagriculture:tertium_essence'; q = 8 }
    @{ t = 'Imperium'; depois = 'Tertium'; d = @(
        'O quarto nível. Receita: 4 Essências de Tertium em cruz e o cristal no meio.'
        ''
        'Objetivo: 8 Essências de Imperium.'
    ); item = 'mysticalagriculture:imperium_essence'; q = 8 }
    @{ t = 'Supremium'; depois = 'Imperium'; marco = $true; d = @(
        'O nível mais alto comum. Receita: 4 Essências de Imperium em cruz e o cristal no meio.'
        ''
        'Com essência de Supremium você faz o &eCristal de Infusão Mestre&r (aperte &eR&r nele). Ele nunca gasta.'
        ''
        'Objetivo: 8 Essências de Supremium.'
    ); item = 'mysticalagriculture:supremium_essence'; q = 8; p = 'mysticalagriculture:master_infusion_crystal' }
    @{ t = 'Terra mística'; depois = 'Prudentium'; d = @(
        'A &eTerra Arada de Inferium&r rende mais. Para fazer, clique com uma Essência de Inferium em uma terra arada, ou junte as duas na mesa de trabalho.'
        ''
        'Plantas na terra arada têm chance de soltar uma segunda semente. A terra do mesmo nível da semente rende ainda mais.'
        ''
        'Objetivo: 4 Terras Aradas de Inferium.'
    ); item = 'mysticalagriculture:inferium_farmland'; q = 4 }
    @{ t = 'Acelerador'; depois = 'Terra mística'; d = @(
        'O &eAcelerador de Crescimento&r faz a planta crescer mais rápido. Ponha ele &eembaixo da terra arada&r, dentro do alcance.'
        ''
        'Dá para empilhar vários. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Acelerador de Crescimento de Inferium.'
    ); item = 'mysticalagriculture:inferium_growth_accelerator' }
    @{ t = 'Fertilizante místico'; depois = 'Terra mística'; opcional = $true; d = @(
        'O &eFertilizante Místico&r faz uma planta crescer na hora, até as sementes de recurso. Use com clique direito na planta.'
        ''
        'Receita: farinha de osso, Essência de Inferium e um diamante. Sai 4 de cada vez.'
        ''
        'Objetivo: 4 Fertilizantes Místicos.'
    ); item = 'mysticalagriculture:mystical_fertilizer'; q = 4 }
    @{ t = 'Ferramentas de essência'; depois = 'Prudentium'; d = @(
        'A &eFoice&r colhe uma área grande de plantas de uma vez. Quanto maior o nível, maior a área.'
        ''
        'A Foice de Inferium se faz a partir de uma Foice de Diamante, mais Gemas e Lingotes de Inferium (aperte &eR&r no item).'
        ''
        'Objetivo: fazer 1 Foice de Inferium.'
    ); item = 'mysticalagriculture:inferium_sickle' }
    @{ t = 'Mesa de melhorias'; depois = 'Ferramentas de essência'; opcional = $true; d = @(
        'Na &eMesa de Modificações&r você põe &eaumentos&r nas ferramentas e armaduras de essência. Cada ferramenta tem 1 espaço.'
        ''
        'Receita: pedra e Pó de Soulium (aperte &eR&r no item).'
        ''
        'Objetivo: fazer 1 Mesa de Modificações.'
    ); item = 'mysticalagriculture:tinkering_table' }
    @{ t = 'Sementes de bichos'; depois = 'Primeira semente'; sub = 'Almas'; d = @(
        'Sementes de bichos (vaca, zumbi, blaze) pedem &ealmas&r. Mate o bicho com a &eAdaga de Soulium&r tendo um &eFrasco de Almas&r no inventário.'
        ''
        'O soulium vem do &eMinério de Soulium&r, que nasce dentro da &ePedra da Alma&r no Nether. Fundir o minério dá Pó de Soulium.'
        ''
        'Aperte &eR&r no frasco e na adaga, no JEI, para ver as receitas.'
        ''
        'Objetivo: fazer 1 Frasco de Almas.'
    ); item = 'mysticalagriculture:soul_jar'; p = 'mysticalagriculture:soulium_dagger' }
    @{ t = 'Fábrica de essência'; depois = 'Primeira semente'; opcional = $true; d = @(
        'A &eColheitadeira&r colhe as plantas prontas em volta e planta de novo sozinha. Ela funciona com &ecombustível sólido&r (carvão, por exemplo), não com energia.'
        ''
        'O &eReprocessador de Sementes&r transforma semente sobrando em essência. Também usa combustível sólido.'
        ''
        'Os dois levam uma Estrutura de Máquina na receita (aperte &eR&r no item).'
        ''
        'Objetivo: fazer 1 Colheitadeira.'
    ); item = 'mysticalagriculture:harvester' }
    @{ t = 'Supremium desperto'; depois = 'Supremium'; opcional = $true; marco = $true; sub = 'O fim do mod'; d = @(
        'O &eSupremium Desperto&r é o material mais forte do mod. Ele sai do &eAltar do Despertar&r: um altar, 4 pedestais do despertar e 4 receptáculos de essência em volta.'
        ''
        'Receita: um Bloco de Supremium e 4 &ePó Cognitivo&r. O pó cai ao matar o Wither ou o Dragão do End com uma arma de essência encantada com Iluminação Mística.'
        ''
        'Aperte &eR&r no Bloco de Supremium Desperto para ver tudo o que a receita pede. Desfazer o bloco dá 9 essências.'
        ''
        'Objetivo: fazer 1 Essência de Supremium Desperto.'
    ); item = 'mysticalagriculture:awakened_supremium_essence' }
) }
