@{ t = 'Deep Aether'; g = 'Era do Nether'; era = 4; icone = 'deep_aether:skyjade'; sub = 'Novos biomas, metais e masmorra no Aether'; m = @(
    @{ t = 'Sobre o Deep Aether'; id = 'Deep Aether > O que é o Deep Aether'; marco = $true; depois = ''; sub = 'Comece por aqui'; d = @(
        '{image:deep_aether:textures/item/skyjade.png width:32 height:32 align:center}'
        ''
        'O &eDeep Aether&r adiciona ao Aether &ebiomas novos&r, bichos, um metal chamado &eJade Celeste&r, uma masmorra de latão e armaduras.'
        ''
        'Tudo fica no mesmo mundo do Aether: basta entrar pelo mesmo portal.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Explorar o Aether'; conquista = 'deep_aether:explore_aether'; depois = 'Sobre o Deep Aether'; d = @(
        'Explore o Aether e visite todos os biomas: os de skyroot do Aether original (Floresta, Bosque, Campo e Mata de Skyroot) e os do Deep Aether (Floresta Brilhariso, Campos de Lavandérea, Floresta Brilhariso Azul, Floresta Brilhariso Mítica e Bosque Dourado).'
        ''
        'Ao completar a lista, você libera a conquista &aAtrações Paradisíacas&r.'
        ''
        'Objetivo: visitar todos os biomas do Aether.'
    ) }
    @{ t = 'Skyjade'; marco = $true; item = 'deep_aether:skyjade'; q = 4; depois = 'Explorar o Aether'; sub = 'Metal novo'; d = @(
        'O &eMinério de Jade Celeste&r é raro. Quebre esse minério com uma picareta de &eferro&r ou superior para coletar a &eJade Celeste&r.'
        ''
        'Se tiver dificuldade para achar, aperte &eU&r na &eJade Celeste&r no JEI para ver de onde ela vem.'
        ''
        'Objetivo: 4 Jades Celestes.'
    ) }
    @{ t = 'Ferramentas de skyjade'; item = 'deep_aether:skyjade_pickaxe'; depois = 'Skyjade'; d = @(
        'A &ePicareta de Jade Celeste&r minera pedra mais rápido que a de diamante, mas fica mais lenta conforme gasta.'
        ''
        'Aperte &eR&r na &ePicareta de Jade Celeste&r no JEI para ver os materiais da receita.'
        ''
        'Objetivo: fazer a Picareta de Jade Celeste.'
    ) }
    @{ t = 'Armadura de skyjade'; opcional = $true; item = 'deep_aether:skyjade_chestplate'; depois = 'Ferramentas de skyjade'; d = @(
        'O &ePeitoral de Jade Celeste&r protege bastante, mas tem pouca durabilidade e perde proteção conforme se gasta.'
        ''
        'Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: fazer o Peitoral de Jade Celeste.'
    ) }
    @{ t = 'Chefe da tempestade'; marco = $true; conquista = 'deep_aether:brass_dungeon'; forma = 'diamond'; depois = 'Ferramentas de skyjade'; sub = 'A masmorra do Deep Aether'; d = @(
        'Entre na &eMasmorra de Latão&r para enfrentar o chefe &eOlho da Tempestade&r. &cCuidado:&r leve armadura boa, comida e poções.'
        ''
        'Ao vencer o chefe, ele solta a &eChave de Latão&r, que abre o &eBaú do Tesouro de Latão&r, e libera a conquista &aRei da Tempestade&r.'
        ''
        'Objetivo: vencer o Olho da Tempestade.'
    ) }
    @{ t = 'Armadura de tempestade'; opcional = $true; item = 'deep_aether:stormforged_chestplate'; depois = 'Chefe da tempestade'; d = @(
        'A armadura da tempestade melhora peças de Jade Celeste em uma mesa de ferraria usando o &eMolde de Ferraria&r da tempestade e uma &eChapa de Aço dos Ventos&r.'
        ''
        'Ela nega quase toda a repulsão recebida e empurra quem ataca você. Aperte &eR&r no &ePeitoral da Tempestade&r no JEI para ver a receita.'
        ''
        'Objetivo: ter o Peitoral da Tempestade.'
    ) }
    @{ t = 'Lingote de stratus'; marco = $true; item = 'deep_aether:stratus_ingot'; depois = 'Chefe da tempestade'; sub = 'O metal final'; d = @(
        'O &eLingote de Stratus&r é o metal final, feito com &eFragmentos de Stratus&r, Gravitita e &eAeronuvem Cromática&r.'
        ''
        'Os Fragmentos vêm de &eDetritos Divinos&r, raros dentro de nuvens. A Aeronuvem Cromática vem de uma &eAeronuvem Esterlina&r, perto do limite de altura, encantada no Altar. Aperte &eR&r no lingote no JEI para ver tudo.'
        ''
        'Objetivo: 1 Lingote de Stratus.'
    ) }
    @{ t = 'Armadura de stratus'; conquista = 'deep_aether:stratus_armor'; depois = 'Lingote de stratus'; d = @(
        'A armadura de Stratus melhora a armadura de Gravitita. Em uma mesa de ferraria, junte a peça de Gravitita, o &eLingote de Stratus&r e o &eMolde de Ferraria&r de Stratus.'
        ''
        'O molde fica nas Masmorras de Ouro do Aether. Com o conjunto completo, você ganha a conquista &aCubra-me de Nuvens&r.'
        ''
        'Objetivo: ter a armadura de stratus completa.'
    ) }
    @{ t = 'Campeão do Aether'; marco = $true; conquista = 'deep_aether:aether_champion'; forma = 'diamond'; depois = 'Armadura de stratus'; sub = 'Fim do Deep Aether'; d = @(
        'A conquista &aCampeão do Aether&r pede derrotar &etodos os chefes do Aether sem sofrer nenhum ataque&r.'
        ''
        'Vá bem preparado e use um escudo para evitar golpes.'
        ''
        'Objetivo: virar campeão do Aether.'
    ) }
) }
