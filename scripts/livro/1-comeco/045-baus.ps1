@{ t = 'Baús'; g = 'Começo'; era = 1; icone = 'ironchest:iron_chest'; sub = 'Baús maiores, cada nível, cada melhoria e cada módulo'; m = @(
    @{ t = 'Baú de ferro'; id = 'Mochila e baús > Baú de ferro'; marco = $true; item = 'ironchest:iron_chest'; depois = ''; sub = 'Iron Chests'; d = @(
        'O &eIron Chests&r tem baús maiores: cobre, ferro, ouro, diamante, cristal e obsidiana.'
        'Cobre: 8 barras de cobre em volta do baú de madeira. Ferro: 4 barras de ferro e 4 vidros no de cobre.'
        'Melhorias (madeira para ferro: 8 barras de ferro e 1 tábua) evoluem um baú colocado sem esvaziar. Aperte &eR&r para ver receitas.'
        ''
        'Objetivo: 1 baú de ferro.'
    ); p = 'minecraft:gold_ingot'; n = 4 }
    @{ t = 'Baú de cobre'; item = 'ironchest:copper_chest'; depois = 'Baú de ferro'; d = @(
        'O &eBaú de Cobre&r é a opção inicial do &eIron Chests&r antes do &eBaú de Ferro&r.'
        ''
        'Também existe a versão &eBaú de Cobre com Armadilha&r. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Baú de Cobre.'
    ) }
    @{ t = 'Baú de ouro'; item = 'ironchest:gold_chest'; depois = 'Baú de ferro'; d = @(
        'O &eBaú de Ouro&r é o próximo passo depois do &eBaú de Ferro&r para guardar mais itens.'
        ''
        'Ele também tem versão com armadilha. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Baú de Ouro.'
    ) }
    @{ t = 'Baú de diamante'; item = 'ironchest:diamond_chest'; depois = 'Baú de ouro'; d = @(
        'O &eBaú de Diamante&r evolui o &eBaú de Ouro&r e oferece ainda mais espaço.'
        ''
        'Aperte &eR&r no item para ver a receita e também a versão com armadilha.'
        ''
        'Objetivo: 1 Baú de Diamante.'
    ) }
    @{ t = 'Cristal e obsidiana'; opcional = $true; item = 'ironchest:crystal_chest'; depois = 'Baú de diamante'; d = @(
        'A partir do &eBaú de Diamante&r, você pode fazer o &eBaú de Cristal&r ou o &eBaú de Obsidiana&r.'
        ''
        'Ambos também têm versão com armadilha. Aperte &eR&r nos itens para ver as receitas.'
        ''
        'Objetivo: 1 Baú de Cristal.'
    ) }
    @{ t = 'Baú de terra'; opcional = $true; item = 'ironchest:dirt_chest'; depois = 'Baú de cobre'; d = @(
        'O &eBaúDeTerra 9000!&r é um baú especial do &eIron Chests&r feito a partir do baú comum.'
        ''
        'Ele também possui a versão com armadilha. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 BaúDeTerra 9000!'
    ) }
    @{ t = 'Melhorias de baú'; item = 'ironchest:iron_to_gold_chest_upgrade'; depois = 'Baú de ferro'; d = @(
        'As melhorias do &eIron Chests&r evoluem um baú já colocado no mundo sem precisar esvaziar.'
        ''
        'Há opções de madeira para cobre ou ferro, cobre para ferro, ferro para ouro, ouro para diamante e diamante para cristal ou obsidiana. Aperte &eR&r para ver as receitas.'
        ''
        'Objetivo: 1 Melhoria de Baú de Ferro para Ouro.'
    ) }
    @{ t = 'Baú que cresce'; id = 'Mochila e baús > Baú que cresce'; marco = $true; item = 'sophisticatedstorage:chest'; depois = ''; sub = 'Sophisticated Storage'; d = @(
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
    @{ t = 'Nível cobre e ferro'; item = 'sophisticatedstorage:basic_to_copper_tier_upgrade'; depois = 'Baú que cresce'; d = @(
        'A &eAtualização de Nível Básico para Cobre&r e a &eAtualização de Nível Cobre para Ferro&r evoluem o baú colocado sem tirar os itens.'
        ''
        'A &eAtualização de Nível Básico&r transforma um baú comum. Aperte &eR&r nos itens para ver as receitas e outras combinações.'
        ''
        'Objetivo: 1 Atualização de Nível Básico para Cobre.'
    ) }
    @{ t = 'Nível ouro e diamante'; item = 'sophisticatedstorage:iron_to_gold_tier_upgrade'; depois = 'Nível cobre e ferro'; d = @(
        'Continue evoluindo seu baú colocado sem esvaziar usando a &eAtualização de Nível Ferro para Ouro&r e a &eAtualização de Nível Ouro para Diamante&r.'
        ''
        'Também existem atualizações que pulam níveis direto. Aperte &eR&r nos itens para ver as receitas.'
        ''
        'Objetivo: 1 Atualização de Nível Ferro para Ouro.'
    ) }
    @{ t = 'Nível netherita'; opcional = $true; item = 'sophisticatedstorage:diamond_to_netherite_tier_upgrade'; depois = 'Nível ouro e diamante'; d = @(
        'A &eAtualização de Nível Diamante para Netherita&r leva o baú ou barril ao nível máximo.'
        ''
        'É um projeto opcional para quando você já tiver recursos avançados. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Atualização de Nível Diamante para Netherita.'
    ) }
    @{ t = 'Coleta no baú'; item = 'sophisticatedstorage:pickup_upgrade'; depois = 'Baú que cresce'; d = @(
        'O &eMódulo de Coleta&r faz o baú ou barril pegar itens caídos por perto.'
        ''
        'A versão &eMódulo de Coleta Avançada&r traz mais opções de filtro. Aperte &eR&r nos itens para ver as receitas.'
        ''
        'Objetivo: 1 Módulo de Coleta.'
    ) }
    @{ t = 'Ímã no baú'; item = 'sophisticatedstorage:magnet_upgrade'; depois = 'Coleta no baú'; d = @(
        'O &eMódulo de Ímã&r puxa itens caídos à distância direto para dentro do baú.'
        ''
        'Sua evolução, o &eMódulo de Ímã Avançada&r, puxa de mais longe e tem mais opções de filtro. Aperte &eR&r nos itens para ver as receitas.'
        ''
        'Objetivo: 1 Módulo de Ímã.'
    ) }
    @{ t = 'Funil no baú'; item = 'sophisticatedstorage:hopper_upgrade'; depois = 'Ímã no baú'; d = @(
        'O &eMódulo de Funil&r puxa itens do bloco de cima e empurra para o bloco de baixo.'
        ''
        'O &eMódulo de Funil Avançada&r é mais rápido e deixa configurar entrada e saída por qualquer lado. Aperte &eR&r nos itens para ver as receitas.'
        ''
        'Objetivo: 1 Módulo de Funil.'
    ) }
    @{ t = 'Fornalhas no baú'; item = 'sophisticatedstorage:smelting_upgrade'; depois = 'Funil no baú'; d = @(
        'Os módulos de &eFornalha&r, &eAlto-forno&r e &eDefumador&r permitem assar itens, minérios e comidas direto em uma aba do baú.'
        ''
        'As versões automáticas puxam e devolvem os itens automaticamente. Aperte &eR&r nos itens para ver as receitas.'
        ''
        'Objetivo: 1 Módulo de Fornalha.'
    ) }
    @{ t = 'Alimentação e alquimia'; opcional = $true; item = 'sophisticatedstorage:feeding_upgrade'; depois = 'Fornalhas no baú'; d = @(
        'O &eMódulo de Alimentação&r alimenta você com a comida do baú, e o &eAvançada&r dá mais controle de quando comer.'
        ''
        'O &eMódulo de Mesa de Alquimia&r (e o &eAvançada&r) usa poções, comidas com efeito ou baldes de leite automaticamente. Aperte &eR&r para ver as receitas.'
        ''
        'Objetivo: 1 Módulo de Alimentação.'
    ) }
    @{ t = 'Bancada, cortador e discos'; item = 'sophisticatedstorage:crafting_upgrade'; depois = 'Coleta no baú'; d = @(
        'O &eMódulo de Bancada de Trabalho&r e o &eMódulo de Cortador de Pedras&r abrem essas estações em uma aba do baú.'
        ''
        'Para ouvir música, há o &eMódulo de Toca-discos&r e o &eAvançado&r (com mais discos e opções). Aperte &eR&r para ver as receitas.'
        ''
        'Objetivo: 1 Módulo de Bancada de Trabalho.'
    ) }
    @{ t = 'Bomba e módulos raros'; opcional = $true; item = 'sophisticatedstorage:pump_upgrade'; depois = 'Bancada, cortador e discos'; d = @(
        'O &eMódulo de Bomba&r (e o &eAvançada&r) move &bfluidos&r entre um tanque e blocos ao lado, enquanto o &eMódulo de Bomba de Experiência&r move &aXP&r.'
        ''
        'Também existem o &eMódulo de Compressão&r e o &eMódulo de Desempilhamento&r (divide pilhas por &e8&r, &e16&r ou &e32&r). Aperte &eR&r para ver as receitas.'
        ''
        'Objetivo: 1 Módulo de Bomba.'
    ) }
) }
