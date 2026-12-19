@{ t = 'Aether'; g = 'Dimensões'; era = 4; icone = 'aether:ambrosium_shard'; sub = 'Ilhas flutuantes e três masmorras'; m = @(
    @{ t = 'Mundo do Aether'; id = 'Aether > O que é o Aether'; marco = $true; depois = ''; sub = 'Comece por aqui'; d = @(
        '{image:aether:textures/item/materials/zanite_gemstone.png width:32 height:32 align:center}'
        ''
        'O &eAether&r é um mundo de ilhas flutuantes sobre as nuvens, com animais mansos, ferramentas próprias, armaduras e três masmorras com chefes.'
        ''
        'Aqui tudo fica no alto e os minérios têm nomes novos: &eAmbrósio&r, &eZanita&r e &eGravitita&r.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Chegar no Aether'; dim = 'aether:the_aether'; depois = 'Mundo do Aether'; d = @(
        'Faça uma moldura de &eglowstone&r no formato do portal do Nether e jogue um &ebalde de água&r dentro para acender o portal.'
        ''
        '&cCuidado:&r as ilhas flutuam sobre o vazio, então ande agachado (&eShift&r) nas bordas. O &eLivro de Lore&r explica itens do mod (aperte &eR&r nele no JEI para fazer outro).'
        ''
        'Objetivo: entrar no Aether.'
    ) }
    @{ t = 'Ferramentas do céu'; item = 'aether:holystone_pickaxe'; depois = 'Chegar no Aether'; d = @(
        'As ferramentas do Aether usam &eskyroot&r e &ePedra Sagrada&r. A &ePicareta de Skyroot&r dobra o que cai de Pedra Sagrada e Minério de Ambrósio.'
        ''
        'A &ePicareta de Pedra Sagrada&r minera Zanita e solta Fragmentos de Ambrósio às vezes. Aperte &eR&r nela no JEI para ver a receita.'
        ''
        'Objetivo: fazer a Picareta de Pedra Sagrada.'
    ) }
    @{ t = 'Ambrósio'; id = 'Aether > Ambrosium'; item = 'aether:ambrosium_shard'; q = 8; depois = 'Ferramentas do céu'; d = @(
        '{image:aether:textures/item/materials/ambrosium_shard.png width:32 height:32 align:center}'
        ''
        'O &eFragmento de Ambrósio&r vem do &eMinério de Ambrósio&r, o mais comum do Aether. Quebre com a &ePicareta de Skyroot&r para dobrar o que cai.'
        ''
        'Funciona como carvão no &eAltar&r e na &eIncubadora&r, e também cura um pouco de vida quando comido.'
        ''
        'Objetivo: 8 Fragmentos de Ambrósio.'
    ) }
    @{ t = 'Zanita'; id = 'Aether > Zanite'; item = 'aether:zanite_gemstone'; q = 3; depois = 'Ferramentas do céu'; d = @(
        'A &eGema de Zanita&r é o ferro do Aether, usada em ferramentas e armadura. Cai do &eMinério de Zanita&r, minerado com ferramenta de pedra.'
        ''
        'A &ePicareta de Zanita&r fica mais rápida conforme gasta, mas volta a ficar lenta depois de consertada.'
        ''
        'Objetivo: 3 Gemas de Zanita.'
    ) }
    @{ t = 'Moas e incubadora'; id = 'Aether > Ovo de moa'; conquista = 'aether:incubate_moa'; depois = 'Ferramentas do céu'; sub = 'Mansos e perigosos'; d = @(
        'As &emoas&r dão pulos no ar (azul 3, branca 4, &emoa preta&r 8) e viram montaria com uma &esela&r.'
        ''
        'Choque um ovo (o &eOvo de Moa Preto&r é raro) na &eIncubadora&r com &eTocha de Ambrósio&r (aperte &eR&r no JEI). O filhote come &ePétala de Aechor&r.'
        ''
        'Objetivo: incubar uma moa.'
    ) }
    @{ t = 'Porco voador'; opcional = $true; conquista = 'aether:mount_phyg'; depois = 'Moas e incubadora'; d = @(
        'O &ePhyg&r é um porco com asas que vive nas ilhas flutuantes do Aether. Ele é um dos animais mansos desse mundo.'
        ''
        'Quando encontrar um &ePhyg&r, coloque uma &esela&r nele usando o botão direito para montar.'
        ''
        'Objetivo: montar em um phyg.'
    ) }
    @{ t = 'Vila do Aether'; opcional = $true; estrutura = 'aether_villages:olympic_citadel'; depois = 'Moas e incubadora'; sub = 'Aether Villages'; d = @(
        'O addon &eAether Villages&r adiciona uma &ecidadela&r grande às ilhas flutuantes do Aether, com moradores e baús para explorar.'
        ''
        'Procure essa construção enquanto anda pelas ilhas acima das nuvens.'
        ''
        'Objetivo: achar a cidadela do Aether.'
    ) }
    @{ t = 'Altar'; marco = $true; item = 'aether:altar'; depois = 'Zanita'; sub = 'Encantar e consertar'; d = @(
        'O &eAltar&r serve para encantar itens e consertar armaduras no Aether. Ele usa &eFragmentos de Ambrósio&r como combustível para funcionar.'
        ''
        'Aperte &eR&r no &eAltar&r dentro do JEI para conferir os itens da receita.'
        ''
        'Objetivo: fazer o altar.'
    ) }
    @{ t = 'Gelo nos acessórios'; opcional = $true; conquista = 'aether:ice_accessory'; depois = 'Altar'; d = @(
        'O &eCongelador&r usa &ePedra de Gelo&r de combustível para congelar itens como aernuvens e baldes de água.'
        ''
        'Com o &eAnel de Gelo&r ou o &ePingente de Gelo&r, você congela água e lava onde pisa. Aperte &eR&r no anel no JEI para ver como fazer.'
        ''
        'Objetivo: fazer um acessório de gelo.'
    ) }
    @{ t = 'Gravitita'; id = 'Aether > Gravitite'; item = 'aether:enchanted_gravitite'; depois = 'Altar'; d = @(
        'O &eMinério de Gravitita&r é o mais raro do Aether e flutua para cima quando não há nada em cima dele.'
        ''
        'Coloque o minério no &eAltar&r com &eFragmento de Ambrósio&r para obter &eGravitita Encantada&r, usada em ferramentas e armaduras.'
        ''
        'Objetivo: 1 Gravitita Encantada.'
    ) }
    @{ t = 'Armadura de Moa'; opcional = $true; item = 'aether_protect_your_moa:iron_moa_armor'; depois = 'Moas e incubadora'; sub = 'Protect Your Moa'; d = @(
        'O addon &eProtect Your Moa&r permite equipar armaduras na sua moa, de couro até Gravitita. Aperte &eR&r na armadura no JEI para ver o que ela leva.'
        ''
        'A &eArmadura de Gravitita para Moas&r protege e ainda aumenta os pulos que a moa consegue dar.'
        ''
        'Objetivo: fazer 1 Armadura de Ferro para Moas.'
    ) }
    @{ t = 'Slider'; marco = $true; forma = 'diamond'; mata = 'aether:slider'; depois = 'Gravitita'; sub = 'Masmorra de bronze'; d = @(
        'A &eMasmorra de Bronze&r é a primeira do Aether. &cCuidado:&r as salas têm armadilhas, então leve armadura boa, comida e uma picareta.'
        ''
        'O chefe &eSlider&r desliza pela sala: desvie dos avanços, troque de ferramenta se o jogo avisar e use a &eChave de Bronze&r no &eBaú do Tesouro&r.'
        ''
        'Objetivo: derrotar o Slider.'
    ) }
    @{ t = 'Martelo dos deuses'; opcional = $true; item = 'aether:hammer_of_kingbdogz'; depois = 'Slider'; d = @(
        'O &eMartelo de Kingbdogz&r pode ser achado na &eMasmorra de Bronze&r. Vale guardar essa arma depois de enfrentar a primeira masmorra, pois ela atira projéteis pesados nos inimigos.'
        ''
        'Objetivo: ter o martelo.'
    ) }
    @{ t = 'Rainha Valquíria'; marco = $true; forma = 'diamond'; mata = 'aether:valkyrie_queen'; depois = 'Slider'; sub = 'Masmorra de prata'; d = @(
        'Na &eMasmorra de Prata&r, leve armadura boa, escudo, comida, poções de cura e a &eLança de Valquíria&r pega na de bronze.'
        ''
        'Derrote a &eRainha Valquíria&r pela &eChave de Prata&r do &eBaú do Tesouro&r; lá também há &ePedra de Regeneração&r e equipamento de Valquíria.'
        ''
        'Objetivo: derrotar a Rainha Valquíria.'
    ) }
    @{ t = 'Espírito do Sol'; marco = $true; forma = 'diamond'; mata = 'aether:sun_spirit'; depois = 'Rainha Valquíria'; sub = 'Masmorra de ouro'; d = @(
        'A &eMasmorra de Ouro&r é a última e mais difícil. &cCuidado:&r leve armadura boa, comida e poções.'
        ''
        'O &eEspírito do Sol&r atira cristais de fogo e gelo e só leva dano congelado (o jogo avisa). Solta a &eChave de Ouro&r e o &eAltar do Sol&r.'
        ''
        'Objetivo: derrotar o Espírito do Sol.'
    ) }
    @{ t = 'Dormir no céu'; conquista = 'aether:aether_sleep'; depois = 'Espírito do Sol'; d = @(
        'Antes da luta com o &eEspírito do Sol&r, o Aether fica em dia eterno. Depois que você vence, a noite volta.'
        ''
        'A &eCama de Skyroot&r (lã e tábuas de skyroot; aperte &eR&r no JEI) marca o ponto de volta de dia e pula a noite. Não funciona perto de monstros.'
        ''
        'Objetivo: dormir no Aether.'
    ) }
    @{ t = 'Armadura de fênix'; opcional = $true; conquista = 'aether:phoenix_armor'; depois = 'Espírito do Sol'; d = @(
        'A &eArmadura de Fênix&r vem da &eMasmorra de Ouro&r. Com o conjunto completo, você ganha resistência ao fogo e consegue nadar na lava.'
        ''
        '&cCuidado:&r ficar na água por tempo suficiente transforma a armadura em obsidiana.'
        ''
        'Objetivo: conseguir a armadura de fênix.'
    ) }
    @{ t = 'Sobre o Deep Aether'; id = 'Deep Aether > O que é o Deep Aether'; marco = $true; depois = 'Mundo do Aether'; sub = 'Comece por aqui'; d = @(
        '{image:deep_aether:textures/item/skyjade.png width:32 height:32 align:center}'
        ''
        'O &eDeep Aether&r adiciona ao Aether &ebiomas novos&r, criaturas, um metal chamado &eJade Celeste&r, uma masmorra de latão e armaduras.'
        ''
        'Tudo fica no mesmo mundo do Aether: basta entrar pelo mesmo portal.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Explorar o Aether'; id = 'Deep Aether > Explorar o Aether'; conquista = 'deep_aether:explore_aether'; depois = 'Sobre o Deep Aether'; d = @(
        'Explore o Aether e visite todos os biomas: os de skyroot do Aether original (Floresta, Bosque, Campo e Mata de Skyroot) e os do Deep Aether (Floresta Brilhariso, Campos de Lavandérea, Floresta Brilhariso Azul, Floresta Brilhariso Mítica e Bosque Dourado).'
        ''
        'Ao completar a lista, você libera a conquista &aAtrações Paradisíacas&r.'
        ''
        'Objetivo: visitar todos os biomas do Aether.'
    ) }
    @{ t = 'Skyjade'; id = 'Deep Aether > Skyjade'; marco = $true; item = 'deep_aether:skyjade'; q = 4; depois = 'Explorar o Aether'; sub = 'Metal novo'; d = @(
        'O &eMinério de Jade Celeste&r é raro. Quebre esse minério com uma picareta de &eferro&r ou superior para coletar a &eJade Celeste&r.'
        ''
        'Se tiver dificuldade para achar, aperte &eU&r na &eJade Celeste&r no JEI para ver de onde ela vem.'
        ''
        'Objetivo: 4 Jades Celestes.'
    ) }
    @{ t = 'Ferramentas de skyjade'; id = 'Deep Aether > Ferramentas de skyjade'; item = 'deep_aether:skyjade_pickaxe'; depois = 'Skyjade'; d = @(
        'A &ePicareta de Jade Celeste&r minera pedra mais rápido que a de diamante, mas fica mais lenta conforme gasta.'
        ''
        'Aperte &eR&r na &ePicareta de Jade Celeste&r no JEI para ver os materiais da receita.'
        ''
        'Objetivo: fazer a Picareta de Jade Celeste.'
    ) }
    @{ t = 'Armadura de skyjade'; id = 'Deep Aether > Armadura de skyjade'; opcional = $true; item = 'deep_aether:skyjade_chestplate'; depois = 'Ferramentas de skyjade'; d = @(
        'O &ePeitoral de Jade Celeste&r protege bastante, mas tem pouca durabilidade e perde proteção conforme se gasta.'
        ''
        'Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer o Peitoral de Jade Celeste.'
    ) }
    @{ t = 'Chefe da tempestade'; id = 'Deep Aether > Chefe da tempestade'; marco = $true; conquista = 'deep_aether:brass_dungeon'; forma = 'diamond'; depois = 'Ferramentas de skyjade'; sub = 'A masmorra do Deep Aether'; d = @(
        'Entre na &eMasmorra de Latão&r para enfrentar o chefe &eOlho da Tempestade&r. &cCuidado:&r leve armadura boa, comida e poções.'
        ''
        'Ao vencer o chefe, ele solta a &eChave de Latão&r, que abre o &eBaú do Tesouro de Latão&r, e libera a conquista &aRei da Tempestade&r.'
        ''
        'Objetivo: vencer o Olho da Tempestade.'
    ) }
    @{ t = 'Armadura de tempestade'; id = 'Deep Aether > Armadura de tempestade'; opcional = $true; item = 'deep_aether:stormforged_chestplate'; depois = 'Chefe da tempestade'; d = @(
        'A armadura da tempestade melhora peças de Jade Celeste em uma mesa de ferraria usando o &eMolde de Ferraria&r da tempestade e uma &eChapa de Aço dos Ventos&r.'
        ''
        'Ela nega quase toda a repulsão recebida e empurra quem ataca você. Aperte &eR&r no &ePeitoral da Tempestade&r no JEI para ver a receita.'
        ''
        'Objetivo: ter o Peitoral da Tempestade.'
    ) }
    @{ t = 'Lingote de stratus'; id = 'Deep Aether > Lingote de stratus'; marco = $true; item = 'deep_aether:stratus_ingot'; depois = 'Chefe da tempestade'; sub = 'O metal final'; d = @(
        'O &eLingote de Stratus&r é o metal final, feito com &eFragmentos de Stratus&r, Gravitita e &eAeronuvem Cromática&r.'
        ''
        'Os Fragmentos vêm de &eDetritos Divinos&r, raros dentro de nuvens. A Aeronuvem Cromática vem de uma &eAeronuvem Esterlina&r, perto do limite de altura, encantada no Altar. Aperte &eR&r no lingote no JEI para ver tudo.'
        ''
        'Objetivo: 1 Lingote de Stratus.'
    ) }
    @{ t = 'Armadura de stratus'; id = 'Deep Aether > Armadura de stratus'; conquista = 'deep_aether:stratus_armor'; depois = 'Lingote de stratus'; d = @(
        'A armadura de Stratus melhora a armadura de Gravitita. Em uma mesa de ferraria, junte a peça de Gravitita, o &eLingote de Stratus&r e o &eMolde de Ferraria&r de Stratus.'
        ''
        'O molde fica nas Masmorras de Ouro do Aether. Com o conjunto completo, você ganha a conquista &aCubra-me de Nuvens&r.'
        ''
        'Objetivo: ter a armadura de stratus completa.'
    ) }
    @{ t = 'Campeão do Aether'; id = 'Deep Aether > Campeão do Aether'; marco = $true; conquista = 'deep_aether:aether_champion'; forma = 'diamond'; depois = 'Armadura de stratus'; sub = 'Fim do Deep Aether'; d = @(
        'A conquista &aCampeão do Aether&r pede derrotar &etodos os chefes do Aether sem sofrer nenhum ataque&r.'
        ''
        'Vá bem preparado e use um escudo para evitar golpes.'
        ''
        'Objetivo: virar campeão do Aether.'
    ) }
) }
