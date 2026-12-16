@{ t = 'O End e dragões'; g = 'Era do End'; era = 5; icone = 'minecraft:dragon_egg'; sub = 'Rumo ao End, às cidades flutuantes e à criação de dragões'; m = @(
    @{ t = 'Olhos de ender'; id = 'Dimensões > Olhos de ender'; item = 'minecraft:ender_eye'; q = 12; depois = ''; d = @(
        'O &eOlho de Ender&r aponta o caminho até o portal do End. Passe o cursor sobre ele no JEI e aperte &eR&r para ver os materiais necessários.'
        ''
        'O portal usa até 12 olhos. Leve alguns extras, pois eles podem quebrar ao serem jogados.'
        ''
        'Objetivo: 12 olhos de ender.'
    ) }
    @{ t = 'Seguir o olho'; id = 'Nether e End > Seguir o olho'; conquista = 'minecraft:story/follow_ender_eye'; depois = 'Olhos de ender'; d = @(
        'Com o &eOlho de Ender&r na mão, use o botão direito para jogá-lo no ar. Ele voa na direção da fortaleza onde fica o portal do End.'
        ''
        'Se precisar conferir a receita, aperte &eR&r sobre o item no JEI.'
        ''
        'Objetivo: seguir um olho de ender.'
    ) }
    @{ t = 'Fortaleza do End'; id = 'Nether e End > Fortaleza do End'; estrutura = 'betterstrongholds:stronghold'; depois = 'Seguir o olho'; sub = 'Caminho do dragão'; d = @(
        'A fortaleza fica embaixo da terra, no mundo normal, em uma versão maior do mod YUNG''s Better Strongholds.'
        ''
        'Continue usando o &eOlho de Ender&r para achar o lugar certo e desça até o fundo para encontrar o portal do End.'
        ''
        'Objetivo: achar a fortaleza do End.'
    ) }
    @{ t = 'Entrar no End'; id = 'Dimensões > End'; marco = $true; dim = 'minecraft:the_end'; depois = 'Fortaleza do End'; sub = 'O fim do jogo normal'; d = @(
        'Coloque um &eOlho de Ender&r em cada moldura vazia do portal com o botão direito e pule dentro quando ele abrir.'
        ''
        '&cCuidado:&r o End tem ilhas soltas sobre o vazio. Leve muitos blocos, arco, flechas e poções.'
        ''
        'Objetivo: entrar no End.'
    ) }
    @{ t = 'Nova ilha do dragão'; id = 'Nether e End > Ilha do dragão nova'; opcional = $true; mod = @('yungs-better-end-island'); depois = 'Entrar no End'; sub = 'YUNG''s Better End Island'; d = @(
        'O mod YUNG''s Better End Island reformula a ilha do dragão no End, trazendo um visual diferente para o lugar.'
        ''
        'Quando atravessar o portal e chegar ao End, olhe em volta para explorar a nova ilha.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Dragão do Ender'; id = 'Nether e End > Dragão do Ender'; marco = $true; forma = 'diamond'; mata = 'minecraft:ender_dragon'; depois = 'Entrar no End'; sub = 'Ilha do dragão reformulada'; d = @(
        'Enfrente o &eDragão de Ender&r na ilha do portal. Antes de bater nele, destrua os &eCristais do End&r nas torres.'
        ''
        'Leve arco, muitos blocos e um &eBalde de Água&r. As pérolas de prêmio abrem o caminho para a próxima missão.'
        ''
        'Objetivo: matar o Dragão de Ender.'
    ); p = 'minecraft:ender_pearl'; n = 4 }
    @{ t = 'Cidade do End'; id = 'Nether e End > Cidade do End'; estrutura = 'minecraft:end_city'; depois = 'Dragão do Ender'; sub = 'Ilhas de fora'; d = @(
        'Depois de derrotar o dragão, jogue uma &ePérola de Ender&r no portal pequeno que aparece na ilha.'
        ''
        'Ele leva às ilhas de fora, onde ficam as cidades do End, cheias de baús e navios para explorar.'
        ''
        'Objetivo: achar uma cidade do End.'
    ) }
    @{ t = 'Élitros'; id = 'Nether e End > Elytra'; marco = $true; item = 'minecraft:elytra'; depois = 'Cidade do End'; d = @(
        'Procure o navio que aparece junto de uma cidade do End. Na ponta dele, dentro de uma moldura, ficam os &eÉlitros&r.'
        ''
        'Vestidos no peito, eles permitem planar no ar. Ao usar &eFogos de Artifício&r, você consegue voar.'
        ''
        'Objetivo: 1 par de élitros.'
    ) }
    @{ t = 'Castelo do End'; id = 'Nether e End > Castelo do End'; opcional = $true; conquista = 'nova_structures:end/find_end_castle'; depois = 'Dragão do Ender'; d = @(
        'O mod Dungeons and Taverns coloca um castelo nas ilhas de fora do End para explorar.'
        ''
        'Depois de passar pelo portal pequeno após derrotar o dragão, ande pelas ilhas distantes até encontrá-lo.'
        ''
        'Objetivo: achar um castelo do End.'
    ) }
    @{ t = 'Navio gigante'; id = 'Nether e End > Navio gigante do End'; opcional = $true; estrutura = 'mes:mega_ship'; depois = 'Dragão do Ender'; d = @(
        'O mod Moogs End Structures espalha várias estruturas pelas ilhas de fora do End.'
        ''
        'Explore as ilhas de fora após vencer o dragão até encontrar um navio gigante.'
        ''
        'Objetivo: achar um navio gigante do End.'
    ) }
    @{ t = 'Esqueleto de dragão'; id = 'Nether e End > Esqueleto de dragão'; opcional = $true; estrutura = 'nullscape:dragon_skeleton'; depois = 'Dragão do Ender'; d = @(
        'O mod Nullscape muda o End e traz o bioma Shadowlands para a dimensão.'
        ''
        'Explore esse bioma nas ilhas de fora até encontrar um esqueleto de dragão gigante.'
        ''
        'Objetivo: achar um esqueleto de dragão.'
    ) }
    @{ t = 'Ovo estranho'; id = 'Bichos do mundo 1: domar e caçar > Ovo estranho'; conquista = 'dmr:find_egg'; depois = ''; sub = 'Dragon Mounts'; d = @(
        'Os &eOvos de Dragão&r do mod Dragon Mounts aparecem em várias estruturas espalhadas pelo mundo.'
        ''
        'Explore com atenção até encontrar um desses ovos e leve ele no inventário com você.'
        ''
        'Objetivo: achar um ovo de dragão.'
    ); p = 'minecraft:cod'; n = 8 }
    @{ t = 'Ovo de dragão'; id = 'Animais > Ovo de dragão'; conquista = 'dmr:hatch_1_dragon_egg'; depois = 'Ovo estranho'; sub = 'Dragon Mounts'; d = @(
        'O mod Dragon Mounts Remaster tem dragões de tipos como fogo, gelo, água e Nether.'
        ''
        'Para chocar, coloque o &eOvo de Dragão&r no chão e clique com o botão direito nele. Aperte &eU&r no ovo no JEI para ver de onde ele vem.'
        ''
        'Objetivo: chocar um ovo de dragão.'
    ); p = 'minecraft:cod'; n = 8 }
    @{ t = 'Domar um dragão'; id = 'Animais > Domar um dragão'; marco = $true; conquista = 'dmr:tame_dragon'; sacola = 'epica'; depois = 'Ovo de dragão'; sub = 'Dragon Mounts'; d = @(
        'Dragões se domam oferecendo &ePeixe&r. Depois de domado, você pode montar no seu dragão e sair voando.'
        ''
        'Use o &eApito de Dragão&r para chamá-lo de longe. Veja as teclas de comando em &eControles&r, na categoria Dragon Mounts Remaster.'
        ''
        'Objetivo: domar um dragão.'
    ) }
    @{ t = 'Cinco dragões'; id = 'Bichos do mundo 1: domar e caçar > Cinco dragões'; opcional = $true; conquista = 'dmr:hatch_5_dragon_eggs'; sacola = 'epica'; depois = 'Ovo de dragão'; d = @(
        'Agora que você já sabe como chocar um dragão, procure outros ovos pelas estruturas do mundo.'
        ''
        'Coloque cada &eOvo de Dragão&r no chão, clique com o botão direito nele e espere o filhote nascer.'
        ''
        'Objetivo: chocar 5 ovos de dragão.'
    ) }
) }
