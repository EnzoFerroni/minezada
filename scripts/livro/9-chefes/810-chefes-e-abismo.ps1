@{ t = 'Chefes e abismo'; g = 'Chefes'; era = 4; icone = 'minecraft:wither_skeleton_skull'; sub = 'Enfrente grandes chefes e explore os perigos das profundezas'; m = @(
    @{ t = 'Armado até os dentes'; id = 'Caçador de chefes > Armado até os dentes'; marco = $true; depois = ''; sub = 'Antes da luta'; d = @(
        'Chefes batem muito forte. Antes de sair para lutar, leve &earmadura de diamante&r ou melhor, boa comida, poções e um &etotem&r se tiver.'
        ''
        'Os chefes do Aether, da Twilight e do Undergarden ficam no capítulo de cada dimensão.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Chefes das estruturas'; id = 'Caçador de chefes > Chefes das estruturas'; conquista = 'nova_structures:adventure/kill_all_minibosses'; depois = 'Armado até os dentes'; sub = 'Dungeons and Taverns'; d = @(
        'Várias estruturas do &eDungeons and Taverns&r espalhadas pelo mundo guardam um &eminichefe&r forte.'
        ''
        'Você precisa vencer cada um deles pelo menos uma vez. O próprio jogo registra seu progresso sozinho.'
        ''
        'Objetivo: matar todos os minichefes.'
    ) }
    @{ t = 'Câmaras de desafio'; id = 'Pelo mundo > Câmaras de desafio'; opcional = $true; estrutura = 'minecraft:trial_chambers'; depois = 'Armado até os dentes'; d = @(
        'São salas com &eGeradores do Desafio&r que colocam ondas de monstros para você enfrentar.'
        ''
        'Vença todas as ondas para ganhar &eChaves do Desafio&r e abrir os cofres do local.'
        ''
        'Objetivo: achar uma câmara de desafio.'
    ) }
    @{ t = 'Cavaleiro de ferro'; id = 'Caçador de chefes > Cavaleiro de ferro'; marco = $true; forma = 'diamond'; mata = 'mowziesmobs:ferrous_wroughtnaut'; depois = 'Armado até os dentes'; sub = 'Mowzie''s Mobs'; d = @(
        'O &eForjonauta Férreo&r (Ferrous Wroughtnaut) guarda uma câmara de ferro em qualquer bioma do mundo normal.'
        ''
        '&cPerigo:&r ele ataca com um machado grande, então cuidado com os golpes e lute com a vida cheia.'
        ''
        'Objetivo: matar o Ferrous Wroughtnaut.'
    ) }
    @{ t = 'Labirinto de gelo'; id = 'Caçador de chefes > Labirinto de gelo'; conquista = 'aquamirae:adventure/find_ice_maze'; depois = 'Armado até os dentes'; sub = 'Aquamirae'; d = @(
        'O &eAquamirae&r cobre o &eOceano Congelado Profundo&r com um grande &elabirinto de gelo&r, cheio de navios piratas e monstros.'
        ''
        'Prepare uma armadura boa e vá de barco para explorar o local com segurança.'
        ''
        'Objetivo: entrar no Labirinto de Gelo.'
    ) }
    @{ t = 'Corneta de concha'; id = 'Bichos do mundo 2: monstros e perigos > Corneta de concha'; opcional = $true; conquista = 'aquamirae:adventure/obtain_shell_horn'; depois = 'Labirinto de gelo'; sub = 'Aquamirae'; d = @(
        'O &eChifre de Concha&r pode ser achado nos navios piratas congelados que aparecem na área.'
        ''
        'Explore bem os navios piratas até encontrar esse item para completar a missão.'
        ''
        'Objetivo: pegar um Chifre de Concha.'
    ) }
    @{ t = 'Montaria de casco'; id = 'Bichos do mundo 2: monstros e perigos > Montaria de casco'; opcional = $true; conquista = 'aquamirae:adventure/tame_shellback'; depois = 'Labirinto de gelo'; sub = 'Aquamirae'; d = @(
        'Um &eScuttler&r pode crescer e virar um &eShellback&r, criatura que também serve de montaria.'
        ''
        'Aperte &eU&r no Shellback dentro do JEI para descobrir como fazer isso.'
        ''
        'Objetivo: domar um Shellback.'
    ) }
    @{ t = 'Guardião ancião'; id = 'Caçador de chefes > Guardião ancião'; forma = 'diamond'; mata = 'minecraft:elder_guardian'; depois = 'Armado até os dentes'; d = @(
        'Mora no &emonumento do oceano&r, no fundo do mar, e aplica &efadiga de mineração&r que deixa seus braços lentos.'
        ''
        'Beba &eleite&r para tirar o efeito e leve poção de respirar na água.'
        ''
        'Objetivo: matar um guardião ancião.'
    ); p = 'minecraft:soul_sand'; n = 4 }
    @{ t = 'Frostmaw'; id = 'Caçador de chefes > Frostmaw'; forma = 'diamond'; mata = 'mowziesmobs:frostmaw'; depois = 'Cavaleiro de ferro'; sub = 'Mowzie''s Mobs'; d = @(
        'O &eGeada&r (Frostmaw) é um chefe do Mowzie''s Mobs que aparece em um local próprio no mundo normal.'
        ''
        'Antes de enfrentar a criatura, garanta que está levando armadura boa e bastante comida.'
        ''
        'Objetivo: matar o Frostmaw.'
    ) }
    @{ t = 'Capitã Cornélia'; id = 'Caçador de chefes > Capitã Cornélia'; marco = $true; forma = 'diamond'; mata = 'aquamirae:captain_cornelia'; depois = 'Labirinto de gelo'; sub = 'Aquamirae'; d = @(
        'O &eFantasma da Capitã Cornelia&r mora nos &enavios piratas&r do Aquamirae, dentro do labirinto de gelo.'
        ''
        'Ela fica na região do &eOceano Congelado Profundo&r. Vá bem preparado para a batalha.'
        ''
        'Objetivo: matar a Capitã Cornélia.'
    ) }
    @{ t = 'Umvuthi'; id = 'Caçador de chefes > Umvuthi'; forma = 'diamond'; mata = 'mowziesmobs:umvuthi'; depois = 'Frostmaw'; sub = 'Mowzie''s Mobs'; d = @(
        '&eUmvuthi, o Pássaro do Sol&r, é o líder dos &eumvuthana&r e um chefe forte.'
        ''
        'Para encontrá-lo, procure um &ebosque dos umvuthana&r explorando o mundo normal.'
        ''
        'Objetivo: matar o Umvuthi.'
    ) }
    @{ t = 'Escultor'; id = 'Caçador de chefes > Escultor'; opcional = $true; conquista = 'mowziesmobs:sculptor_challenge'; forma = 'diamond'; depois = 'Umvuthi'; sub = 'Mowzie''s Mobs'; d = @(
        '&eTongbi, o Escultor&r fica em um &emosteiro&r no mundo normal e propõe um &eteste de percurso&r.'
        ''
        '&cPerigo:&r clique em &eComeçar Teste&r, chegue ao topo sem quebrar ou colocar blocos, voar ou teletransportar, pois cair mata. Clique nele com o botão direito ao chegar.'
        ''
        'Objetivo: completar o desafio do Escultor.'
    ) }
    @{ t = 'Wither'; id = 'Caçador de chefes > Wither'; marco = $true; forma = 'diamond'; mata = 'minecraft:wither'; depois = 'Guardião ancião'; sub = 'Chefe do Nether'; d = @(
        'Monte um T com 4 blocos de &eareia das almas&r e coloque 3 &ecrânios de esqueleto wither&r em cima. Aperte &eR&r no crânio para ver de onde vem.'
        ''
        '&cPerigo:&r invoque o chefe longe de casa, pois ele explode blocos ao redor.'
        ''
        'Objetivo: matar o Wither.'
    ); p = 'minecraft:diamond'; n = 8 }
    @{ t = 'Cidade antiga'; id = 'Dimensões > Cidade antiga'; estrutura = 'minecraft:ancient_city'; depois = 'Wither'; d = @(
        'As &ecidades antigas&r ficam bem fundo, no deepslate. Elas são escuras e silenciosas, então ande agachado (&eShift&r) e evite barulho.'
        ''
        '&cPerigo:&r o &eWarden&r mora lá e mata em poucos golpes. Só entre com boa armadura e saída pronta.'
        ''
        'Objetivo: achar uma cidade antiga.'
    ) }
    @{ t = 'Warden'; id = 'Caçador de chefes > Warden'; opcional = $true; forma = 'diamond'; mata = 'minecraft:warden'; depois = 'Cidade antiga'; d = @(
        'Ele mora nas &ecidades antigas&r, no fundo das cavernas, e é cego, achando você pelo barulho.'
        ''
        '&cPerigo:&r ande agachado (&eShift&r) o tempo todo e, se puder, fuja em vez de lutar.'
        ''
        'Objetivo: matar o Warden.'
    ); p = 'minecraft:diamond'; n = 8 }
    @{ t = 'Otherside'; id = 'Dimensões > Otherside'; marco = $true; dim = 'deeperdarker:otherside'; depois = 'Cidade antiga'; sub = 'Deeper Darker'; d = @(
        'O portal do &eOtherside&r abre com o &eHeart of the Deep&r, item que o Warden solta ao morrer. Aperte &eU&r nele no JEI para ver onde usar.'
        ''
        'Do outro lado existe um mundo escuro e silencioso, cheio de criaturas do sculk.'
        ''
        'Objetivo: entrar no Otherside.'
    ) }
    @{ t = 'Mago de gelo'; id = 'Bichos do mundo 2: monstros e perigos > Iceologer'; marco = $true; conquista = 'friendsandfoes:adventure/kill_iceologer'; depois = 'Armado até os dentes'; sub = 'Friends and Foes'; d = @(
        'O &eGeleiro&r (Iceologer) é um mago de gelo. Para encontrá-lo, procure por uma cabana de gelo.'
        ''
        '&cLeve armadura e comida: ele usa magia.&r'
        ''
        'Objetivo: derrotar um Geleiro.'
    ) }
    @{ t = 'Planta carnívora'; id = 'Bichos do mundo 2: monstros e perigos > Planta carnívora'; marco = $true; conquista = 'mowziesmobs:kill_foliaath'; depois = 'Armado até os dentes'; sub = 'Mowzie''s Mobs'; d = @(
        'A &eFoliata&r (Foliaath) é um monstro do Mowzie''s Mobs.'
        ''
        '&cMantenha distância durante o combate para conseguir vencer uma.&r'
        ''
        'Objetivo: derrotar uma Foliata.'
    ) }
    @{ t = 'Disfarce Umvuthana'; id = 'Bichos do mundo 2: monstros e perigos > Disfarce'; opcional = $true; conquista = 'mowziesmobs:sneak_grove'; depois = 'Planta carnívora'; d = @(
        'Vista uma máscara dos &eUmvuthana&r e entre em um &eArvoredo Umvuthana&r sem ser visto.'
        ''
        'Aperte &eU&r em uma máscara, no JEI, para ver como conseguir a sua.'
        ''
        'Objetivo: entrar disfarçado em um arvoredo dos Umvuthana.'
    ) }
) }
