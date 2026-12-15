@{ t = 'Explorar'; g = 'Aventura'; icone = 'naturescompass:naturescompass'; sub = 'Ferramentas para achar tudo pelo mundo'; m = @(
    @{ t = 'Pé na estrada'; marco = $true; sub = 'Comece por aqui'; d = @(
        'O mundo do Minezada tem muitas &eestruturas&r e muitos &ebiomas&r para descobrir. Os capítulos deste grupo mostram as ferramentas para achar tudo.'
        ''
        'Os &ebaús de estruturas&r são de cada jogador (&eLootr&r): quem chega depois também ganha o tesouro.'
        ''
        '&7Leve cama, comida, tochas e blocos. Marque o caminho no mapa (tecla &eM&7).'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Bússola de biomas'; depois = 'Pé na estrada'; d = @(
        'A &eBússola da natureza&r aponta para o bioma que você escolher. Aperte &eR&r no item para ver a receita.'
        ''
        'Clique com o botão direito no ar para abrir a lista. Escolha o bioma, clique no botão de buscar e siga a agulha.'
        ''
        'Objetivo: 1 Bússola da natureza.'
    ); item = 'naturescompass:naturescompass' }
    @{ t = 'Ilha de cogumelos'; depois = 'Bússola de biomas'; mod = @('natures-compass'); d = @(
        'Escolha &ecampos de cogumelo&r na lista da bússola e siga a agulha. Nesse bioma monstros não nascem sozinhos.'
        ''
        '&7Se a busca falhar, tente de novo de outro ponto: ela olha só uma área ao redor de você.'
        ''
        'Objetivo: visitar os campos de cogumelo.'
    ); bioma = 'minecraft:mushroom_fields' }
    @{ t = 'Bioma raro'; depois = 'Ilha de cogumelos'; mod = @('natures-compass'); opcional = $true; d = @(
        'Abra a bússola, escolha um bioma que você nunca viu e vá até ele.'
        ''
        'Quando chegar, clique em &aConcluir&r.'
    ) }
    @{ t = 'Bússola de estruturas'; depois = 'Bússola de biomas'; d = @(
        'A &eBússola do Explorador&r faz o mesmo com &eestruturas&r: vilas, templos, masmorras e castelos. Aperte &eR&r no item para ver a receita.'
        ''
        'Clique com o botão direito no ar para abrir a lista de estruturas.'
        ''
        'Objetivo: 1 Bússola do Explorador.'
    ); item = 'explorerscompass:explorerscompass' }
    @{ t = 'Mansão da floresta'; depois = 'Bússola de estruturas'; mod = @('explorers-compass'); d = @(
        'Abra a &eBússola do Explorador&r, escolha a &emansão da floresta&r e siga a busca. A mansão fica longe e tem &eillagers&r dentro.'
        ''
        '&cLeve armadura, comida e armas:&r os illagers são fortes.'
        ''
        'Objetivo: achar uma mansão da floresta.'
    ); estrutura = 'minecraft:mansion' }
    @{ t = 'Estrutura rara'; depois = 'Mansão da floresta'; mod = @('explorers-compass'); opcional = $true; d = @(
        'Abra a bússola, escolha uma estrutura que você nunca visitou e vá até ela.'
        ''
        'Quando chegar, clique em &aConcluir&r.'
    ) }
    @{ t = 'Atlas'; depois = 'Bússola de estruturas'; opcional = $true; d = @(
        'O &eAtlas&r junta vários mapas em um item só. Aperte &eR&r no item para ver a receita.'
        ''
        'Passe o mouse sobre o atlas para ver quantos mapas ele guarda, a escala e se está cheio.'
        ''
        'Objetivo: 1 Atlas.'
    ); item = 'map_atlases:atlas' }
    @{ t = 'Atlas na mão secundária'; depois = 'Atlas'; mod = @('map-atlases-forge'); opcional = $true; d = @(
        'Com o atlas na mão ou na barra de itens, ele mostra o mapa da sua região enquanto você anda.'
        ''
        'Para guardar mapas nele, junte o atlas e mapas na mesa de trabalho. Em &eControles&r veja as teclas do atlas.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Atlas em outra dimensão'; depois = 'Atlas na mão secundária'; mod = @('map-atlases-forge'); opcional = $true; d = @(
        'Leve o atlas para o &eNether&r ou o &eEnd&r e faça mapas lá também. Existem também o &eNether Atlas&r e o &eEnd Atlas&r, para essas dimensões.'
        ''
        'Passe o mouse sobre o atlas para ver quantos mapas ele tem.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Waystone'; depois = 'Pé na estrada'; marco = $true; sub = 'Waystones'; d = @(
        'Os &eobeliscos&r (waystones) são pedras de teletransporte. Ache um pelo mundo ou faça o seu: aperte &eR&r no item para ver a receita.'
        ''
        'Clique com o botão direito no obelisco para ativar. Depois, em qualquer obelisco ativado, escolha o destino na lista.'
        ''
        'Objetivo: 1 obelisco.'
    ); item = 'waystones:waystone' }
    @{ t = 'Pergaminho de volta'; depois = 'Waystone'; d = @(
        'O &ePergaminho de Retorno&r leva você de volta ao último obelisco que você usou. Aperte &eR&r no item para ver a receita.'
        ''
        'Segure o botão direito até a barra encher para usar. Passe o mouse sobre o item para ver o destino.'
        ''
        'Objetivo: 1 Pergaminho de Retorno.'
    ); item = 'waystones:return_scroll' }
    @{ t = 'Pedra de teleporte'; depois = 'Waystone'; d = @(
        'A &ePedra de Teletransporte&r leva você a um obelisco que você já ativou. Aperte &eR&r no item para ver a receita.'
        ''
        'Segure o botão direito para usar e escolha o destino na lista. Passe o mouse sobre o item para ver os detalhes.'
        ''
        'Objetivo: 1 Pedra de Teletransporte.'
    ); item = 'waystones:warp_stone' }
    @{ t = 'Placa de teleporte'; depois = 'Pedra de teleporte'; opcional = $true; d = @(
        'A &ePlaca de Teletransporte&r liga dois pontos: pise em uma e saia na outra. Aperte &eR&r no item para ver a receita.'
        ''
        'Para ligar duas placas, use um &eFragmento Adormecido&r: ele vira um &eFragmento Sintonizado&r, que liga a placa ao destino. Passe o mouse sobre os fragmentos para ver a dica.'
        ''
        'Objetivo: 1 Placa de Teletransporte.'
    ); item = 'waystones:warp_plate' }
    @{ t = 'Saco de dormir'; depois = 'Pé na estrada'; marco = $true; sub = 'Comforts'; d = @(
        'O &eSaco de Dormir&r deixa você dormir em qualquer lugar. Aperte &eR&r no item para ver a receita.'
        ''
        'Segure &eShift&r e clique com o botão direito no chão para colocar. Ele tenta dormir sozinho.'
        ''
        '&7Às vezes o saco quebra depois de usar. Se aparecer "ainda não está com sono", espere um pouco.'
        ''
        'Objetivo: 1 Saco de Dormir.'
    ); item = 'comforts:sleeping_bag_white' }
    @{ t = 'Rede'; depois = 'Saco de dormir'; d = @(
        'A &eRede&r (Pano de Rede) é uma cama para descansar. Aperte &eR&r no item para ver a receita.'
        ''
        'Para colocar, você precisa de &eCorda e Prego&r. Se aparecer um aviso, leia o que ele pede.'
        ''
        'Objetivo: 1 Pano de Rede.'
    ); item = 'comforts:hammock_white' }
    @{ t = 'Corda e prego'; depois = 'Rede'; d = @(
        'A &eCorda e Prego&r é usada para pendurar a rede. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Corda e Prego.'
    ); item = 'comforts:rope_and_nail' }
    @{ t = 'Cochilo na rede'; depois = 'Corda e prego'; mod = @('comforts'); opcional = $true; d = @(
        'Coloque o pano de rede e clique com o botão direito nele para deitar. Se o jogo disser que você não pode descansar agora, leia o aviso: ele diz o motivo.'
        ''
        'Quando acordar, clique em &aConcluir&r.'
    ) }
    @{ t = 'Escova de ferro'; depois = 'Pé na estrada'; marco = $true; sub = 'Better Archeology'; d = @(
        'O &eBetter Archeology&r deixa a arqueologia maior. Escove blocos suspeitos para achar tesouros. Aperte &eR&r no &ePincel de Ferro&r para ver a receita.'
        ''
        'Segure o botão direito sobre o bloco para escovar.'
        ''
        'Objetivo: 1 Pincel de Ferro.'
    ); item = 'betterarcheology:iron_brush' }
    @{ t = 'Cacos de artefato'; depois = 'Escova de ferro'; d = @(
        'Escove blocos suspeitos de arqueologia, como areia e cascalho suspeitos. Às vezes saem &eFragmentos de Artefato&r.'
        ''
        'Objetivo: 1 Fragmentos de Artefato.'
    ); item = 'betterarcheology:artifact_shards' }
    @{ t = 'Mesa de arqueologia'; depois = 'Cacos de artefato'; d = @(
        'A &eBancada Arqueológica&r identifica os artefatos. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Bancada Arqueológica.'
    ); item = 'betterarcheology:archeology_table' }
    @{ t = 'Artefato identificado'; depois = 'Mesa de arqueologia'; mod = @('better-archeology'); d = @(
        'Os fragmentos viram um &eArtefato Não Identificado&r (aperte &eR&r nele para ver como).'
        ''
        'Ponha o artefato na &eBancada Arqueológica&r (botão direito) para identificar e ver o que sai.'
        ''
        'Quando identificar um, clique em &aConcluir&r.'
    ) }
    @{ t = 'Totem do crescimento'; depois = 'Artefato identificado'; opcional = $true; d = @(
        'O &eTotem do Crescimento&r acelera o crescimento das plantas próximas quando colocado. Aperte &eR&r no item para ver como obter.'
        ''
        'Aperte &eU&r no item para ver mais.'
        ''
        'Objetivo: 1 Totem do Crescimento.'
    ); item = 'betterarcheology:growth_totem' }
    @{ t = 'Chapéus'; depois = 'Pé na estrada'; mod = @('hats-renewed'); opcional = $true; sub = 'Hats Renewed'; d = @(
        'O &eHats Renewed&r tem muitos chapéus que enfeitam o seu personagem.'
        ''
        'Abra o menu com a tecla &eAbrir menu de chapéus&r (veja em Controles, categoria Chapéus) e clique em &eEquipar&r.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Coleção de chapéus'; depois = 'Chapéus'; mod = @('hats-renewed'); opcional = $true; d = @(
        'No menu dos chapéus, veja a raridade de cada um: &eComum&r, &eIncomum&r, &eRaro&r, &eÉpico&r e &eLendário&r. Experimente cinco chapéus diferentes, um de cada vez.'
        ''
        'Quando terminar, clique em &aConcluir&r.'
    ) }
    @{ t = 'Chapéu de mob raro'; depois = 'Coleção de chapéus'; mod = @('hats-renewed'); opcional = $true; d = @(
        'Procure no menu um chapéu &eRaro&r, &eÉpico&r ou &eLendário&r e equipe.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Minecraft mais novo'; depois = 'Pé na estrada'; mod = @('vanillabackport'); marco = $true; sub = 'Vanilla Backport'; d = @(
        'O pack traz para a 1.21.1 coisas de versões mais novas do Minecraft: ferramentas de cobre, o jardim pálido, o ghast seco e mais.'
        ''
        'Cada ramo abaixo mostra uma novidade.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Picareta de cobre'; depois = 'Minecraft mais novo'; mod = @('vanillabackport'); d = @(
        'O cobre agora faz ferramentas e armadura. Aperte &eR&r na picareta de cobre para ver a receita.'
        ''
        'Objetivo: 1 picareta de cobre.'
    ); item = 'minecraft:copper_pickaxe' }
    @{ t = 'Espada de cobre'; depois = 'Picareta de cobre'; mod = @('vanillabackport'); d = @(
        'A espada de cobre também usa cobre. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 espada de cobre.'
    ); item = 'minecraft:copper_sword' }
    @{ t = 'Capacete de cobre'; depois = 'Espada de cobre'; mod = @('vanillabackport'); d = @(
        'A armadura de cobre começa pelo capacete. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 capacete de cobre.'
    ); item = 'minecraft:copper_helmet' }
    @{ t = 'Tocha de cobre'; depois = 'Capacete de cobre'; mod = @('vanillabackport'); d = @(
        'A &etocha de cobre&r é uma tocha nova. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 8 tochas de cobre.'
    ); item = 'minecraft:copper_torch'; q = 8 }
    @{ t = 'Baú de cobre'; depois = 'Tocha de cobre'; mod = @('vanillabackport'); d = @(
        'O &ebaú de cobre&r é um baú novo. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 baú de cobre.'
    ); item = 'minecraft:copper_chest' }
    @{ t = 'Jardim pálido'; depois = 'Minecraft mais novo'; mod = @('vanillabackport'); d = @(
        'O &ejardim pálido&r é uma floresta cinza e silenciosa. Ache uma e corte o &etronco de carvalho pálido&r.'
        ''
        'Objetivo: 8 troncos de carvalho pálido.'
    ); item = 'minecraft:pale_oak_log'; q = 8 }
    @{ t = 'Coração do rangedor'; depois = 'Jardim pálido'; mod = @('vanillabackport'); d = @(
        'O &ecoração do rangedor&r fica em árvores do jardim pálido e o &erangedor&r (monstro de madeira) vem dele. Aperte &eR&r no item para ver a receita.'
        ''
        '&cO rangedor só anda quando você não olha para ele.&r'
        ''
        'Objetivo: 1 coração do rangedor.'
    ); item = 'minecraft:creaking_heart' }
    @{ t = 'Prateleira nova'; depois = 'Minecraft mais novo'; mod = @('vanillabackport'); d = @(
        'A &eprateleira&r mostra itens na parede. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 prateleira de carvalho.'
    ); item = 'minecraft:oak_shelf' }
    @{ t = 'Folhas caídas'; depois = 'Prateleira nova'; opcional = $true; mod = @('vanillabackport'); d = @(
        'A &eserrapilheira&r enfeita o chão. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 8 serrapilheiras.'
    ); item = 'minecraft:leaf_litter'; q = 8 }
    @{ t = 'Ghast seco'; depois = 'Minecraft mais novo'; mod = @('vanillabackport'); d = @(
        'O &eghast seco&r é um bloco. Aperte &eR&r no item para ver a receita.'
        ''
        'Ponha ele na água: ele se hidrata e vira um &eGhast Feliz&r, que dá para montar com um arreio.'
        ''
        'Objetivo: 1 ghast seco.'
    ); item = 'minecraft:dried_ghast' }
    @{ t = 'Vilas e caminhos'; mod = @('mmv-moogs-missing-villages', 'mp-moogs-paths'); depois = 'Bússola de estruturas'; sub = 'Moog'; d = @(
        'Agora tem &evilas na selva, no pântano e na floresta escura&r. Também aparecem &ecaminhos de terra&r pelo mundo.'
        ''
        'Dica: aldeões cartógrafos podem vender mapas que apontam para essas vilas.'
        ''
        'Quando achar uma dessas vilas, clique em &aConcluir&r.'
    ) }
    @{ t = 'Acampar'; mod = @('lets-do-camping'); depois = 'Pé na estrada'; marco = $true; sub = "Let's Do Camping"; d = @(
        'O &eLet''s Do Camping&r traz barraca, mochila, grelha e marshmallow para viagens longas. Aperte &eR&r em cada item para ver a receita.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Barraca'; depois = 'Acampar'; d = @(
        'A &eBarraca&r é uma cama que você monta longe de casa. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Barraca Branca (ou de outra cor).'
    ); item = 'camping:tent_white' }
    @{ t = 'Mochila pequena'; depois = 'Barraca'; d = @(
        'A &eMochila Pequena&r guarda itens extras. Em &eControles&r tem a tecla &eAbrir mochila&r.'
        ''
        'Objetivo: 1 Mochila Pequena.'
    ); item = 'camping:small_backpack' }
    @{ t = 'Mochila de trilha'; depois = 'Mochila pequena'; d = @(
        'A &eMochila de Trilha&r guarda mais que a pequena. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Mochila de Trilha.'
    ); item = 'camping:large_backpack' }
    @{ t = 'Churrasqueira'; depois = 'Acampar'; d = @(
        'A &eGrelha&r assa comida: clique com o botão direito com a comida na mão. Ela precisa de calor por baixo. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Grelha.'
    ); item = 'camping:grill' }
    @{ t = 'Marshmallow assado'; depois = 'Churrasqueira'; forma = 'heart'; d = @(
        'Faça &eMarshmallow&r (aperte &eR&r para ver a receita) e toste na fogueira, esperando uns segundos.'
        ''
        'Objetivo: 1 Marshmallow Tostado.'
    ); item = 'camping:roasted_marshmallow' }
    @{ t = 'Repelente'; depois = 'Acampar'; opcional = $true; d = @(
        'Mosquitos picam e deixam você com coceira e mais fome. O &eRepelente de Mosquitos&r afasta os enxames. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Repelente de Mosquitos.'
    ); item = 'camping:mosquito_repellent' }
) }
