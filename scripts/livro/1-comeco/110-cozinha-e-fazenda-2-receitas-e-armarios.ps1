@{ t = 'Cozinha e fazenda 2: receitas e armários'; g = 'Começo'; icone = 'culturaldelights:vat'; sub = 'Comidas do mundo, armários e vasos'; m = @(
    @{ t = 'Frutas do mundo'; marco = $true; sub = 'Croptopia'; d = @(
        'O &eCroptopia&r espalha frutas, verduras e árvores frutíferas pelos biomas. Coloque a fruta na mesa de trabalho para fazer a muda.'
        ''
        'O &eSalt&r (sal) aparece em muitas receitas. Para fazer: derreta uma &eWater Bottle&r do Croptopia no forno ou no defumador.'
        ''
        'Não achou a garrafa? Aperte &eR&r no Salt e siga a receita no JEI.'
        ''
        'Objetivo: 4 Salt.'
    ); item = 'croptopia:salt'; q = 4; p = 'croptopia:cooking_pot' }
    @{ t = 'Livro do Croptopia'; depois = 'Cozinha e fazenda 1: o básico > Variedade dá vida'; opcional = $true; sub = 'Tutorial do mod'; d = @(
        'O &eguia do Croptopia&r lista as plantações novas, onde achar cada semente e as receitas.'
        ''
        'Pegue o seu como prêmio desta missão. Para fazer outro: mesa de trabalho com 3 plantações e 1 livro.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'croptopia:guide' }
    @{ t = 'Utensílios que não quebram'; depois = 'Frutas do mundo'; sub = 'Croptopia'; d = @(
        'O Croptopia cozinha na &emesa de trabalho&r com utensílios: Mortar and Pestle, Frying Pan, Cooking Pot, Food Press e outros.'
        ''
        'O &eMortar and Pestle&r é o mais simples: 1 tigela com 1 graveto em cima. Aperte &eR&r nos outros para ver as receitas.'
        ''
        'Objetivo: fazer 1 Mortar and Pestle.'
    ); item = 'croptopia:mortar_and_pestle'; p = 'croptopia:frying_pan' }
    @{ t = 'Prensa de comida'; depois = 'Utensílios que não quebram'; d = @(
        'A &eAll Purpose Food Press&r do Croptopia faz óleo, suco e massa. Receita: 1 funil no meio e 1 pistão em cima e embaixo.'
        ''
        'Objetivo: fazer 1 All Purpose Food Press.'
    ); item = 'croptopia:food_press' }
    @{ t = 'Queijo'; depois = 'Prensa de comida'; opcional = $true; d = @(
        'O &eCheese&r entra em pizza e outras receitas. Na mesa de trabalho: 1 Cooking Pot do Croptopia, 1 leite e 1 sal (Salt).'
        ''
        'Aperte &eR&r no queijo para ver o que mais pode ser usado.'
        ''
        'Objetivo: 4 Cheese.'
    ); item = 'croptopia:cheese'; q = 4 }
    @{ t = 'Pizza'; depois = 'Queijo'; opcional = $true; d = @(
        'Uma das comidas que mais enchem. Na mesa de trabalho: massa, queijo, tomate e a Frying Pan do Croptopia.'
        ''
        'Se faltar massa, aperte &eR&r na Pizza e siga a receita no JEI.'
        ''
        'Objetivo: fazer 1 Pizza.'
    ); item = 'croptopia:pizza'; p = 'croptopia:cheese'; n = 4 }
    @{ t = 'Comida do mundo todo'; depois = 'Cozinha e fazenda 1: o básico > Variedade dá vida'; sub = 'Cultural Delights'; d = @(
        'O &eCultural Delights&r traz milho, pepino, berinjela e abacate, achados em vários biomas.'
        ''
        'O &eTonel&r tem 3 modos conforme o calor embaixo: fermentar (normal), destilar (quente) e esfriar (frio). Aperte &eU&r no Tonel para ver as receitas.'
        ''
        'Receita do Tonel: barras de ferro, lajes e tábuas de madeira e 1 favo de mel (aperte &eR&r).'
        ''
        'Objetivo: fazer 1 Tonel.'
    ); item = 'culturaldelights:vat'; p = 'culturaldelights:corn_cob'; n = 4 }
    @{ t = 'Comida de viagem'; depois = 'Cozinha e fazenda 1: o básico > Cozinha'; opcional = $true; sub = 'Ocean''s, End''s e Twilight Delight'; d = @(
        'Explorar libera pratos novos de vários mods:'
        ''
        '&eOceans Delight&r: pratos do mar, como lula.'
        ''
        '&eEnds Delight&r: pratos do End.'
        ''
        '&eTwilight Delight&r: comidas da Twilight Forest.'
        ''
        'Aperte &eR&r em um prato no JEI para ver os ingredientes e o fogo (Panela, Fogão).'
        ''
        'Objetivo: ter 1 Squid Rings.'
    ); item = 'oceansdelight:squid_rings' }
    @{ t = 'Armários de cozinha'; depois = 'Cozinha e fazenda 1: o básico > Cozinha'; opcional = $true; sub = 'Storage Delight'; d = @(
        'Gavetas, armários com porta de vidro e estantes do &eStorage Delight&r, em todas as madeiras.'
        ''
        'Para o armário com portas de vidro: lajes de madeira em volta, 1 alçapão no meio e vidraças dos lados.'
        ''
        'Objetivo: fazer 1 Gaveta de Carvalho.'
    ); item = 'storagedelight:oak_drawer'; p = 'storagedelight:oak_cabinet_with_glass_doors'; n = 2 }
    @{ t = 'Balcão e torradeira'; depois = 'Cozinha e fazenda 1: o básico > Cozinha montada'; d = @(
        'A &eBancada de Cozinha&r guarda ingredientes e conta como parte da cozinha.'
        ''
        'Receita: 3 pedras em cima, 1 baú de madeira e terracotta em volta (aperte &eR&r).'
        ''
        'Objetivo: fazer 1 Bancada de Cozinha.'
    ); item = 'cookingforblockheads:counter'; p = 'cookingforblockheads:toaster' }
    @{ t = 'Torradeira'; depois = 'Balcão e torradeira'; opcional = $true; d = @(
        'A &eTorradeira&r transforma pão em torrada.'
        ''
        'Receita: ferro, 1 alçapão de ferro, 1 balde de lava e 1 botão de pedra. Aperte &eR&r para ver o desenho.'
        ''
        'Objetivo: fazer 1 Torradeira.'
    ); item = 'cookingforblockheads:toaster' }
    @{ t = 'Porta-temperos'; depois = 'Balcão e torradeira'; opcional = $true; d = @(
        'O &ePorta-temperos&r guarda temperos e ingredientes ao alcance da cozinha.'
        ''
        'Receita: 2 lajes de madeira lado a lado.'
        ''
        'Objetivo: fazer 1 Porta-temperos.'
    ); item = 'cookingforblockheads:spice_rack' }
    @{ t = 'Gavetas'; depois = 'Armários de cozinha'; d = @(
        'As &eGavetas&r do Storage Delight guardam itens e enfeitam a cozinha. Cada madeira tem a sua.'
        ''
        'Receita da com porta: 5 lajes e 4 alçapões de carvalho (aperte &eR&r para ver o desenho).'
        ''
        'Objetivo: fazer 1 Gaveta de Carvalho com Porta.'
    ); item = 'storagedelight:oak_drawer_with_door' }
    @{ t = 'Estante com porta'; depois = 'Gavetas'; opcional = $true; d = @(
        'Estantes e armários com porta para o escritório e a biblioteca.'
        ''
        'Receita: uma estante de livros, 1 alçapão e lajes de carvalho em volta (aperte &eR&r).'
        ''
        'Objetivo: fazer 1 Estante de Livros de Carvalho com Porta.'
    ); item = 'storagedelight:oak_bookshelf_with_door' }
    @{ t = 'Cortadora do Create'; depois = 'Cozinha e fazenda 1: o básico > Tábua de corte'; opcional = $true; sub = 'Slice and Dice'; d = @(
        'O &eFatiador&r (Slicer) faz o trabalho da tábua de corte usando a rotação do Create. Receita: engrenagem, caixa de andesito e mesa giratória (aperte &eR&r).'
        ''
        'Dê a ele uma &efaca&r clicando com o botão direito. Segure &eW&r em cima do bloco para ver o tutorial (Ponder).'
        ''
        'Objetivo: fazer 1 Fatiador.'
    ); item = 'sliceanddice:slicer'; p = 'sliceanddice:sprinkler'; n = 2 }
    @{ t = 'Aspersor'; depois = 'Cortadora do Create'; opcional = $true; sub = 'Slice and Dice'; d = @(
        'O &eAspersor&r fica embaixo de um cano com líquido e espalha esse líquido em volta. Com água, molha a plantação.'
        ''
        'Segure &eW&r no Aspersor para ver o tutorial.'
        ''
        'Receita: barras de ferro e 4 placas de cobre com um cano de fluido (aperte &eR&r).'
        ''
        'Objetivo: fazer 1 Aspersor.'
    ); item = 'sliceanddice:sprinkler' }
    @{ t = 'Cozinha automática'; depois = 'Cortadora do Create'; mod = @('create-central-kitchen'); opcional = $true; sub = 'Create: Central Kitchen'; d = @(
        'O &eCreate: Central Kitchen&r deixa as máquinas do Create ajudarem na cozinha, como braço mecânico e depositante em volta das panelas do Farmers Delight.'
        ''
        'Veja os itens do mod no JEI (aperte &eU&r em uma panela). Se o item tiver tutorial, segure &eW&r para ver.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Vaso de planta'; depois = 'Cozinha e fazenda 1: o básico > Terra rica'; sub = 'Botany Pots'; d = @(
        'O &eVaso de Botânica&r planta lavoura e até árvore em &aum bloco só&r, sem precisar de água do lado.'
        ''
        'Coloque o vaso, clique com terra (areia para cacto) e depois com a semente. Quando crescer, clique para colher.'
        ''
        'Receita: 5 terracotta em volta de 1 vaso de flor (aperte &eR&r para ver o desenho).'
        ''
        'Objetivo: fazer 1 Vaso de Botânica.'
    ); item = 'botanypots:terracotta_botany_pot'; p = 'farmersdelight:rich_soil'; n = 2 }
    @{ t = 'Vaso que colhe sozinho'; marco = $true; depois = 'Vaso de planta'; sub = 'Botany Pots'; d = @(
        'O &eVaso de Botânica com Funil&r joga a colheita para um baú colocado embaixo ou ao lado.'
        ''
        'Para fazer: 1 Vaso de Botânica e 1 funil, juntos na mesa de trabalho.'
        ''
        'Dez vasos assim em cima de baús viram uma fazenda que não precisa de você.'
        ''
        'Objetivo: fazer 1 Vaso de Botânica com Funil.'
    ); item = 'botanypots:terracotta_hopper_botany_pot'; p = 'minecraft:hopper'; n = 2 }
    @{ t = 'Vaso bonito'; depois = 'Vaso de planta'; opcional = $true; d = @(
        'O Vaso de Botânica existe em &etijolos&r, pedra, deepslate e outros materiais.'
        ''
        'Troque o terracotta da receita por tijolos (aperte &eR&r para ver o desenho).'
        ''
        'Objetivo: fazer 1 Vaso de Botânica de Tijolos.'
    ); item = 'botanypots:bricks_botany_pot' }
    @{ t = 'Vaso de pedra'; depois = 'Vaso bonito'; opcional = $true; d = @(
        'Faça um Vaso de Botânica de &etijolos de pedra&r com funil para decorar o porão.'
        ''
        'Na mesa de trabalho: o vaso de tijolos de pedra e 1 funil juntos.'
        ''
        'Objetivo: fazer 1 Vaso de Botânica com Funil de Tijolos de Pedra.'
    ); item = 'botanypots:stone_bricks_hopper_botany_pot' }
    @{ t = 'Plantar minério'; depois = 'Vaso de planta'; opcional = $true; sub = 'Mystical Agriculture'; d = @(
        'O &eMystical Agriculture&r planta minério como se fosse trigo.'
        ''
        'Comece com a &eEssência de Inferium&r: ela sai ao fundir o minério de inferium no forno e de outras fontes. Aperte &eU&r no item para ver o caminho todo.'
        ''
        'Objetivo: 8 Essências de Inferium.'
    ); item = 'mysticalagriculture:inferium_essence'; q = 8; p = 'mysticalagriculture:prosperity_seed_base'; n = 2 }
    @{ t = 'Fazendeiros espertos'; depois = 'Cozinha e fazenda 1: o básico > Variedade dá vida'; mod = @('smarter-farmers-farmers-replant'); sub = 'Smarter Farmers'; d = @(
        'O mod &eSmarter Farmers&r deixa os &efazendeiros das vilas&r mais espertos no trabalho com as plantações.'
        ''
        'Visite uma vila e observe um fazendeiro trabalhando.'
        ''
        'Clique em &aConcluir&r.'
    ) }
) }
