@{ t = 'Bichos em bloco'; g = 'Era do Ferro'; era = 2; icone = 'minecraft:hopper'; sub = 'Aldeões, capturas e fazendas em um bloco'; m = @(
    @{ t = 'Fazenda sem bagunça'; id = 'Bichos em um bloco > Fazenda sem bagunça'; marco = $true; mod = @('easy-villagers', 'easy-mob-farm'); depois = ''; sub = 'Leia antes'; d = @(
        'Fazendas de bicho normais precisam de muito espaço e deixam o servidor lento.'
        ''
        'Aqui o bicho fica &edentro de um bloco&r: o aldeão vira item, o golem de ferro vira uma fazenda e os outros bichos viram cartões.'
        ''
        'Em qualquer item, &eR&r mostra a receita e &eU&r mostra para que ele serve.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:emerald'; n = 4 }
    @{ t = 'Aldeão no bolso'; id = 'Bichos em um bloco > Aldeão no bolso'; marco = $true; item = 'easy_villagers:villager'; depois = 'Fazenda sem bagunça'; sub = 'Easy Villagers'; d = @(
        'Agache (&eShift&r) e clique com o botão direito em um &ealdeão&r para pegar ele como item.'
        ''
        'Se não funcionar, veja a tecla &ePegar&r em &eOpções > Controles > Easy Villagers&r.'
        ''
        'Para soltar, clique com o botão direito no chão.'
        ''
        'Objetivo: pegar um aldeão.'
    ); p = 'minecraft:glass_pane'; n = 8 }
    @{ t = 'Troca segura'; id = 'Bichos em um bloco > Troca segura'; item = 'easy_villagers:trader'; depois = 'Aldeão no bolso'; d = @(
        'O bloco &eComerciante&r guarda o aldeão para você trocar com ele a qualquer hora, sem o aldeão andar por aí.'
        ''
        'Receita: 5 painéis de vidro, 3 lingotes de ferro e 1 pó de redstone. Aperte &eR&r no item para ver como montar.'
        ''
        'Objetivo: fazer o Comerciante.'
    ) }
    @{ t = 'Horta com aldeão'; id = 'Bichos em um bloco > Horta com aldeão'; opcional = $true; item = 'easy_villagers:farmer'; depois = 'Aldeão no bolso'; d = @(
        'O &eFazendeiro&r é um bloco em que um aldeão cuida de uma plantação. Ele usa sementes.'
        ''
        'Receita: painéis de vidro, ferro, terra e um balde de água. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer o Fazendeiro.'
    ) }
    @{ t = 'Mais aldeões'; id = 'Bichos em um bloco > Mais aldeões'; opcional = $true; item = 'easy_villagers:breeder'; depois = 'Aldeão no bolso'; d = @(
        'O &eCriador&r faz bebês aldeões. Ele tem um espaço de &eAlimentos&r para pôr comida. A &eIncubadora&r faz o bebê crescer.'
        ''
        'Receita do Criador: painéis de vidro, ferro, uma cama e uma tábua. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer o Criador.'
    ) }
    @{ t = 'Golem em uma caixa'; id = 'Bichos em um bloco > Golem em uma caixa'; marco = $true; item = 'easy_villagers:iron_farm'; depois = 'Aldeão no bolso'; sub = 'Ferro sem fim'; d = @(
        'A &eFazenda de Ferro&r é um bloco que faz o trabalho de uma fazenda de golem de ferro: ela solta os mesmos drops do golem.'
        ''
        'Receita: painéis de vidro, ferro, pedra e um balde de lava. Ponha um funil e um baú embaixo para juntar o ferro.'
        ''
        'Objetivo: fazer a Fazenda de Ferro.'
    ); p = 'minecraft:hopper' }
    @{ t = 'Rede de captura'; id = 'Bichos em um bloco > Rede de captura'; item = 'easy_mob_farm:enduring_capture_net'; depois = 'Fazenda sem bagunça'; sub = 'Easy Mob Farm'; d = @(
        'A &eRede de Captura Duradoura&r guarda um bicho em um &eCartão de Captura de Mob&r ao clicar nele. Passe o mouse no cartão no inventário para ver o nome.'
        ''
        'Receita: uma guia (lead), um fio e uma pena. Há redes melhores: &eJaula de Contenção de Ferro&r, &eCristal de Ligação Místico&r e &eCorrente de Ligação do Vazio&r (aperte &eU&r no JEI).'
        ''
        'Objetivo: fazer a Rede de Captura Duradoura.'
    ) }
    @{ t = 'Ferramenta de captura'; id = 'Bichos em um bloco > Ferramenta de captura'; marco = $true; opcional = $true; item = 'mobcapturingtool:mob_capturing_tool'; depois = 'Fazenda sem bagunça'; sub = 'Mob Capturing Tool'; d = @(
        'Clique em um bicho com a &eMob Capturing Tool&r para guardar ele dentro. Para soltar, clique em um bloco.'
        ''
        'Alguns tipos de bicho não podem ser capturados. Quando for o caso, a dica do item avisa.'
        ''
        'Receita: 6 couros, 2 vidros e 1 diamante. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer a Mob Capturing Tool.'
    ); p = 'minecraft:ender_pearl'; n = 1 }
    @{ t = 'Fazenda de bicho'; id = 'Bichos em um bloco > Fazenda de bicho'; marco = $true; item = 'easy_mob_farm:animal_plains_farm'; depois = 'Rede de captura'; sub = 'Drops sem bicho solto'; d = @(
        'Faça o &eModelo de Fazenda de Mobs (Nível 0)&r (6 lingotes de cobre, 1 vidro e 1 funil) e junte na mesa com ovo, grama, trigo, sementes de trigo, uma flor, terra e uma pena.'
        ''
        'Coloque no chão, abra com o botão direito e ponha o cartão no espaço do bicho. Há outros tipos no JEI.'
        ''
        'Objetivo: fazer a Fazenda de Animais de Planície.'
    ); p = 'minecraft:experience_bottle'; n = 8 }
    @{ t = 'Fazenda de monstros'; id = 'Bichos em um bloco > Fazenda de monstros'; item = 'easy_mob_farm:monster_plains_cave_farm'; depois = 'Fazenda de bicho'; d = @(
        'A &eFazenda de Caverna de Monstros da Planície&r é feita com o mesmo modelo de nível 0, mais líquen brilhante, teia, ouro, argila e pedra.'
        ''
        'Aperte &eR&r no item para ver a receita e &eU&r nos itens da fazenda para ver os drops.'
        ''
        'Objetivo: fazer a Fazenda de Caverna de Monstros da Planície.'
    ) }
    @{ t = 'Melhorias da fazenda'; id = 'Bichos em um bloco > Melhorias da fazenda'; opcional = $true; item = 'easy_mob_farm:experience_enhancement'; depois = 'Fazenda de bicho'; d = @(
        'As melhorias vão no espaço de &eMelhoria&r da fazenda. O &eAprimoramento de Experiência&r faz a fazenda coletar orbes de experiência como frascos.'
        ''
        'Receita: 4 lápis-lazúli e 1 quartzo. A dica do item mostra a chance e o mínimo de experiência que o bicho precisa dar.'
        ''
        'Objetivo: fazer o Aprimoramento de Experiência.'
    ) }
    @{ t = 'Troca automática'; id = 'Bichos em um bloco > Troca automática'; opcional = $true; item = 'easy_villagers:auto_trader'; depois = 'Troca segura'; d = @(
        'O &eComerciante Automático&r faz a troca sozinho. Ele tem uma tela com &eItens de Entrada&r e &eItens de Saída&r.'
        ''
        'A receita leva 1 lingote de netherite, além de painéis de vidro, ferro e redstone. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer o Comerciante Automático.'
    ) }
) }
