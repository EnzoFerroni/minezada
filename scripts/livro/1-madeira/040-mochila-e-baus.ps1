@{ t = 'Mochila e baús'; g = 'Era da Madeira'; era = 1; icone = 'sophisticatedbackpacks:backpack'; sub = 'Organize itens com mochilas, baús e terminais'; m = @(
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
    @{ t = 'Controlador'; item = 'sophisticatedstorage:controller'; depois = 'Baú que cresce'; sub = 'Organiza tudo sozinho'; d = @(
        'O &eControlador de Armazenamento&r gerencia baús e barris conectados em sequência, encostados ou ligados com &eStorage Connector&r.'
        'Coloque itens nele para guardá-los automaticamente onde houver espaço. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 controlador.'
    ); p = 'minecraft:redstone'; n = 8 }
    @{ t = 'Terminal de itens'; marco = $true; opcional = $true; item = 'toms_storage:storage_terminal'; depois = 'Arrumar o inventário'; sub = 'Tom''s Simple Storage'; d = @(
        'O &eTerminal de Armazenamento&r mostra todos os itens dos baús ligados em uma tela só, com busca para retirar sem abrir um por um.'
        'Encoste um &eConector de Inventário&r nos baús e ligue por &eCabos de Inventário&r ao terminal. Aperte &eR&r para receitas.'
        ''
        '&7Pede materiais do Nether: volte aqui depois dele.&r'
        ''
        'Objetivo: 1 terminal de itens.'
    ); p = 'toms_storage:inventory_cable'; n = 16 }
    @{ t = 'Conector de inventário'; opcional = $true; item = 'toms_storage:inventory_connector'; depois = 'Terminal de itens'; d = @(
        'O &eConector de Inventário&r é o coração da rede: os baús ligados a ele ou aos cabos dele aparecem no terminal.'
        'Receita: 4 tábuas, 2 baús, 1 comparador, 1 diamante e 1 pérola do Ender (aperte &eR&r).'
        ''
        'Objetivo: 1 conector de inventário.'
    ) }
    @{ t = 'Terminal com mesa'; opcional = $true; item = 'toms_storage:crafting_terminal'; depois = 'Terminal de itens'; d = @(
        'O &eTerminal de Criação&r junta o terminal de armazenamento com uma mesa de trabalho.'
        'Receita: terminal de armazenamento, 4 diamantes e 4 mesas de trabalho (aperte &eR&r no item para ver a receita).'
        ''
        'Objetivo: 1 terminal de criação.'
    ) }
    @{ t = 'Terminal sem fio'; opcional = $true; item = 'toms_storage:wireless_terminal'; depois = 'Terminal de itens'; d = @(
        'O &eTerminal Sem Fio&r aumenta a distância para abrir o terminal da rede (passe o mouse para ver o alcance).'
        'O &eAdvanced Wireless Terminal&r se liga a um terminal com &eShift + botão direito&r e abre por uma tecla em &eControles&r. Aperte &eR&r para receita.'
        ''
        'Objetivo: 1 terminal sem fio.'
    ) }
) }
