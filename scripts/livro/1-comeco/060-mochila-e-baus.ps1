@{ t = 'Mochila e baús'; g = 'Começo'; icone = 'sophisticatedbackpacks:backpack'; sub = 'Guardar muito e achar tudo rápido'; m = @(
    @{ t = 'Arrumar o inventário'; marco = $true; mod = @('mouse-tweaks', 'inventory-essentials'); sub = 'Mouse Tweaks e Inventory Essentials'; d = @(
        'Truques com o mouse que economizam tempo (Mouse Tweaks):'
        '&eRoda do mouse&r em cima de um item: passa ele para o outro lado (baú e inventário).'
        '&eSegure o botão direito e arraste&r: espalha um item por várias casas.'
        '&eShift + arrastar com o botão esquerdo&r: move vários itens de uma vez.'
        'Em &eControles&r, na categoria &eInventory Essentials&r, há teclas para ordenar o inventário, repor e despejar itens no baú. Escolha as suas.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:leather'; n = 4 }
    @{ t = 'Mochila'; depois = 'Arrumar o inventário'; marco = $true; sub = 'Sophisticated Backpacks'; d = @(
        'A &emochila&r é um baú que vai com você. Receita: 1 baú, 4 couros e 4 fios na mesa de trabalho.'
        'Ela fica no espaço &eCostas&r (Curios). Abra com a tecla &eAbrir Mochila&r (veja em Controles) ou clique com o botão direito segurando ela.'
        '&eShift + botão direito&r no chão coloca a mochila como bloco. Quebre para pegar de volta: os itens continuam dentro.'
        ''
        'Objetivo: 1 mochila.'
    ); item = 'sophisticatedbackpacks:backpack'; p = 'minecraft:leather'; n = 8 }
    @{ t = 'Base de melhoria'; depois = 'Mochila'; d = @(
        'Todo módulo da mochila parte desta base: 4 fios, 4 barras de ferro e 1 couro. No jogo o nome é &eBase do Módulo&r.'
        'Abra a mochila, coloque o módulo nas casas da &eesquerda&r. Cada módulo tem botões próprios para ajustar.'
        ''
        'Objetivo: 2 bases de melhoria.'
    ); item = 'sophisticatedbackpacks:upgrade_base'; q = 2 }
    @{ t = 'Coletar sozinho'; depois = 'Base de melhoria'; sub = 'Melhoria de coleta'; d = @(
        'O &eMódulo de Coleta&r leva o que você pega do chão &adireto para a mochila&r. Receita: base do módulo, êmbolo pegajoso, redstone e fios (aperte &eR&r para ver).'
        'Dá para escolher o que ele pega em uma lista de filtro.'
        ''
        'Objetivo: 1 melhoria de coleta.'
    ); item = 'sophisticatedbackpacks:pickup_upgrade' }
    @{ t = 'Ímã'; depois = 'Coletar sozinho'; d = @(
        'O &eMódulo de Ímã&r puxa itens de longe direto para a mochila, sendo uma evolução do &eMódulo de Coleta&r.'
        ''
        'Ele é ótimo para minerar e caçar. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 melhoria de ímã.'
    ); item = 'sophisticatedbackpacks:magnet_upgrade' }
    @{ t = 'Comer sozinho'; depois = 'Base de melhoria'; d = @(
        'O &eMódulo de Alimentação&r dá de comer com a comida que está na mochila. Receita: base do módulo, maçã dourada, cenoura dourada e pérola do Ender (aperte &eR&r para ver o resto).'
        ''
        'Objetivo: 1 melhoria de alimentação.'
    ); item = 'sophisticatedbackpacks:feeding_upgrade' }
    @{ t = 'Compactar'; depois = 'Base de melhoria'; opcional = $true; d = @(
        'O &eMódulo de Compactação&r junta itens em suas versões comprimidas, só em receitas 2x2 (4 itens viram 1). Para receitas 3x3 (9 itens) existe a versão avançada. Receita: base do módulo, êmbolo, barras de ferro e redstone.'
        ''
        'Objetivo: 1 melhoria de compactar.'
    ); item = 'sophisticatedbackpacks:compacting_upgrade' }
    @{ t = 'Lixeira'; depois = 'Base de melhoria'; opcional = $true; d = @(
        'O &eMódulo de Descarte&r apaga os itens que você marcar no filtro, assim que entram na mochila (terra, cascalho, pedra). Receita: base do módulo, pérola do Ender, obsidiana e redstone.'
        '&cCuidado:&r o que ele apaga não volta.'
        ''
        'Objetivo: 1 melhoria de descarte.'
    ); item = 'sophisticatedbackpacks:void_upgrade' }
    @{ t = 'Mesa de trabalho na mochila'; depois = 'Base de melhoria'; opcional = $true; d = @(
        'O &eMódulo de Bancada de Trabalho&r coloca uma mesa de trabalho dentro da mochila. Receita: base do módulo, mesa de trabalho, baú e barras de ferro.'
        ''
        'Objetivo: 1 melhoria de mesa de trabalho.'
    ); item = 'sophisticatedbackpacks:crafting_upgrade' }
    @{ t = 'Mochila maior'; depois = 'Mochila'; d = @(
        'A mochila sobe de nível: cobre, ferro, ouro, diamante e netherite. Cada nível tem mais espaço e mais casas de módulo.'
        'A de ferro leva 8 barras de ferro em volta da mochila comum, na mesa de trabalho. Os itens continuam dentro.'
        'A de ouro leva 8 de ouro em volta da de ferro, e a de diamante 8 diamantes em volta da de ouro.'
        ''
        'Objetivo: 1 mochila de ferro.'
    ); item = 'sophisticatedbackpacks:iron_backpack'; p = 'minecraft:gold_ingot'; n = 4 }
    @{ t = 'Mochila de diamante'; sacola = 'epica'; depois = 'Mochila maior'; marco = $true; sub = 'Nível máximo'; d = @(
        'A mochila de diamante tem muito espaço. Ela sai da de ouro com 8 diamantes em volta. A de netherite vem da de diamante na mesa de ferraria.'
        'Dica: o &eMódulo de Empilhamento&r faz cada casa guardar mais itens por pilha (base do módulo e 8 blocos de ferro).'
        ''
        'Objetivo: 1 mochila de diamante.'
    ); item = 'sophisticatedbackpacks:diamond_backpack'; p = 'minecraft:diamond'; n = 1 }
    @{ t = 'Baú que cresce'; marco = $true; depois = 'Arrumar o inventário'; sub = 'Sophisticated Storage'; d = @(
        'Os &ebaús e barris&r do Sophisticated Storage aceitam módulos como a mochila (coleta, filtro, compactação).'
        'Para subir de nível, faça a &eAtualização de Nível Básico para Ferro&r (8 barras de ferro e 1 alavanca) e clique com ela no baú colocado. Os itens continuam dentro.'
        ''
        'Objetivo: 1 baú do Sophisticated Storage.'
    ); item = 'sophisticatedstorage:chest'; p = 'sophisticatedstorage:basic_to_iron_tier_upgrade' }
    @{ t = 'Barril de um item só'; depois = 'Baú que cresce'; opcional = $true; sub = 'Gaveta'; d = @(
        'O &eBarril Limitado&r mostra na frente o que tem dentro e guarda poucos tipos de item. Aperte &eR&r no barril para ver a receita e &eU&r para ver as versões.'
        ''
        'Objetivo: 1 barril limitado.'
    ); item = 'sophisticatedstorage:limited_barrel_1' }
    @{ t = 'Mudar o baú de lugar'; depois = 'Baú que cresce'; opcional = $true; d = @(
        'A &eFita de Empacotamento&r (1 bola de gosma e 1 papel) serve para levar um baú ou barril com os itens dentro. Ela tem usos limitados: passe o mouse sobre ela para ver.'
        'Outra opção é o &eCarry On&r: mãos vazias, Shift e botão direito no baú.'
        ''
        'Objetivo: 1 fita de empacotar.'
    ); item = 'sophisticatedstorage:packing_tape' }
    @{ t = 'Baú de ferro'; marco = $true; depois = 'Arrumar o inventário'; sub = 'Iron Chests'; d = @(
        'O &eIron Chests&r tem baús maiores: cobre, ferro, ouro, diamante, cristal e obsidiana.'
        'O de cobre leva 8 barras de cobre em volta de um baú de madeira. O de ferro leva 4 barras de ferro e 4 vidros em volta do baú de cobre.'
        'Aperte &eR&r no baú para ver as receitas dos outros níveis.'
        ''
        'Objetivo: 1 baú de ferro.'
    ); item = 'ironchest:iron_chest'; p = 'minecraft:gold_ingot'; n = 4 }
    @{ t = 'Terminal de itens'; depois = 'Arrumar o inventário'; marco = $true; sub = 'Tom''s Simple Storage'; d = @(
        'Muitos baús? O &eTerminal de Armazenamento&r mostra &atodos os itens dos baús ligados&r em uma tela só, com busca.'
        'Como montar: um &eConector de Inventário&r encostado nos baús, ligado por &eCabos de Inventário&r até o terminal. Aperte &eR&r em cada um para ver as receitas.'
        'Digite o nome na busca e tire o que quiser, sem abrir baú por baú.'
        ''
        'Objetivo: 1 terminal de itens.'
    ); item = 'toms_storage:storage_terminal'; p = 'toms_storage:inventory_cable'; n = 16 }
    @{ t = 'Conector de inventário'; depois = 'Terminal de itens'; d = @(
        'O &eConector de Inventário&r é o coração da rede: os baús ligados a ele, ou aos cabos dele, aparecem no terminal. Receita: 4 tábuas, 2 baús, 1 comparador, 1 diamante e 1 pérola do Ender (aperte &eR&r).'
        ''
        'Objetivo: 1 conector de inventário.'
    ); item = 'toms_storage:inventory_connector' }
    @{ t = 'Terminal com mesa'; depois = 'Terminal de itens'; d = @(
        'O &eTerminal de Criação&r junta o terminal com uma mesa de trabalho. Receita: terminal de armazenamento, 4 diamantes e 4 mesas de trabalho (aperte &eR&r).'
        ''
        'Objetivo: 1 terminal de criação.'
    ); item = 'toms_storage:crafting_terminal' }
    @{ t = 'Terminal sem fio'; depois = 'Terminal de itens'; opcional = $true; d = @(
        'O &eTerminal Sem Fio&r aumenta a distância de onde você consegue abrir o terminal da rede. Passe o mouse sobre ele para ver o alcance.'
        ''
        'A versão avançada (&eAdvanced Wireless Terminal&r) se liga a um terminal com &eShift + botão direito&r e abre por uma tecla configurada em &eControles&r. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 terminal sem fio.'
    ); item = 'toms_storage:wireless_terminal' }
    @{ t = 'Barril de ferro'; depois = 'Baú que cresce'; d = @(
        'Barris e baús do Sophisticated Storage sobem de nível: cobre, ferro, ouro, diamante e netherita.'
        ''
        'O barril de ferro precisa de um barril do próprio &eSophisticated Storage&r como base (um barril comum precisa ser combinado com uma alavanca antes). Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 barril de ferro.'
    ); item = 'sophisticatedstorage:iron_barrel' }
    @{ t = 'Fita de mudança'; depois = 'Baú que cresce'; d = @(
        'A &eFita de Empacotamento&r serve para mudar um baú ou barril de lugar com os itens dentro. Ótimo para mudar de casa. Receita: 1 bola de gosma e 1 papel.'
        ''
        'Objetivo: 1 fita de empacotar.'
    ); item = 'sophisticatedstorage:packing_tape' }
    @{ t = 'Controlador'; depois = 'Barril de ferro'; marco = $true; sub = 'Organiza tudo sozinho'; d = @(
        'O &eControlador de Armazenamento&r gerencia os baús e barris conectados a ele em sequência (encostados uns nos outros ou ligados com &eStorage Connector&r).'
        ''
        'Coloque itens no controlador para guardá-los automaticamente onde houver espaço. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 controlador.'
    ); item = 'sophisticatedstorage:controller'; p = 'minecraft:redstone'; n = 8 }
    @{ t = 'Baú de diamante'; depois = 'Baú de ferro'; d = @(
        'Os baús do Iron Chests vão do ferro ao &ediamante&r, depois &ecristal&r e &eobsidiana&r. O de diamante sai do de ouro (aperte &eR&r para ver).'
        ''
        'Objetivo: 1 baú de diamante.'
    ); item = 'ironchest:diamond_chest' }
    @{ t = 'Melhorar baú colocado'; depois = 'Baú de ferro'; d = @(
        'Clique com a melhoria em um baú já colocado: ele sobe de nível sem tirar nada de dentro. A de madeira para ferro leva 8 barras de ferro e 1 tábua.'
        ''
        'Objetivo: 1 melhoria de baú de madeira para ferro.'
    ); item = 'ironchest:wood_to_iron_chest_upgrade' }
) }
