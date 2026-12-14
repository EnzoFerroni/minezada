@{ t = 'Deep Aether'; g = 'Dimensões'; icone = 'deep_aether:skyjade'; sub = 'Mais biomas, bichos e uma masmorra nova no Aether'; m = @(
    @{ t = 'O que é o Deep Aether'; depois = 'Aether > Chegar no Aether'; marco = $true; sub = 'Comece por aqui'; d = @(
        '{image:deep_aether:textures/item/skyjade.png width:32 height:32 align:center}'
        'O &eDeep Aether&r acrescenta ao Aether &ebiomas novos&r, bichos, um metal (a &eJade Celeste&r, ou skyjade), uma masmorra de latão e armaduras.'
        ''
        'Tudo fica no mesmo mundo do Aether: entre pelo mesmo portal.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Explorar o Aether'; depois = 'O que é o Deep Aether'; d = @(
        'Ande pelo Aether e visite 10 biomas: os 4 de skyroot do Aether original (floresta, bosque, prado e mata) e 6 do Deep Aether (Floresta Brilhariso, Campos de Lavandérea, Floresta Brilhariso Azul, Floresta Brilhariso Mítica, Pântano Venenoso e Colinas Douradas).'
        ''
        'O jogo avisa quando você entra em um bioma novo. Ao completar a lista, sai a conquista &aAtrações Paradisíacas&r.'
        ''
        'Objetivo: visitar todos os biomas do Aether.'
    ); conquista = 'deep_aether:explore_aether' }
    @{ t = 'Floresta Aerglow'; depois = 'Explorar o Aether'; opcional = $true; d = @(
        'A &eFloresta Brilhariso&r (aerglow forest) é um dos biomas novos do Deep Aether. O nome dela aparece na tela quando você entra.'
        ''
        'Objetivo: visitar a Floresta Brilhariso.'
    ); bioma = 'deep_aether:aerglow_forest' }
    @{ t = 'Codorna'; depois = 'Explorar o Aether'; d = @(
        'A &ecodorna&r é a galinha do Aether. Ela solta &ecodorna crua&r e bota &eovos de codorna&r, que dá para comer.'
        ''
        'Chegue perto de uma e olhe para ela.'
        ''
        'Objetivo: olhar uma codorna.'
    ); olhaBicho = 'deep_aether:quail' }
    @{ t = 'Skyjade'; depois = 'Explorar o Aether'; marco = $true; sub = 'Metal novo'; d = @(
        'O &eMinério de Jade Celeste&r fica dentro das ilhas, na pedra (holystone). Quebre com picareta de &eferro&r ou melhor: ele solta a &eJade Celeste&r direto, sem fornalha.'
        ''
        'Se não achar, aperte &eU&r na Jade Celeste no JEI para ver de onde ela vem.'
        ''
        'Objetivo: 4 Jades Celestes.'
    ); item = 'deep_aether:skyjade'; q = 4 }
    @{ t = 'Ferramentas de skyjade'; depois = 'Skyjade'; d = @(
        'A picareta de Jade Celeste minera pedra mais rápido que a de diamante, mas fica mais lenta conforme gasta.'
        ''
        'Aperte &eR&r na Picareta de Jade Celeste no JEI para ver a receita. Ela usa Jade Celeste e gravetos de skyroot.'
        ''
        'Objetivo: fazer a Picareta de Jade Celeste.'
    ); item = 'deep_aether:skyjade_pickaxe' }
    @{ t = 'Armadura de skyjade'; depois = 'Ferramentas de skyjade'; opcional = $true; d = @(
        'O Peitoral de Jade Celeste protege muito, mas tem pouca durabilidade e protege menos conforme gasta.'
        ''
        'Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer o Peitoral de Jade Celeste.'
    ); item = 'deep_aether:skyjade_chestplate' }
    @{ t = 'Masmorra de latão'; depois = 'Ferramentas de skyjade'; marco = $true; sub = 'A masmorra do Deep Aether'; d = @(
        'A &eMasmorra de Latão&r fica nas &enuvens&r, bem no alto do Aether. O chefe dela é o &eOlho da Tempestade&r.'
        ''
        '&cCuidado:&r leve armadura boa, comida e poções. Sem isso, é fácil morrer lá dentro.'
        ''
        'Objetivo: entrar na Masmorra de Latão.'
    ); estrutura = 'deep_aether:brass_dungeon' }
    @{ t = 'Chefe da tempestade'; depois = 'Masmorra de latão'; forma = 'diamond'; d = @(
        'Vença o &eOlho da Tempestade&r, o chefe da masmorra. Ele solta a &eChave de Latão&r, que abre o baú do tesouro.'
        ''
        'A conquista que o jogo marca se chama &aRei da Tempestade&r.'
        ''
        'Objetivo: vencer o Olho da Tempestade.'
    ); conquista = 'deep_aether:brass_dungeon' }
    @{ t = 'Armadura de tempestade'; depois = 'Chefe da tempestade'; opcional = $true; d = @(
        'A armadura da tempestade vem em um baú da masmorra ou do molde de ferraria com uma &eChapa de Aço dos Ventos&r e uma peça de Jade Celeste.'
        ''
        'Ela segura quase toda a repulsão que você sofreria e empurra quem te ataca.'
        ''
        'Aperte &eR&r no Peitoral da Tempestade para ver como se faz.'
        ''
        'Objetivo: ter o Peitoral da Tempestade.'
    ); item = 'deep_aether:stormforged_chestplate' }
    @{ t = 'Lingote de stratus'; depois = 'Chefe da tempestade'; marco = $true; sub = 'O metal final'; d = @(
        'O &eLingote de Stratus&r é o metal final. Ele leva 5 &eaeronuvens cromáticas&r, 1 gravitita, 1 gema de zanita, 1 fragmento de ambrosia e 1 Jade Celeste.'
        ''
        'A aeronuvem cromática sai de uma &eAeronuvem Esterlina&r encantada no altar (Altar do Aether). Aperte &eR&r no lingote para ver tudo.'
        ''
        'Objetivo: 1 Lingote de Stratus.'
    ); item = 'deep_aether:stratus_ingot' }
    @{ t = 'Armadura de stratus'; depois = 'Lingote de stratus'; d = @(
        'A armadura de stratus é um upgrade da armadura de gravitita. Você usa a peça de gravitita, o Lingote de Stratus e o &eMolde de Ferraria de Stratus&r em uma mesa de ferraria.'
        ''
        'O molde fica em Masmorras de Ouro. A conquista &aCubra-me de Nuvens&r pede as 4 peças.'
        ''
        'Objetivo: ter a armadura de stratus completa.'
    ); conquista = 'deep_aether:stratus_armor' }
    @{ t = 'Campeão do Aether'; depois = 'Armadura de stratus'; marco = $true; forma = 'diamond'; sub = 'Fim do Deep Aether'; d = @(
        'A conquista &aCampeão do Aether&r pede vencer &etodos os chefes do Aether sem levar nenhum golpe&r: Slider, Olho da Tempestade, Valquíria Rainha e Espírito do Sol.'
        ''
        'Vá bem preparado e use escudo.'
        ''
        'Objetivo: virar campeão do Aether.'
    ); conquista = 'deep_aether:aether_champion' }
) }
