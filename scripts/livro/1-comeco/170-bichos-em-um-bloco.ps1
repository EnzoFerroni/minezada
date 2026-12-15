@{ t = 'Bichos em um bloco'; g = 'Começo'; icone = 'easy_villagers:iron_farm'; sub = 'Aldeões, golens e fazendas sem bicho solto'; m = @(
    @{ t = 'Fazenda sem bagunça'; marco = $true; sub = 'Leia antes'; mod = @('easy-villagers', 'easy-mob-farm'); d = @(
        'Fazendas de bicho normais precisam de muito espaço e deixam o servidor lento.'
        ''
        'Aqui o bicho fica &edentro de um bloco&r: o aldeão vira item e vai para blocos de trabalho, o golem de ferro vira uma fazenda em um bloco e os outros bichos viram cartões que rendem drops em uma máquina.'
        ''
        'Em qualquer item, &eR&r mostra a receita e &eU&r mostra para que ele serve.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'minecraft:emerald'; n = 4 }
    @{ t = 'Aldeão no bolso'; depois = 'Fazenda sem bagunça'; marco = $true; sub = 'Easy Villagers'; d = @(
        'Agache (&eShift&r) e clique com o botão direito em um &ealdeão&r para pegar ele como item.'
        ''
        'Se não funcionar, veja a tecla &ePegar&r em &eOpções > Controles > Easy Villagers&r.'
        ''
        'Para soltar, clique com o botão direito no chão.'
        ''
        'Objetivo: pegar um aldeão.'
    ); item = 'easy_villagers:villager'; p = 'minecraft:glass_pane'; n = 8 }
    @{ t = 'Troca segura'; depois = 'Aldeão no bolso'; d = @(
        'O bloco &eComerciante&r guarda o aldeão para você trocar com ele a qualquer hora, sem o aldeão andar por aí.'
        ''
        'Receita: 5 painéis de vidro, 3 lingotes de ferro e 1 pó de redstone. Aperte &eR&r no item para ver como montar.'
        ''
        'Objetivo: fazer o Comerciante.'
    ); item = 'easy_villagers:trader' }
    @{ t = 'Troca automática'; depois = 'Troca segura'; opcional = $true; d = @(
        'O &eComerciante Automático&r faz a troca sozinho. Ele tem uma tela com &eItens de Entrada&r e &eItens de Saída&r.'
        ''
        'A receita leva 1 lingote de netherite, além de painéis de vidro, ferro e redstone. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer o Comerciante Automático.'
    ); item = 'easy_villagers:auto_trader' }
    @{ t = 'Golem em uma caixa'; depois = 'Aldeão no bolso'; marco = $true; sub = 'Ferro sem fim'; d = @(
        'A &eFazenda de Ferro&r é um bloco que faz o trabalho de uma fazenda de golem de ferro: ela solta os mesmos drops do golem.'
        ''
        'Receita: painéis de vidro, ferro, pedra e um balde de lava. Ponha um funil e um baú embaixo para juntar o ferro.'
        ''
        'Objetivo: fazer a Fazenda de Ferro.'
    ); item = 'easy_villagers:iron_farm'; p = 'minecraft:hopper' }
    @{ t = 'Horta com aldeão'; depois = 'Aldeão no bolso'; opcional = $true; d = @(
        'O &eFazendeiro&r é um bloco em que um aldeão cuida de uma plantação. Ele usa sementes.'
        ''
        'Receita: painéis de vidro, ferro, terra e um balde de água. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer o Fazendeiro.'
    ); item = 'easy_villagers:farmer' }
    @{ t = 'Mais aldeões'; depois = 'Aldeão no bolso'; opcional = $true; d = @(
        'O &eCriador&r faz bebês aldeões. Ele tem um espaço de &eAlimentos&r para pôr comida. A &eIncubadora&r faz o bebê crescer.'
        ''
        'Receita do Criador: painéis de vidro, ferro, uma cama e uma tábua. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer o Criador.'
    ); item = 'easy_villagers:breeder' }
    @{ t = 'Ferramenta de captura'; depois = 'Fazenda sem bagunça'; marco = $true; sub = 'Mob Capturing Tool'; d = @(
        'Clique em um bicho com a &eMob Capturing Tool&r para guardar ele dentro. Para soltar, clique em um bloco.'
        ''
        'Alguns tipos de bicho não podem ser capturados. Quando for o caso, a dica do item avisa.'
        ''
        'Receita: 6 couros, 2 vidros e 1 diamante. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer a Mob Capturing Tool.'
    ); item = 'mobcapturingtool:mob_capturing_tool'; p = 'minecraft:ender_pearl'; n = 1 }
    @{ t = 'Rede de captura'; depois = 'Fazenda sem bagunça'; sub = 'Easy Mob Farm'; d = @(
        'A &eRede de Captura Duradoura&r guarda um bicho em um &eCartão de Captura de Mob&r para usar na fazenda.'
        ''
        'Receita: uma guia (lead), um fio e uma pena. Tem redes melhores: &eJaula de Contenção de Ferro&r, &eCristal de Ligação Místico&r e &eCorrente de Ligação do Vazio&r. Aperte &eU&r em cada uma no JEI para ver o uso.'
        ''
        'Objetivo: fazer a Rede de Captura Duradoura.'
    ); item = 'easy_mob_farm:enduring_capture_net' }
    @{ t = 'Primeiro bicho capturado'; depois = 'Rede de captura'; d = @(
        'Clique em um bicho com a rede. Ele vira um &eCartão de Captura de Mob&r no seu inventário.'
        ''
        'Passe o mouse no cartão para ver o nome do bicho.'
        ''
        'Capturou? Clique em &aConcluir&r.'
    ); mod = @('easy-mob-farm') }
    @{ t = 'Fazenda de bicho'; depois = 'Primeiro bicho capturado'; marco = $true; sub = 'Drops sem bicho solto'; d = @(
        'Primeiro faça o &eModelo de Fazenda de Mobs (Nível 0)&r: 6 lingotes de cobre, 1 vidro e 1 funil.'
        ''
        'Depois use o modelo na mesa de trabalho com os itens da fazenda. A &eFazenda de Animais de Planície&r leva ovo, grama, trigo, sementes de trigo, uma flor, terra e uma pena.'
        ''
        'Coloque o bloco no chão, abra com o botão direito e ponha o cartão no espaço do bicho. Cada fazenda tem seu tipo (deserto, selva, oceano, Nether...). Veja todas no JEI.'
        ''
        'Objetivo: fazer a Fazenda de Animais de Planície.'
    ); item = 'easy_mob_farm:animal_plains_farm'; p = 'minecraft:experience_bottle'; n = 8 }
    @{ t = 'Fazenda de monstros'; depois = 'Fazenda de bicho'; d = @(
        'A &eFazenda de Caverna de Monstros da Planície&r é feita com o mesmo modelo de nível 0, mais líquen brilhante, teia, ouro, argila e pedra.'
        ''
        'Aperte &eR&r no item para ver a receita e &eU&r nos itens da fazenda para ver os drops.'
        ''
        'Objetivo: fazer a Fazenda de Caverna de Monstros da Planície.'
    ); item = 'easy_mob_farm:monster_plains_cave_farm' }
    @{ t = 'Melhorias da fazenda'; depois = 'Fazenda de bicho'; opcional = $true; d = @(
        'As melhorias vão no espaço de &eMelhoria&r da fazenda. O &eAprimoramento de Experiência&r faz a fazenda coletar orbes de experiência como frascos.'
        ''
        'Receita: 4 lápis-lazúli e 1 quartzo. A dica do item mostra a chance e o mínimo de experiência que o bicho precisa dar.'
        ''
        'Objetivo: fazer o Aprimoramento de Experiência.'
    ); item = 'easy_mob_farm:experience_enhancement' }
    @{ t = 'Fichário de cartões'; depois = 'Primeiro bicho capturado'; opcional = $true; d = @(
        'O &eFichário de Cartões&r guarda seus cartões de captura em um item só.'
        ''
        'Receita: 6 couros, 2 fios e 1 livro. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer o Fichário de Cartões.'
    ); item = 'easy_mob_farm:card_binder' }
) }
