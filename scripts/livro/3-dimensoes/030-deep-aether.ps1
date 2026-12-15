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
        'Ande pelo Aether e visite todos os biomas: os de skyroot do Aether original (Floresta, Bosque, Campo e Mata de Skyroot) e os do Deep Aether (Floresta Brilhariso, Campos de Lavandérea, Floresta Brilhariso Azul, Floresta Brilhariso Mítica e Bosque Dourado).'
        ''
        'Ao completar a lista, sai a conquista &aAtrações Paradisíacas&r.'
        ''
        'Objetivo: visitar todos os biomas do Aether.'
    ); conquista = 'deep_aether:explore_aether' }
    @{ t = 'Floresta Aerglow'; depois = 'Explorar o Aether'; opcional = $true; d = @(
        'A &eFloresta Brilhariso&r é um dos biomas novos do Deep Aether. O chão é de &eGrama Brilhariso&r, uma grama mais azulada.'
        ''
        'Objetivo: visitar a Floresta Brilhariso.'
    ); bioma = 'deep_aether:aerglow_forest' }
    @{ t = 'Codorna'; depois = 'Explorar o Aether'; d = @(
        'A &eCodorna&r é a galinha do Aether. Ela solta &eCodorna Crua&r, que assada restaura mais fome, e bota &eOvos de Codorna&r, que dá para comer.'
        ''
        'Objetivo: olhar uma codorna.'
    ); olhaBicho = 'deep_aether:quail' }
    @{ t = 'Skyjade'; depois = 'Explorar o Aether'; marco = $true; sub = 'Metal novo'; d = @(
        'O &eMinério de Jade Celeste&r é raro. Quebre com picareta de &eferro&r ou melhor para ele soltar a &eJade Celeste&r.'
        ''
        'Se não achar, aperte &eU&r na Jade Celeste no JEI para ver de onde ela vem.'
        ''
        'Objetivo: 4 Jades Celestes.'
    ); item = 'deep_aether:skyjade'; q = 4 }
    @{ t = 'Ferramentas de skyjade'; depois = 'Skyjade'; d = @(
        'A Picareta de Jade Celeste minera pedra mais rápido que a de diamante, mas fica mais lenta conforme gasta.'
        ''
        'Aperte &eR&r na Picareta de Jade Celeste no JEI para ver o que ela leva.'
        ''
        'Objetivo: fazer a Picareta de Jade Celeste.'
    ); item = 'deep_aether:skyjade_pickaxe' }
    @{ t = 'Armadura de skyjade'; depois = 'Ferramentas de skyjade'; opcional = $true; d = @(
        'O Peitoral de Jade Celeste protege muito, mas tem pouca durabilidade e protege menos conforme se gasta.'
        ''
        'Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer o Peitoral de Jade Celeste.'
    ); item = 'deep_aether:skyjade_chestplate' }
    @{ t = 'Masmorra de latão'; depois = 'Ferramentas de skyjade'; marco = $true; sub = 'A masmorra do Deep Aether'; d = @(
        'A &eMasmorra de Latão&r é a masmorra que o Deep Aether acrescenta ao Aether. O chefe dela é o &eOlho da Tempestade&r.'
        ''
        '&cCuidado:&r leve armadura boa, comida e poções. Sem isso, é fácil morrer lá dentro.'
        ''
        'Objetivo: entrar na Masmorra de Latão.'
    ); estrutura = 'deep_aether:brass_dungeon' }
    @{ t = 'Chefe da tempestade'; depois = 'Masmorra de latão'; forma = 'diamond'; d = @(
        'Vença o &eOlho da Tempestade&r, o chefe da masmorra. Ele solta a &eChave de Latão&r, que abre o &eBaú do Tesouro de Latão&r.'
        ''
        'O jogo marca a conquista &aRei da Tempestade&r.'
        ''
        'Objetivo: vencer o Olho da Tempestade.'
    ); conquista = 'deep_aether:brass_dungeon' }
    @{ t = 'Armadura de tempestade'; depois = 'Chefe da tempestade'; opcional = $true; d = @(
        'A armadura da tempestade é uma melhoria de uma peça de Jade Celeste, feita em uma mesa de ferraria com o &eMolde de Ferraria&r da tempestade e uma &eChapa de Aço dos Ventos&r.'
        ''
        'Ela nega quase toda a repulsão que você sofreria e empurra quem te ataca.'
        ''
        'Aperte &eR&r no Peitoral da Tempestade no JEI para ver como se faz.'
        ''
        'Objetivo: ter o Peitoral da Tempestade.'
    ); item = 'deep_aether:stormforged_chestplate' }
    @{ t = 'Lingote de stratus'; depois = 'Chefe da tempestade'; marco = $true; sub = 'O metal final'; d = @(
        'O &eLingote de Stratus&r é o metal final. Ele é feito de &eFragmentos de Stratus&r e Gravitita, e a &eAeronuvem Cromática&r também entra na receita.'
        ''
        'Os Fragmentos vêm dos &eDetritos Divinos&r, achados raramente dentro de nuvens. A Aeronuvem Cromática sai de uma &eAeronuvem Esterlina&r (alta, perto do limite de altura) encantada no Altar. Aperte &eR&r no lingote no JEI para ver tudo.'
        ''
        'Objetivo: 1 Lingote de Stratus.'
    ); item = 'deep_aether:stratus_ingot' }
    @{ t = 'Armadura de stratus'; depois = 'Lingote de stratus'; d = @(
        'A armadura de Stratus é uma melhoria da armadura de Gravitita. Em uma mesa de ferraria, junte a peça de Gravitita, o Lingote de Stratus e o &eMolde de Ferraria&r de Stratus.'
        ''
        'O molde fica nas Masmorras de Ouro do Aether. Com o conjunto completo, a conquista &aCubra-me de Nuvens&r sai.'
        ''
        'Objetivo: ter a armadura de stratus completa.'
    ); conquista = 'deep_aether:stratus_armor' }
    @{ t = 'Campeão do Aether'; depois = 'Armadura de stratus'; marco = $true; forma = 'diamond'; sub = 'Fim do Deep Aether'; d = @(
        'A conquista &aCampeão do Aether&r pede derrotar &etodos os chefes do Aether sem sofrer nenhum ataque&r.'
        ''
        'Vá bem preparado e use escudo.'
        ''
        'Objetivo: virar campeão do Aether.'
    ); conquista = 'deep_aether:aether_champion' }
) }
