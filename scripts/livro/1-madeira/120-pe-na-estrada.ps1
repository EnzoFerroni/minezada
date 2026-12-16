@{ t = 'Pé na estrada'; g = 'Era da Madeira'; era = 1; icone = 'minecraft:compass'; sub = 'Ferramentas para explorar o mundo'; m = @(
    @{ t = 'Pé na estrada'; id = 'Explorar > Pé na estrada'; marco = $true; depois = ''; sub = 'Comece por aqui'; d = @(
        'O mundo tem vários &ebiomas&r e &eestruturas&r para descobrir. Os baús encontrados neles dão itens separados para cada jogador (&eLootr&r), então ninguém fica sem tesouro.'
        ''
        'Antes de sair, leve cama, comida, tochas e blocos. Use a tecla &eM&r para abrir o mapa e marcar o caminho de volta.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Saco de dormir'; id = 'Explorar > Saco de dormir'; marco = $true; item = 'comforts:sleeping_bag_white'; depois = 'Pé na estrada'; sub = 'Sono portátil'; d = @(
        'O &eSaco de Dormir&r deixa você dormir em qualquer lugar durante a viagem. Aperte &eR&r no item para ver a receita.'
        ''
        'Segure &eShift&r e clique com o botão direito no chão para colocar e dormir. Às vezes ele quebra depois de usar, e se não estiver com sono, espere um pouco.'
        ''
        'Objetivo: 1 Saco de Dormir.'
    ) }
    @{ t = 'Rede'; id = 'Explorar > Rede'; opcional = $true; item = 'comforts:hammock_white'; depois = 'Saco de dormir'; d = @(
        'O &ePano de Rede&r funciona como uma cama para descansar. Aperte &eR&r no item para ver a receita.'
        ''
        'Você também vai precisar de &eCorda e Prego&r para pendurar a rede. Depois de colocar, clique com o botão direito nela para deitar e leia o aviso se não puder descansar.'
        ''
        'Objetivo: 1 Pano de Rede.'
    ) }
    @{ t = 'Barraca de acampamento'; id = 'Explorar > Barraca'; marco = $true; item = 'camping:tent_white'; depois = 'Pé na estrada'; sub = 'Acampamento'; d = @(
        'Para viagens longas, o conjunto de acampamento traz barraca, mochila, grelha e marshmallow. Aperte &eR&r em cada item para ver a receita.'
        ''
        'A &eBarraca&r funciona como uma cama portátil para você montar e descansar quando estiver longe de casa.'
        ''
        'Objetivo: 1 Barraca Branca (ou de outra cor).'
    ) }
    @{ t = 'Mochila de trilha'; id = 'Explorar > Mochila de trilha'; item = 'camping:large_backpack'; depois = 'Barraca de acampamento'; d = @(
        'Durante a exploração, a &eMochila Pequena&r já ajuda a carregar itens extras, mas a &eMochila de Trilha&r guarda ainda mais que a pequena.'
        ''
        'Aperte &eR&r no item para ver a receita. Veja a tecla &eAbrir mochila&r em &eControles&r para usar.'
        ''
        'Objetivo: 1 Mochila de Trilha.'
    ) }
    @{ t = 'Grelha'; id = 'Explorar > Churrasqueira'; item = 'camping:grill'; depois = 'Barraca de acampamento'; d = @(
        'A &eGrelha&r serve para assar comida durante a viagem. Aperte &eR&r no item para ver a receita.'
        ''
        'Ela precisa de calor por baixo para funcionar. Depois de posicionar, clique com o botão direito na grelha segurando a comida na mão.'
        ''
        'Objetivo: 1 Grelha.'
    ) }
    @{ t = 'Marshmallow assado'; id = 'Explorar > Marshmallow assado'; opcional = $true; forma = 'heart'; item = 'camping:roasted_marshmallow'; depois = 'Grelha'; d = @(
        'Para um lanche rápido no acampamento, faça um &eMarshmallow&r apertando &eR&r no item para ver a receita.'
        ''
        'Depois, toste o marshmallow na fogueira e espere uns segundos até ficar pronto.'
        ''
        'Objetivo: 1 Marshmallow Tostado.'
    ) }
    @{ t = 'Repelente de mosquitos'; id = 'Explorar > Repelente'; opcional = $true; item = 'camping:mosquito_repellent'; depois = 'Barraca de acampamento'; d = @(
        'Ao viajar, mosquitos podem picar você e causar coceira e mais fome.'
        ''
        'O &eRepelente de Mosquitos&r afasta esses enxames para evitar o incômodo. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 Repelente de Mosquitos.'
    ) }
    @{ t = 'Bússola de biomas'; id = 'Explorar > Bússola de biomas'; item = 'naturescompass:naturescompass'; depois = 'Pé na estrada'; d = @(
        'A &eBússola da natureza&r aponta para qualquer bioma que você quiser encontrar. Aperte &eR&r no item para ver a receita.'
        ''
        'Clique com o botão direito no ar para abrir a lista, escolha o bioma, clique em buscar e siga a agulha.'
        ''
        'Objetivo: 1 Bússola da natureza.'
    ) }
    @{ t = 'Campos de cogumelo'; id = 'Explorar > Ilha de cogumelos'; bioma = 'minecraft:mushroom_fields'; mod = @('natures-compass'); depois = 'Bússola de biomas'; d = @(
        'Escolha &ecampos de cogumelo&r na bússola e siga a agulha até lá. Nesse bioma, monstros não nascem sozinhos.'
        ''
        'Se a busca falhar, ande para outro ponto e tente de novo, pois ela procura apenas em uma área ao seu redor.'
        ''
        'Objetivo: visitar os campos de cogumelo.'
    ) }
    @{ t = 'Bússola de estruturas'; id = 'Explorar > Bússola de estruturas'; item = 'explorerscompass:explorerscompass'; depois = 'Bússola de biomas'; d = @(
        'A &eBússola do Explorador&r localiza &eestruturas&r como vilas, templos, masmorras e castelos. Aperte &eR&r no item para ver a receita.'
        ''
        'Clique com o botão direito no ar para abrir a lista de estruturas disponíveis e iniciar a busca.'
        ''
        'Objetivo: 1 Bússola do Explorador.'
    ) }
    @{ t = 'Vilas e caminhos'; id = 'Explorar > Vilas e caminhos'; mod = @('mmv-moogs-missing-villages', 'mp-moogs-paths'); depois = 'Bússola de estruturas'; d = @(
        'O mundo agora tem &evilas na selva, no pântano e na floresta escura&r, além de &ecaminhos de terra&r pelo mundo.'
        ''
        'Aldeões cartógrafos podem vender mapas que apontam para essas vilas. Ao encontrar uma delas, finalize a tarefa.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Atlas de mapas'; id = 'Explorar > Atlas'; opcional = $true; item = 'map_atlases:atlas'; depois = 'Bússola de estruturas'; d = @(
        'O &eAtlas&r junta vários mapas em um único item. Aperte &eR&r no item para ver a receita e junte mapas nele na mesa de trabalho.'
        ''
        'Segurando ou na barra, ele mostra o mapa enquanto você anda. Também funciona no &eNether&r e no &eEnd&r, que têm o &eNether Atlas&r e o &eEnd Atlas&r.'
        ''
        'Objetivo: 1 Atlas.'
    ) }
    @{ t = 'Obelisco de teleporte'; id = 'Explorar > Waystone'; marco = $true; item = 'waystones:waystone'; depois = 'Pé na estrada'; sub = 'Teletransporte'; d = @(
        'Os &eobeliscos&r são pedras de teletransporte. Você pode achar um pelo mundo ou fazer o seu apertando &eR&r no item para ver a receita.'
        ''
        'Clique com o botão direito no obelisco para ativar. Depois, interaja com qualquer obelisco ativado e escolha o destino na lista.'
        ''
        'Objetivo: 1 obelisco.'
    ) }
    @{ t = 'Pedra de teleporte'; id = 'Explorar > Pedra de teleporte'; item = 'waystones:warp_stone'; depois = 'Obelisco de teleporte'; d = @(
        'A &ePedra de Teletransporte&r leva você até qualquer obelisco ativado, segurando o botão direito para escolher o destino.'
        ''
        'Outra opção é o &ePergaminho de Retorno&r, que volta ao último obelisco usado. Aperte &eR&r nos itens para ver as receitas e passe o mouse para ver detalhes.'
        ''
        'Objetivo: 1 Pedra de Teletransporte.'
    ) }
    @{ t = 'Placa de teleporte'; id = 'Explorar > Placa de teleporte'; opcional = $true; item = 'waystones:warp_plate'; depois = 'Pedra de teleporte'; d = @(
        'A &ePlaca de Teletransporte&r conecta dois lugares: pise em uma para sair na outra. Aperte &eR&r no item para ver a receita.'
        ''
        'Use um &eFragmento Adormecido&r para gerar um &eFragmento Sintonizado&r e ligar a placa ao destino. Passe o mouse nos fragmentos para ver a dica.'
        ''
        'Objetivo: 1 Placa de Teletransporte.'
    ) }
    @{ t = 'Mansão da floresta'; id = 'Explorar > Mansão da floresta'; estrutura = 'minecraft:mansion'; mod = @('explorers-compass'); depois = 'Bússola de estruturas'; d = @(
        'Use a &eBússola do Explorador&r para escolher a &emansão da floresta&r e seguir a busca. Ela fica longe e tem &eillagers&r dentro.'
        ''
        '&cLeve armadura, comida e armas:&r os illagers são fortes.'
        ''
        'Objetivo: achar uma mansão da floresta.'
    ) }
) }
