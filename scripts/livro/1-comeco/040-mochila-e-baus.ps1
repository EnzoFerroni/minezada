@{ t = 'Mochila e baús'; g = 'Começo'; era = 1; icone = 'sophisticatedbackpacks:backpack'; sub = 'Organize itens com mochilas e baús que crescem'; m = @(
    @{ t = 'Arrumar o inventário'; marco = $true; mod = @('mouse-tweaks', 'inventory-essentials'); depois = ''; sub = 'Mouse Tweaks e Inventory Essentials'; d = @(
        'Atalhos do mouse para organizar itens mais rápido:'
        '&eRoda do mouse&r passa um item entre baú e inventário; &esegurar botão direito e arrastar&r espalha por várias casas; &eShift + arrastar com botão esquerdo&r move vários de uma vez.'
        'Em &eControles&r, na categoria &eInventory Essentials&r, escolha teclas para ordenar, repor e despejar no baú.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:leather'; n = 4 }
    @{ t = 'Baú de ferro'; marco = $true; item = 'ironchest:iron_chest'; depois = 'Arrumar o inventário'; sub = 'Iron Chests'; d = @(
        'O &eIron Chests&r tem baús maiores: cobre, ferro, ouro, diamante, cristal e obsidiana.'
        'Cobre: 8 barras de cobre em volta do baú de madeira. Ferro: 4 barras de ferro e 4 vidros no de cobre.'
        'Melhorias (madeira para ferro: 8 barras de ferro e 1 tábua) evoluem um baú colocado sem esvaziar. Aperte &eR&r para ver receitas.'
        ''
        'Objetivo: 1 baú de ferro.'
    ); p = 'minecraft:gold_ingot'; n = 4 }
    @{ t = 'Mochila'; marco = $true; item = 'sophisticatedbackpacks:backpack'; depois = 'Arrumar o inventário'; sub = 'Sophisticated Backpacks'; d = @(
        'A &emochila&r é um baú portátil. Receita: 1 baú, 4 couros e 4 fios na mesa de trabalho.'
        'Equipe no espaço &eCostas&r (Curios) e abra pela tecla &eAbrir Mochila&r (em Controles) ou com o botão direito na mão.'
        '&eShift + botão direito&r no chão coloca como bloco; quebre para pegar com os itens dentro.'
        ''
        'Objetivo: 1 mochila.'
    ); p = 'minecraft:leather'; n = 8 }
    @{ t = 'Base de melhoria'; item = 'sophisticatedbackpacks:upgrade_base'; q = 2; depois = 'Mochila'; d = @(
        'Todo módulo da mochila usa a &eBase do Módulo&r: 4 fios, 4 barras de ferro e 1 couro.'
        'Abra a mochila e encaixe os módulos nas casas da &eesquerda&r. Cada um traz botões próprios para ajustar.'
        ''
        'Objetivo: 2 bases de melhoria.'
    ) }
    @{ t = 'Mesa na mochila'; id = 'Mochila e baús > Mesa de trabalho na mochila'; opcional = $true; item = 'sophisticatedbackpacks:crafting_upgrade'; depois = 'Base de melhoria'; d = @(
        'O &eMódulo de Bancada de Trabalho&r coloca uma mesa de trabalho dentro da mochila. Basta encaixar o módulo em uma das casas da &eesquerda&r.'
        'Receita: base do módulo, mesa de trabalho, baú e barras de ferro.'
        ''
        'Objetivo: 1 melhoria de mesa de trabalho.'
    ) }
    @{ t = 'Coletar sozinho'; item = 'sophisticatedbackpacks:pickup_upgrade'; depois = 'Base de melhoria'; sub = 'Melhoria de coleta'; d = @(
        'O &eMódulo de Coleta&r envia itens pegos do chão direto para a mochila, usando lista de filtro. Receita: base do módulo, êmbolo pegajoso, redstone e fios.'
        'Sua evolução, o &eMódulo de Ímã&r, puxa itens de longe, ótimo para minerar e caçar. Aperte &eR&r para ver receitas.'
        ''
        'Objetivo: 1 melhoria de coleta.'
    ) }
    @{ t = 'Compactar e descartar'; id = 'Mochila e baús > Compactar'; opcional = $true; item = 'sophisticatedbackpacks:compacting_upgrade'; depois = 'Base de melhoria'; d = @(
        'O &eMódulo de Compactação&r comprime itens em receitas 2x2 (4 viram 1; há versão avançada para 3x3). Receita: base do módulo, êmbolo, barras de ferro e redstone.'
        'Já o &eMódulo de Descarte&r apaga itens do filtro (terra, cascalho, pedra) com base, pérola do Ender, obsidiana e redstone. &cCuidado:&r o que ele apaga não volta.'
        ''
        'Objetivo: 1 melhoria de compactar.'
    ) }
    @{ t = 'Comer sozinho'; opcional = $true; item = 'sophisticatedbackpacks:feeding_upgrade'; depois = 'Base de melhoria'; d = @(
        'O &eMódulo de Alimentação&r alimenta você com a comida guardada na mochila, usando uma das casas de módulo da &eesquerda&r.'
        'Receita: base do módulo, maçã dourada, cenoura dourada e pérola do Ender. Aperte &eR&r no item para ver o resto.'
        ''
        'Objetivo: 1 melhoria de alimentação.'
    ) }
    @{ t = 'Mochila maior'; item = 'sophisticatedbackpacks:iron_backpack'; depois = 'Mochila'; d = @(
        'A mochila evolui (cobre, ferro, ouro, diamante e netherite) ganhando espaço e casas de módulo, sem perder os itens dentro.'
        'Use 8 barras ou diamantes em volta da anterior (ferro, ouro, diamante) e mesa de ferraria para netherite.'
        'Dica: o &eMódulo de Empilhamento&r guarda mais por pilha (base do módulo e 8 blocos de ferro).'
        ''
        'Objetivo: 1 mochila de ferro.'
    ); p = 'minecraft:gold_ingot'; n = 4 }
    @{ t = 'Baú que cresce'; marco = $true; item = 'sophisticatedstorage:chest'; depois = 'Arrumar o inventário'; sub = 'Sophisticated Storage'; d = @(
        'Os &ebaús e barris&r do Sophisticated Storage aceitam módulos como a mochila e sobem de nível: cobre, ferro, ouro, diamante e netherita.'
        'Clique com a &eAtualização de Nível Básico para Ferro&r (8 barras de ferro e 1 alavanca) no baú colocado para evoluir sem tirar itens.'
        'Um barril comum vira base com uma alavanca. Aperte &eR&r para ver receitas.'
        ''
        'Objetivo: 1 baú do Sophisticated Storage.'
    ); p = 'sophisticatedstorage:basic_to_iron_tier_upgrade' }
    @{ t = 'Barril limitado'; id = 'Mochila e baús > Barril de um item só'; opcional = $true; item = 'sophisticatedstorage:limited_barrel_1'; depois = 'Baú que cresce'; sub = 'Gaveta'; d = @(
        'O &eBarril Limitado&r funciona como gaveta: mostra na frente o que há dentro e guarda poucos tipos de item.'
        'Aperte &eR&r no barril para ver a receita e &eU&r para ver as outras versões disponíveis.'
        ''
        'Objetivo: 1 barril limitado.'
    ) }
    @{ t = 'Levar baú cheio'; id = 'Mochila e baús > Mudar o baú de lugar'; opcional = $true; item = 'sophisticatedstorage:packing_tape'; depois = 'Baú que cresce'; d = @(
        'A &eFita de Empacotamento&r (1 bola de gosma e 1 papel) leva um baú ou barril com os itens dentro e tem usos limitados (passe o mouse para ver).'
        'Outra opção é o &eCarry On&r: mãos vazias, &eShift&r e &ebotão direito&r no baú.'
        ''
        'Objetivo: 1 fita de empacotar.'
    ) }
    @{ t = 'Mochila de cobre'; item = 'sophisticatedbackpacks:copper_backpack'; depois = 'Mochila'; d = @(
        'A &eMochila de Cobre&r é o primeiro passo para aumentar o espaço da &eMochila&r básica sem perder os itens guardados.'
        ''
        'Ela também libera mais casas para encaixar módulos. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Mochila de Cobre.'
    ) }
    @{ t = 'Mochila de ouro'; item = 'sophisticatedbackpacks:gold_backpack'; depois = 'Mochila maior'; d = @(
        'A &eMochila de Ouro&r evolui a mochila de ferro, oferecendo mais espaço para guardar itens e mais casas de módulo.'
        ''
        'Os itens de dentro continuam salvos ao melhorar. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Mochila de Ouro.'
    ) }
    @{ t = 'Mochila de diamante'; item = 'sophisticatedbackpacks:diamond_backpack'; depois = 'Mochila de ouro'; d = @(
        'A &eMochila de Diamante&r amplia ainda mais o inventário portátil e as casas de módulo disponíveis.'
        ''
        'Ela é feita a partir da de ouro. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Mochila de Diamante.'
    ) }
    @{ t = 'Mochila de netherita'; opcional = $true; item = 'sophisticatedbackpacks:netherite_backpack'; depois = 'Mochila de diamante'; d = @(
        'A &eMochila de Netherita&r é o nível máximo da mochila, com ainda mais espaço interno e casas de módulo.'
        ''
        'É um projeto opcional para quando você já tiver recursos avançados. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Mochila de Netherita.'
    ) }
    @{ t = 'Ímã na mochila'; item = 'sophisticatedbackpacks:magnet_upgrade'; depois = 'Coletar sozinho'; d = @(
        'O &eMódulo de Ímã&r puxa itens caídos por perto direto para dentro da mochila.'
        ''
        'Sua evolução, o &eMódulo de Ímã Avançado&r, puxa de mais longe e tem mais opções de filtro. Aperte &eR&r nos itens para ver as receitas.'
        ''
        'Objetivo: 1 Módulo de Ímã.'
    ) }
    @{ t = 'Repor e guardar'; item = 'sophisticatedbackpacks:deposit_upgrade'; depois = 'Ímã na mochila'; d = @(
        'O &eMódulo de Depósito&r passa itens da mochila para o baú e o &eMódulo de Reabastecimento&r faz o contrário: agache (&eShift&r) e clique com o botão direito no baú. O &eMódulo de Reposição&r completa as pilhas do seu inventário.'
        ''
        'Cada um tem uma versão &eAvançado&r. Aperte &eR&r para ver as receitas.'
        ''
        'Objetivo: 1 Módulo de Depósito.'
    ) }
    @{ t = 'Filtro na mochila'; item = 'sophisticatedbackpacks:filter_upgrade'; depois = 'Repor e guardar'; d = @(
        'O &eMódulo de Filtro&r define quais itens podem entrar ou sair da mochila.'
        ''
        'Tanto ele quanto o &eMódulo de Descarte&r possuem versão &eAvançado&r com mais opções de filtro. Aperte &eR&r para ver as receitas.'
        ''
        'Objetivo: 1 Módulo de Filtro.'
    ) }
    @{ t = 'Empilhar mais itens'; item = 'sophisticatedbackpacks:stack_upgrade_tier_1'; depois = 'Mochila maior'; d = @(
        'O &eMódulo de Empilhamento - Básico&r aumenta a quantidade de itens que cabe em cada pilha dentro da mochila.'
        ''
        'Ele evolui do &eTier Inicial&r até o &eTier Ômega&r, e o &eMódulo de Desempilhamento&r faz o oposto. Aperte &eR&r para ver as receitas.'
        ''
        'Objetivo: 1 Módulo de Empilhamento - Básico.'
    ) }
    @{ t = 'Trocar ferramenta'; item = 'sophisticatedbackpacks:tool_swapper_upgrade'; depois = 'Base de melhoria'; d = @(
        'O &eMódulo de Troca de Ferramenta&r troca sua ferramenta na mão pela mais adequada da mochila quando você bate em um bloco ou bicho.'
        ''
        'A versão &eAvançado&r também deixa filtrar. Aperte &eR&r nos itens para ver as receitas.'
        ''
        'Objetivo: 1 Módulo de Troca de Ferramenta.'
    ) }
    @{ t = 'Fornalhas na mochila'; item = 'sophisticatedbackpacks:smelting_upgrade'; depois = 'Trocar ferramenta'; d = @(
        'O &eMódulo de Fornalha&r, o &eMódulo de Alto-forno&r e o &eMódulo de Defumador&r permitem cozinhar e derreter itens direto na mochila.'
        ''
        'As versões automáticas puxam e devolvem os itens sozinhas. Aperte &eR&r nos itens para ver as receitas.'
        ''
        'Objetivo: 1 Módulo de Fornalha.'
    ) }
    @{ t = 'Tanque, bomba e bateria'; item = 'sophisticatedbackpacks:tank_upgrade'; depois = 'Fornalhas na mochila'; d = @(
        'O &eMódulo de Tanque&r guarda &bfluidos&r no lugar de parte dos espaços da mochila. O &eMódulo de Bomba&r move o líquido entre esse tanque e os blocos ao lado.'
        ''
        'O &eMódulo de Bomba de Experiência&r guarda e devolve seu &aXP&r, e o &eMódulo de Bateria&r guarda &benergia&r. Aperte &eR&r para ver as receitas.'
        ''
        'Objetivo: 1 Módulo de Tanque.'
    ) }
    @{ t = 'Bancadas e descanso'; opcional = $true; item = 'sophisticatedbackpacks:stonecutter_upgrade'; depois = 'Mesa na mochila'; d = @(
        'Além da bancada comum, existem o &eMódulo de Cortador de Pedras&r, o &eMódulo de Bigorna&r, o &eMódulo de Ferraria&r e o &eMódulo de Mesa de Alquimia&r (com versão &eAvançado&r).'
        ''
        'Para descansar e ouvir música, há a &eMelhoria de dormir&r e o &eMódulo de Toca-discos&r (básico e &eAvançado&r). Aperte &eR&r para ver as receitas.'
        ''
        'Objetivo: 1 Módulo de Cortador de Pedras.'
    ) }
    @{ t = 'Módulos raros'; opcional = $true; item = 'sophisticatedbackpacks:everlasting_upgrade'; depois = 'Compactar e descartar'; d = @(
        'O &eMódulo Perpétuo&r deixa a mochila indestrutível: ela não some nem cai no vazio. O &eMódulo de Profundidade&r permite guardar mochilas dentro de outras mochilas.'
        ''
        'O &eMódulo de Captura de Criaturas&r guarda bichos mansos; a versão &eAvançado&r guarda monstros também. Aperte &eR&r nos itens para ver as receitas.'
        ''
        'Objetivo: 1 Módulo Perpétuo.'
    ) }
) }
