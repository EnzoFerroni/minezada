@{ t = 'Estrela da Minezada'; g = 'Começo'; icone = 'minecraft:nether_star'; sub = 'A meta do livro: um item-chave de cada caminho'; m = @(
    @{ t = 'A Estrela'; marco = $true; sub = 'Leia antes'; d = @(
        'A &eEstrela da Minezada&r é a meta final do livro. Para ganhar, junte &eum item-chave de cada caminho&r: tecnologia, dimensões e aventura.'
        ''
        'São três trilhas: &etecnologia&r, &edimensões&r e &eaventura&r, com três itens cada. Cada missão diz de qual capítulo o item vem. Faça os capítulos na ordem que quiser, guarde o item e volte aqui para entregar: a missão pede o item no inventário.'
        ''
        'Jogando em grupo, cada amigo pode buscar uma parte. Não sabe fazer um item? Aperte &eR&r nele no JEI para ver a receita e &eU&r para ver para que ele serve.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'minecraft:golden_carrot'; n = 8 }
    @{ t = 'Mecanismo de precisão'; depois = 'A Estrela'; d = @(
        'Vem do capítulo &aCreate 3: era do latão&r.'
        ''
        'Objetivo: 1 item.'
    ); item = 'create:precision_mechanism' }
    @{ t = 'Cronograma de trem'; d = @(
        'Vem do capítulo &aCreate 5: trens&r.'
        ''
        'Objetivo: 1 item.'
    ); item = 'create:schedule' }
    @{ t = 'Câmara de injeção'; d = @(
        'Vem do capítulo &aMekanism 2: processar minério&r.'
        ''
        'Objetivo: 1 item.'
    ); item = 'mekanism:chemical_injection_chamber' }
    @{ t = 'Parte da tecnologia'; d = @(
        'Você entregou os três itens desta parte.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Martelo do Aether'; depois = 'A Estrela'; d = @(
        'Vem do capítulo &aAether&r.'
        ''
        'Objetivo: 1 item.'
    ); item = 'aether:hammer_of_kingbdogz' }
    @{ t = 'Mesa de desfazer'; d = @(
        'Vem do capítulo &aTwilight Forest&r.'
        ''
        'Objetivo: 1 item.'
    ); item = 'twilightforest:uncrafting_table' }
    @{ t = 'Infusor do Undergarden'; d = @(
        'Vem do capítulo &aUndergarden&r.'
        ''
        'Objetivo: 1 item.'
    ); item = 'undergarden:infuser' }
    @{ t = 'Parte das dimensões'; d = @(
        'Você entregou os três itens desta parte.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Livro dos bichos'; depois = 'A Estrela'; d = @(
        'Vem do capítulo &aAnimais&r.'
        ''
        'Objetivo: 1 item.'
    ); item = 'alexsmobs:animal_dictionary' }
    @{ t = 'Asas do End'; d = @(
        'Vem do capítulo &aNether e End&r.'
        ''
        'Objetivo: 1 item.'
    ); item = 'minecraft:elytra' }
    @{ t = 'Traje espacial'; d = @(
        'Vem do capítulo &aEspaço&r.'
        ''
        'Objetivo: 1 item.'
    ); item = 'ad_astra:netherite_space_suit' }
    @{ t = 'Parte da aventura'; d = @(
        'Você entregou os três itens desta parte.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Estrela da Minezada'; depois = @('Parte da tecnologia', 'Parte das dimensões', 'Parte da aventura'); marco = $true; xp = 1000; sub = 'Você zerou o Minezada'; d = @(
        'Você passou por todos os caminhos do pack. Parabéns!'
        ''
        'Você ganhou a &eEstrela da Minezada&r.'
        ''
        'Clique em &aConcluir&r para receber a estrela.'
    ); p = 'minecraft:nether_star'; n = 1 }
) }
