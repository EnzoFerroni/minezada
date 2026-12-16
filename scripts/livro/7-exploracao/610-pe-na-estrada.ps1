@{ t = 'Pé na estrada'; g = 'Exploração'; era = 1; icone = 'minecraft:compass'; sub = 'Ferramentas para viajar e arqueologia'; m = @(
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
    @{ t = 'Bússola de estruturas'; id = 'Explorar > Bússola de estruturas'; item = 'explorerscompass:explorerscompass'; depois = 'Bússola de biomas'; d = @(
        'A &eBússola do Explorador&r localiza &eestruturas&r como vilas, templos, masmorras e castelos. Aperte &eR&r no item para ver a receita.'
        ''
        'Clique com o botão direito no ar para abrir a lista de estruturas disponíveis e iniciar a busca.'
        ''
        'Objetivo: 1 Bússola do Explorador.'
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
    @{ t = 'Corda'; id = 'Construir 2: enfeites e blocos > Corda'; item = 'supplementaries:rope'; q = 16; depois = 'Pé na estrada'; d = @(
        'A &ecorda&r do Supplementaries serve para subir e descer em buracos fundos, usando a própria corda.'
        'Ela sai de 3 linhas de linho (flax), uma em cima da outra, e rende 3 cordas por receita.'
        ''
        'Objetivo: 16 cordas.'
    ) }
    @{ t = 'Estilingue'; id = 'Construir 2: enfeites e blocos > Estilingue'; opcional = $true; item = 'supplementaries:slingshot'; depois = 'Pé na estrada'; sub = 'Supplementaries'; d = @(
        'O &eestilingue&r atira itens e usa 2 fios, 1 pele de coelho, 1 bola de gosma e 3 gravetos na receita.'
        'Aperte &eR&r para ver o desenho e passe o mouse sobre o &eestilingue&r para ler as dicas dele.'
        ''
        'Objetivo: 1 estilingue.'
    ) }
    @{ t = 'Aljava'; id = 'Construir 2: enfeites e blocos > Aljava'; opcional = $true; item = 'supplementaries:quiver'; depois = 'Pé na estrada'; sub = 'Supplementaries'; d = @(
        'A &ealjava&r guarda vários tipos de flecha e usa a tecla &eAlt + V&r.'
        'Ela não tem receita, então ache em baús de masmorra e de mansão, ou com pilhagens (pillagers).'
        ''
        'Objetivo: 1 aljava.'
    ) }
    @{ t = 'Pincel de ferro'; id = 'Explorar > Escova de ferro'; marco = $true; item = 'betterarcheology:iron_brush'; depois = 'Pé na estrada'; sub = 'Better Archeology'; d = @(
        'O mod &eBetter Archeology&r amplia a arqueologia no jogo, permitindo escovar blocos suspeitos para encontrar tesouros.'
        ''
        'Aperte &eR&r no &ePincel de Ferro&r para ver a receita. Para usar, segure o botão direito sobre o bloco suspeito.'
        ''
        'Objetivo: 1 Pincel de Ferro.'
    ) }
    @{ t = 'Fragmentos de artefato'; id = 'Explorar > Cacos de artefato'; item = 'betterarcheology:artifact_shards'; depois = 'Pincel de ferro'; d = @(
        'Use o pincel para escovar blocos suspeitos de arqueologia, como areia suspeita e cascalho suspeito, segurando o botão direito.'
        ''
        'Com sorte, você vai encontrar &eFragmentos de Artefato&r escondidos dentro desses blocos.'
        ''
        'Objetivo: 1 Fragmentos de Artefato.'
    ) }
    @{ t = 'Bancada arqueológica'; id = 'Explorar > Mesa de arqueologia'; marco = $true; item = 'betterarcheology:archeology_table'; depois = 'Fragmentos de artefato'; d = @(
        'A &eBancada Arqueológica&r serve para identificar artefatos. Aperte &eR&r no item para ver a receita de fabricação.'
        ''
        'Junte seus fragmentos em um &eArtefato Não Identificado&r (aperte &eR&r nele para ver como) e coloque na &eBancada Arqueológica&r com o botão direito para identificar.'
        ''
        'Objetivo: 1 Bancada Arqueológica.'
    ) }
    @{ t = 'Totem do crescimento'; id = 'Explorar > Totem do crescimento'; opcional = $true; item = 'betterarcheology:growth_totem'; depois = 'Bancada arqueológica'; d = @(
        'Quando colocado, o &eTotem do Crescimento&r acelera o crescimento das plantas próximas a ele.'
        ''
        'Aperte &eR&r no item para descobrir como obter e aperte &eU&r para ver mais detalhes sobre o uso.'
        ''
        'Objetivo: 1 Totem do Crescimento.'
    ) }
    @{ t = 'Portal Gun'; id = 'Utilidades 2: trocas, vilas e música > Portal gun'; opcional = $true; item = 'aperture_innovations:portal_gun'; depois = 'Pé na estrada'; sub = 'Aperture Innovations'; d = @(
        'A &ePortal Gun&r atira dois portais para você atravessar de um para o outro, e a dica mostra &eEnergy&r porque ela usa energia.'
        ''
        'A receita usa &eestrela do Nether&r, &elingote de netherita&r, &eolho do Ender&r, &efragmentos de ametista&r e &elingotes de ferro&r. Aperte &eR&r para ver.'
        ''
        'Objetivo: fazer a &ePortal Gun&r.'
    ) }
    @{ t = 'Botas de queda'; id = 'Utilidades 2: trocas, vilas e música > Botas de queda longa'; item = 'aperture_innovations:long_fall_boots'; depois = 'Portal Gun'; d = @(
        'As &eBotas de Queda Longa&r combinam com a Portal Gun, evitam dano de &cqueda&r e também usam energia.'
        ''
        'A receita leva &ebotas de netherita&r, 2 &eblocos de ferro&r, 2 &elingotes de ferro&r e 2 &elãs pretas&r. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer as &eBotas de Queda Longa&r.'
    ) }
) }
