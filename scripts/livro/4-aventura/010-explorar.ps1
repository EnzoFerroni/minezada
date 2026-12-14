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
        'A &eBússola da natureza&r aponta para o bioma que você escolher. Aperte &eR&r no item para ver a receita: ela leva uma bússola comum, mudas e troncos.'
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
        'A &eBússola do Explorador&r faz o mesmo com &eestruturas&r: vilas, templos, masmorras e castelos. Aperte &eR&r no item para ver a receita: ela leva uma bússola comum, teia de aranha e tijolos de pedra rachados.'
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
        'O &eAtlas&r junta mapas em um livro e mostra um minimapa na tela. Aperte &eR&r no item para ver a receita: ela leva um livro e uma bola de slime ou um frasco de mel.'
        ''
        'Deixe o atlas na &ebarra de itens&r (a faixa de baixo da tela). É lá que ele funciona.'
        ''
        'Objetivo: 1 Atlas.'
    ); item = 'map_atlases:atlas' }
    @{ t = 'Atlas na mão secundária'; depois = 'Atlas'; mod = @('map-atlases-forge'); opcional = $true; d = @(
        'Com o atlas na barra de itens, o minimapa aparece na tela enquanto você anda.'
        ''
        'Para guardar mapas nele, junte o atlas e mapas na mesa de trabalho. Em &eControles&r tem teclas do atlas, como abrir o mapa e marcar um ponto.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Atlas em outra dimensão'; depois = 'Atlas na mão secundária'; mod = @('map-atlases-forge'); opcional = $true; d = @(
        'Leve o atlas para o &eNether&r ou o &eEnd&r, mantenha ele na barra de itens e faça mapas lá também.'
        ''
        'Passe o mouse sobre o atlas para ver quantos mapas ele tem.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Waystone'; depois = 'Pé na estrada'; marco = $true; sub = 'Waystones'; d = @(
        'Os &eobeliscos&r (waystones) são pedras de teletransporte. Ache um em uma vila ou faça o seu: aperte &eR&r no item para ver a receita, que leva uma Pedra de Teletransporte.'
        ''
        'Clique com o botão direito no obelisco para ativar. Depois, em qualquer obelisco ativado, escolha o destino na lista.'
        ''
        'Objetivo: 1 obelisco.'
    ); item = 'waystones:waystone' }
    @{ t = 'Pergaminho de volta'; depois = 'Waystone'; d = @(
        'O &ePergaminho de Retorno&r é feito com papel, tinta e pepitas de ouro: aperte &eR&r no item para ver a receita.'
        ''
        'Segure o botão direito até a barra encher para usar. Passe o mouse sobre o item para ver o destino.'
        ''
        'Objetivo: 1 Pergaminho de Retorno.'
    ); item = 'waystones:return_scroll' }
    @{ t = 'Pedra de teleporte'; depois = 'Waystone'; d = @(
        'A &ePedra de Teletransporte&r leva você a um obelisco que você já ativou. Aperte &eR&r no item para ver a receita.'
        ''
        'Segure o botão direito para usar e escolha o destino na lista. Ela gasta durabilidade e tem tempo de recarga.'
        ''
        'Objetivo: 1 Pedra de Teletransporte.'
    ); item = 'waystones:warp_stone' }
    @{ t = 'Placa de teleporte'; depois = 'Pedra de teleporte'; opcional = $true; d = @(
        'A &ePlaca de Teletransporte&r liga dois pontos: pise em uma e saia na outra. Aperte &eR&r no item para ver a receita.'
        ''
        'Para ligar duas placas, coloque um &eDormant Shard&r em uma delas, leve o fragmento já sintonizado até a outra e coloque lá. Passe o mouse sobre o fragmento para ver a dica.'
        ''
        'Objetivo: 1 Placa de Teletransporte.'
    ); item = 'waystones:warp_plate' }
    @{ t = 'Saco de dormir'; depois = 'Pé na estrada'; marco = $true; sub = 'Comforts'; d = @(
        'O &eSaco de Dormir&r deixa você dormir em qualquer lugar. Aperte &eR&r no item para ver a receita: é só lã.'
        ''
        'Segure &eShift&r e clique com o botão direito no chão para colocar. Ele tenta dormir sozinho.'
        ''
        '&7Às vezes o saco quebra depois de usar. Se aparecer "ainda não está com sono", espere um pouco.'
        ''
        'Objetivo: 1 Saco de Dormir.'
    ); item = 'comforts:sleeping_bag_white' }
    @{ t = 'Rede'; depois = 'Saco de dormir'; d = @(
        'O &ePano de Rede&r é a cama de dia. Aperte &eR&r no item para ver a receita.'
        ''
        'Para colocar, você precisa de &eCorda e Prego&r no inventário. Se aparecer aviso de horário, leia o que ele pede.'
        ''
        'Objetivo: 1 Pano de Rede.'
    ); item = 'comforts:hammock_white' }
    @{ t = 'Corda e prego'; depois = 'Rede'; d = @(
        'A &eCorda e Prego&r é usada para colocar a rede. Aperte &eR&r no item para ver a receita: leva barbante e ferro.'
        ''
        'Objetivo: 1 Corda e Prego.'
    ); item = 'comforts:rope_and_nail' }
    @{ t = 'Cochilo na rede'; depois = 'Corda e prego'; mod = @('comforts'); opcional = $true; d = @(
        'Coloque o pano de rede e clique com o botão direito nele para deitar. Se o jogo disser que você não pode descansar agora, leia o aviso: ele diz o motivo.'
        ''
        'Quando acordar, clique em &aConcluir&r.'
    ) }
    @{ t = 'Escova de ferro'; depois = 'Pé na estrada'; marco = $true; sub = 'Better Archeology'; d = @(
        'O &eBetter Archeology&r deixa a arqueologia maior. Escove &eterra fossilífera&r e areia ou cascalho suspeitos para achar tesouros. Aperte &eR&r na Iron Brush para ver a receita: pena, ferro e graveto.'
        ''
        'Segure o botão direito sobre o bloco para escovar.'
        ''
        'Objetivo: 1 Iron Brush.'
    ); item = 'betterarcheology:iron_brush' }
    @{ t = 'Cacos de artefato'; depois = 'Escova de ferro'; d = @(
        'Escove blocos suspeitos (areia do deserto, cascalho da planície, areia vermelha, areia debaixo dágua) e a &eterra fossilífera&r. Às vezes saem &eArtifact Shards&r.'
        ''
        'Objetivo: 1 Artifact Shards.'
    ); item = 'betterarcheology:artifact_shards' }
    @{ t = 'Mesa de arqueologia'; depois = 'Cacos de artefato'; d = @(
        'A &eArcheology Table&r identifica os artefatos. Aperte &eR&r no item para ver a receita: leva uma escova, cacos e tábuas.'
        ''
        'Objetivo: 1 Archeology Table.'
    ); item = 'betterarcheology:archeology_table' }
    @{ t = 'Artefato identificado'; depois = 'Mesa de arqueologia'; mod = @('better-archeology'); d = @(
        'Junte 9 cacos na mesa de trabalho para fazer um &eUnidentified Artifact&r.'
        ''
        'Ponha ele na &eArcheology Table&r (botão direito) e pegue o resultado. Alguns dão livros com encantamentos novos.'
        ''
        'Quando identificar um, clique em &aConcluir&r.'
    ) }
    @{ t = 'Totem do crescimento'; depois = 'Artefato identificado'; opcional = $true; d = @(
        'O &eTotem of Growth&r não tem receita: ele aparece no mundo, entre ruínas. Perto dele, plantas crescem mais rápido.'
        ''
        'Aperte &eU&r no item para ver mais.'
        ''
        'Objetivo: 1 Totem of Growth.'
    ); item = 'betterarcheology:growth_totem' }
    @{ t = 'Chapéus'; depois = 'Pé na estrada'; mod = @('hats-renewed'); opcional = $true; sub = 'Hats Renewed'; d = @(
        'O &eHats Renewed&r tem centenas de chapéus que enfeitam o seu personagem. Derrote bichos para desbloquear o chapéu deles.'
        ''
        'Abra o menu com a tecla &eOpen Hats Menu&r (veja em Controles, categoria Hats) e clique em &eEquip&r.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Coleção de chapéus'; depois = 'Chapéus'; mod = @('hats-renewed'); opcional = $true; d = @(
        'No menu dos chapéus, veja a raridade de cada um (comum, incomum, raro, épico e lendário). Junte chapéus de cinco bichos diferentes.'
        ''
        'Quando tiver os cinco, clique em &aConcluir&r.'
    ) }
    @{ t = 'Chapéu de mob raro'; depois = 'Coleção de chapéus'; mod = @('hats-renewed'); opcional = $true; d = @(
        'Derrote um bicho difícil, como um chefe ou um monstro do Nether, para tentar desbloquear o chapéu dele. Depois use ele no menu.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Minecraft mais novo'; depois = 'Pé na estrada'; mod = @('vanillabackport'); marco = $true; sub = 'Vanilla Backport'; d = @(
        'O pack traz para a 1.21.1 coisas de versões mais novas do Minecraft: ferramentas de cobre, o jardim pálido, o ghast feliz e mais.'
        ''
        'Cada ramo abaixo mostra uma novidade.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Picareta de cobre'; depois = 'Minecraft mais novo'; mod = @('vanillabackport'); d = @(
        'O cobre agora faz ferramentas e armadura. Aperte &eR&r na &eCopper Pickaxe&r para ver a receita.'
        ''
        'Objetivo: 1 Copper Pickaxe.'
    ); item = 'minecraft:copper_pickaxe' }
    @{ t = 'Espada de cobre'; depois = 'Picareta de cobre'; mod = @('vanillabackport'); d = @(
        'A &eCopper Sword&r também usa cobre. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Copper Sword.'
    ); item = 'minecraft:copper_sword' }
    @{ t = 'Capacete de cobre'; depois = 'Espada de cobre'; mod = @('vanillabackport'); d = @(
        'A armadura de cobre começa pelo &eCopper Helmet&r. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Copper Helmet.'
    ); item = 'minecraft:copper_helmet' }
    @{ t = 'Tocha de cobre'; depois = 'Capacete de cobre'; mod = @('vanillabackport'); d = @(
        'A &eCopper Torch&r é feita com pepita de cobre, carvão e graveto. Ela rende 4 por receita. Aperte &eR&r no item para ver como.'
        ''
        'Objetivo: 8 Copper Torch.'
    ); item = 'minecraft:copper_torch'; q = 8 }
    @{ t = 'Baú de cobre'; depois = 'Tocha de cobre'; mod = @('vanillabackport'); d = @(
        'O &eCopper Chest&r é um baú feito de lingotes de cobre ao redor de um baú comum. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Copper Chest.'
    ); item = 'minecraft:copper_chest' }
    @{ t = 'Jardim pálido'; depois = 'Minecraft mais novo'; mod = @('vanillabackport'); d = @(
        'O &ejardim pálido&r é uma floresta cinza e silenciosa. Ache uma e corte o &eTronco de Carvalho Pálido&r.'
        ''
        'Objetivo: 8 Tronco de Carvalho Pálido.'
    ); item = 'minecraft:pale_oak_log'; q = 8 }
    @{ t = 'Coração do rangedor'; depois = 'Jardim pálido'; mod = @('vanillabackport'); d = @(
        'O &eCoração de Rangente&r fica em árvores do jardim pálido e os &eRangentes&r (monstros de madeira) vêm dele. Também dá para fazer um: aperte &eR&r no item para ver a receita.'
        ''
        '&cO Rangente só anda quando você não olha para ele.&r'
        ''
        'Objetivo: 1 Coração de Rangente.'
    ); item = 'minecraft:creaking_heart' }
    @{ t = 'Prateleira nova'; depois = 'Minecraft mais novo'; mod = @('vanillabackport'); d = @(
        'A &eprateleira&r (Oak Shelf) mostra itens na parede. Aperte &eR&r no item para ver a receita: leva troncos descascados.'
        ''
        'Objetivo: 1 Oak Shelf.'
    ); item = 'minecraft:oak_shelf' }
    @{ t = 'Folhas caídas'; depois = 'Prateleira nova'; opcional = $true; mod = @('vanillabackport'); d = @(
        'A &eSerrapilheira&r enfeita o chão. Para fazer, derreta folhas na fornalha. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 8 Serrapilheira.'
    ); item = 'minecraft:leaf_litter'; q = 8 }
    @{ t = 'Ghast seco'; depois = 'Minecraft mais novo'; mod = @('vanillabackport'); d = @(
        'O &eGhast Seco&r é um bloco que você faz com lágrimas de ghast e areia de almas. Aperte &eR&r no item para ver a receita.'
        ''
        'Ponha ele na água: ele se hidrata e vira um &eGhast Feliz&r, que dá para montar com um arreio.'
        ''
        'Objetivo: 1 Ghast Seco.'
    ); item = 'minecraft:dried_ghast' }
    @{ t = 'Vilas e caminhos'; mod = @('mmv-moogs-missing-villages', 'mp-moogs-paths'); depois = 'Bússola de estruturas'; sub = 'Moog'; d = @(
        'Agora tem &evilas na selva, no pântano e na floresta escura&r. Também aparecem &ecaminhos de terra&r pelo mundo.'
        ''
        'Dica: aldeões cartógrafos podem vender mapas que apontam para essas vilas.'
        ''
        'Quando achar uma dessas vilas, clique em &aConcluir&r.'
    ) }
    @{ t = 'Acampar'; mod = @('lets-do-camping'); depois = 'Pé na estrada'; marco = $true; sub = "Let's Do Camping"; d = @(
        'O &eLets Do Camping&r traz barraca, mochila, churrasqueira e marshmallow para viagens longas. Aperte &eR&r em cada item para ver a receita.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Barraca'; depois = 'Acampar'; d = @(
        'A &eTenda&r (Tent) é uma cama que você monta longe de casa. É feita com lã e gravetos. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 tenda (White Tent ou outra cor).'
    ); item = 'camping:tent_white' }
    @{ t = 'Mochila pequena'; depois = 'Barraca'; d = @(
        'A &eSmall Backpack&r guarda itens extras. Clique com o botão direito no chão para colocar, ou equipe nas costas pelo Curios (espaço &eback&r).'
        ''
        'Objetivo: 1 Small Backpack.'
    ); item = 'camping:small_backpack' }
    @{ t = 'Mochila de trilha'; depois = 'Mochila pequena'; d = @(
        'A &eHiking Backpack&r guarda mais. Ela vem da mochila pequena melhorada com saco de dormir, ferro e couro. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: 1 Hiking Backpack.'
    ); item = 'camping:large_backpack' }
    @{ t = 'Churrasqueira'; depois = 'Acampar'; d = @(
        'A &eGrill&r assa carne. Aperte &eR&r no item para ver a receita: leva uma fogueira e ferro. Ponha carne crua nela.'
        ''
        'Objetivo: 1 Grill.'
    ); item = 'camping:grill' }
    @{ t = 'Marshmallow assado'; depois = 'Churrasqueira'; forma = 'heart'; d = @(
        'Faça &eMarshmallow&r com açúcar e ovo (aperte &eR&r para ver) e asse na fogueira, esperando uns segundos.'
        ''
        'Objetivo: 1 Roasted Marshmallow.'
    ); item = 'camping:roasted_marshmallow' }
    @{ t = 'Repelente'; depois = 'Acampar'; opcional = $true; d = @(
        'O &eMosquito Repellent&r é feito com frasco de vidro, frutinha doce e samambaia. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Mosquito Repellent.'
    ); item = 'camping:mosquito_repellent' }
) }
