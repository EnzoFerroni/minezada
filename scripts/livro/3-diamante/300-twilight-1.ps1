@{ t = 'Twilight 1'; g = 'Era do Diamante'; era = 3; icone = 'twilightforest:naga_scale'; sub = 'Explore a floresta e vença os primeiros chefes'; m = @(
    @{ t = 'A Twilight Forest'; id = 'Twilight Forest > O que é a Twilight Forest'; depois = ''; sub = 'Comece por aqui'; d = @(
        '{image:twilightforest:textures/item/naga_scale.png width:32 height:32 align:center}'
        ''
        'A &eTwilight Forest&r é uma floresta em eterno pôr do sol, cheia de estruturas, bichos novos e chefes em sequência.'
        ''
        'Algumas estruturas têm uma barreira mágica: você precisa vencer o chefe anterior para abrir. Siga a ordem deste capítulo.'
        ''
        '&cLeve comida, cama e armadura: é fácil se perder.&r'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Entrar no crepúsculo'; id = 'Twilight Forest > Entrar no crepúsculo'; dim = 'twilightforest:twilight_forest'; depois = 'A Twilight Forest'; d = @(
        'Faça uma poça de &eágua&r em um buraco no chão, com &eterra&r em volta, e coloque &eflores&r, grama ou outras plantas ao redor.'
        ''
        'Depois jogue um &ediamante&r na água usando a tecla &eQ&r. Se o portal não abrir, confira a terra e as plantas.'
        ''
        'Objetivo: entrar na Twilight Forest.'
    ) }
    @{ t = 'Livro da cozinha'; id = 'Twilight Forest > Livro da cozinha do crepúsculo'; depois = 'Entrar no crepúsculo'; sub = 'Tutorial do Twilight Delight'; d = @(
        'O livro do &eTwilight Delight&r ensina as comidas feitas com o que você acha na Twilight Forest.'
        ''
        'Pegue o seu livro como prêmio desta missão.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'patchouli:guide_book'; livro = 'twilightdelight:twilight_guide' }
    @{ t = 'Colinas ocas'; id = 'Twilight Forest > Colinas ocas'; estrutura = 'twilightforest:small_hollow_hill'; depois = 'Entrar no crepúsculo'; d = @(
        'As &eColinas Ocas&r podem ser pequenas, médias ou grandes. Elas são montes de terra com uma entrada, escondidos na floresta.'
        ''
        'Comece pela &eColina Oca Pequena&r e explore por dentro, pois lá existem baús e monstros.'
        ''
        'Objetivo: entrar em uma Colina Oca Pequena.'
    ) }
    @{ t = 'Madeira de Ferro'; id = 'Twilight Forest > Ironwood'; item = 'twilightforest:ironwood_ingot'; q = 4; depois = 'Entrar no crepúsculo'; d = @(
        '{image:twilightforest:textures/item/ironwood_ingot.png width:32 height:32 align:center}'
        ''
        'O &eLingote de Madeira de Ferro&r (ironwood) é o primeiro metal da floresta. Você faz ele na fornalha com &eMadeira de Ferro Bruta&r, encontrada em baús de poços da floresta.'
        ''
        'Aperte &eR&r no lingote para ver a receita completa.'
        ''
        'Objetivo: 4 Lingotes de Madeira de Ferro.'
    ) }
    @{ t = 'Equipamento do viajante'; id = 'Twilight Forest > Equipamento de viajante'; opcional = $true; conquista = 'twilightforest:craft_travellers_gear'; depois = 'Entrar no crepúsculo'; d = @(
        'O equipamento do viajante é feito com &eCouro Curtido&r. Você faz esse couro deixando &eCouro Tratado&r secar em um &eVaral de Secagem&r.'
        ''
        'Aperte &eR&r nas &eBotas do Viajante&r para ver a receita.'
        ''
        'Objetivo: fazer uma peça do equipamento do viajante.'
    ) }
    @{ t = 'Foco do mapa'; id = 'Twilight Forest > Foco do mapa'; conquista = 'twilightforest:magic_map_focus'; depois = 'Entrar no crepúsculo'; d = @(
        '{image:twilightforest:textures/item/magic_map_focus.png width:32 height:32 align:center}'
        ''
        'Para fazer o &eFoco de Mapa Mágico&r, junte na bancada de trabalho 1 &ePena de Corvo&r, 1 &eBagalumes&r e 1 &epó de glowstone&r.'
        ''
        'Derrote um corvo para pegar a &ePena de Corvo&r e colha as &eBagalumes&r (torchberries) de uma planta da floresta.'
        ''
        'Objetivo: fazer o Foco de Mapa Mágico.'
    ) }
    @{ t = 'Mapa mágico'; id = 'Twilight Forest > Mapa mágico'; marco = $true; conquista = 'twilightforest:magic_map'; depois = 'Foco do mapa'; sub = 'Ache os chefes'; d = @(
        'O &eMapa Mágico&r mostra a região da floresta. Faça com o &eFoco de Mapa Mágico&r no meio e 8 papéis em volta.'
        ''
        'Aperte &eR&r no mapa para ver a receita. Segure o mapa e ande para ele ir se preenchendo.'
        ''
        'Objetivo: fazer o Mapa Mágico.'
    ) }
    @{ t = 'Naga'; id = 'Twilight Forest > Naga'; marco = $true; forma = 'diamond'; mata = 'twilightforest:naga'; depois = 'Mapa mágico'; sub = 'Chefe 1'; d = @(
        'Use o mapa para achar o Pátio da Naga, uma área aberta na floresta onde vive a &eNaga&r, uma cobra gigante.'
        ''
        'Leve armadura boa e comida. Ela solta &eEscamas de Naga&r, que deixam você passar pela barreira mágica da torre do Lich.'
        ''
        'Objetivo: derrotar a Naga.'
    ) }
    @{ t = 'Armadura de Naga'; id = 'Twilight Forest > Armadura de naga'; opcional = $true; conquista = 'twilightforest:naga_armors'; depois = 'Naga'; d = @(
        'Com as &eEscamas de Naga&r que o chefe solta, você faz a &eTúnica de Escamas de Naga&r e as &eCalças de Escamas de Naga&r.'
        ''
        'Aperte &eR&r em cada peça para ver a receita.'
        ''
        'Objetivo: fazer a túnica e as calças de Escamas de Naga.'
    ) }
    @{ t = 'Luvas do crepúsculo'; id = 'Aether > Luvas do crepúsculo'; opcional = $true; item = 'umbral_skies:ironwood_gloves'; depois = 'Armadura de Naga'; sub = 'Umbral Skies'; d = @(
        'O addon &eUmbral Skies&r cria luvas para as armaduras da floresta, usadas no espaço de luvas do Aether.'
        ''
        'Além das &eLuvas de Madeira de Ferro&r, há &eLuvas de Folha de Aço&r e &eLuvas de Escama de Naga&r (2 &eEscamas de Naga&r). Aperte &eR&r para ver as receitas.'
        ''
        'Objetivo: fazer 1 par de Luvas de Madeira de Ferro.'
    ) }
    @{ t = 'Lich'; id = 'Twilight Forest > Lich'; marco = $true; forma = 'diamond'; mata = 'twilightforest:lich'; depois = 'Naga'; sub = 'Chefe 2'; d = @(
        'A Torre do Lich é alta e tem uma barreira mágica: passe com a &eEscama de Naga&r e suba até o topo.'
        ''
        '&cPerigo: o Lich ataca de longe e chama ajudantes.&r Ele solta &ecetros&r que ajudam no Pântano, na Floresta Escura e na Floresta Nevada.'
        ''
        'Objetivo: derrotar o Lich.'
    ) }
    @{ t = 'Quatro cetros'; id = 'Twilight Forest > Quatro cetros'; opcional = $true; conquista = 'twilightforest:lich_scepters'; depois = 'Lich'; d = @(
        'Junte os quatro cetros que saem do Lich: &eCetro do Crepúsculo&r, &eCetro Vampírico&r, &eCetro Zumbi&r e &eCetro da Fortificação&r.'
        ''
        'Aperte &eU&r em cada cetro para ver o que ele faz.'
        ''
        'Objetivo: ter os quatro cetros.'
    ) }
    @{ t = 'Minogumelo'; id = 'Twilight Forest > Minoshroom'; marco = $true; forma = 'diamond'; mata = 'twilightforest:minoshroom'; depois = 'Lich'; sub = 'Chefe 3'; d = @(
        'O Labirinto fica no Pântano e é feito de pedra de labirinto. Leve tochas para não se perder.'
        ''
        'No fundo vive o &eMinogumelo&r (Minoshroom), que solta o &eEstrogonofe de Minotauro&r e o &eMachado de Minotauro de Diamante&r.'
        ''
        'Objetivo: derrotar o Minogumelo.'
    ) }
    @{ t = 'Mesa de desmontar'; id = 'Twilight Forest > Mesa de desmontar'; opcional = $true; item = 'twilightforest:uncrafting_table'; depois = 'Minogumelo'; d = @(
        'A &eBancada de Trabalho de Desfabricação&r (Uncrafting Table) desfaz itens fabricados e devolve os materiais.'
        ''
        'A receita pede um &eFoco de Mapa de Labirinto&r, achado com minotauros e em baús do Labirinto e da Fortaleza do Cavaleiro.'
        ''
        'Objetivo: fazer a Bancada de Trabalho de Desfabricação.'
    ) }
    @{ t = 'Estrogonofe de Minotauro'; id = 'Twilight Forest > Estrogonofe de Meef'; forma = 'heart'; item = 'twilightforest:meef_stroganoff'; depois = 'Minogumelo'; d = @(
        'O &eEstrogonofe de Minotauro&r (Meef Stroganoff) é solto pelo Minogumelo ao derrotá-lo.'
        ''
        'Comer esse prato prepara o seu corpo para o calor do Pântano de Fogo.'
        ''
        'Objetivo: ter um Estrogonofe de Minotauro.'
    ) }
    @{ t = 'Hidra'; id = 'Twilight Forest > Hidra'; marco = $true; forma = 'diamond'; mata = 'twilightforest:hydra'; depois = 'Estrogonofe de Minotauro'; sub = 'Chefe 4'; d = @(
        'O Covil da Hidra fica no Pântano de Fogo. &cPerigo: o Pântano de Fogo queima. Coma o estrogonofe antes de entrar e leve comida.&r'
        ''
        'A &eHidra&r é um chefe grande com várias cabeças e solta &eSangue Ardente&r e &eCostela de Hidra&r.'
        ''
        'Objetivo: derrotar a Hidra.'
    ) }
    @{ t = 'Conjunto ardente'; id = 'Twilight Forest > Ferramentas de fogo'; opcional = $true; conquista = 'twilightforest:fiery_set'; depois = 'Hidra'; d = @(
        'Com &eSangue Ardente&r e ferro você faz o &eLingote Ardente&r, usado em ferramentas e armadura ardentes. Aperte &eR&r para ver.'
        ''
        'A conquista pede a armadura completa e também a picareta ou a espada ardente.'
        ''
        'Objetivo: fazer o conjunto ardente.'
    ) }
) }
