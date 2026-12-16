@{ t = 'Estrela final'; g = 'Era do End'; era = 5; icone = 'minecraft:nether_star'; sub = 'Reúna os itens das três trilhas para conquistar a Estrela da Minezada'; m = @(
    @{ t = 'A Estrela'; id = 'Estrela da Minezada > A Estrela'; marco = $true; depois = ''; sub = 'Leia antes'; d = @(
        'A &eEstrela da Minezada&r é a meta final do modpack. São três trilhas, tecnologia, dimensões e aventura, com três itens cada.'
        ''
        'Faça os capítulos na ordem que quiser e volte com o item no inventário. Em grupo, cada amigo pode buscar uma parte.'
        ''
        'No JEI, aperte &eR&r para ver a receita ou &eU&r para ver para que serve.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:golden_carrot'; n = 8 }
    @{ t = 'Mecanismo de precisão'; id = 'Estrela da Minezada > Mecanismo de precisão'; item = 'create:precision_mechanism'; depois = 'A Estrela'; d = @(
        'Este item faz parte da trilha de tecnologia para a &eEstrela da Minezada&r.'
        ''
        'Ele vem do capítulo &aCreate 3: latão&r. Conclua esse capítulo, deixe o item no inventário e volte aqui para entregar. Use &eR&r no JEI para ver a receita.'
        ''
        'Objetivo: 1 &eMecanismo de precisão&r.'
    ) }
    @{ t = 'Cronograma de trem'; id = 'Estrela da Minezada > Cronograma de trem'; opcional = $true; item = 'create:schedule'; depois = 'Mecanismo de precisão'; d = @(
        'Mais um item da trilha de tecnologia para a &eEstrela da Minezada&r.'
        ''
        'Você consegue este item avançando no capítulo &aCreate 6: viagens&r. Depois de fabricar, traga no inventário para completar a entrega. No JEI, aperte &eR&r para conferir a receita.'
        ''
        'Objetivo: 1 &eCronograma de trem&r.'
    ) }
    @{ t = 'Câmara de injeção'; id = 'Estrela da Minezada > Câmara de injeção'; marco = $true; item = 'mekanism:chemical_injection_chamber'; depois = 'Mecanismo de precisão'; d = @(
        'Item da trilha de tecnologia necessário para a &eEstrela da Minezada&r.'
        ''
        'Ele vem do capítulo &aMekanism 2: 5x&r. Consiga o item por lá, deixe no inventário e entregue aqui. Para ver a receita no JEI, aperte &eR&r.'
        ''
        'Objetivo: 1 &eCâmara de injeção&r.'
    ) }
    @{ t = 'Martelo do Aether'; id = 'Estrela da Minezada > Martelo do Aether'; item = 'aether:hammer_of_kingbdogz'; depois = 'A Estrela'; d = @(
        'Este item pertence à trilha de dimensões da &eEstrela da Minezada&r.'
        ''
        'Ele vem do capítulo &aAether&r. Avance por esse capítulo até obter o martelo, guarde no inventário e volte aqui para entregar. Você pode checar detalhes no JEI com &eR&r e &eU&r.'
        ''
        'Objetivo: 1 &eMartelo do Aether&r.'
    ) }
    @{ t = 'Mesa de desfazer'; id = 'Estrela da Minezada > Mesa de desfazer'; opcional = $true; item = 'twilightforest:uncrafting_table'; depois = 'Martelo do Aether'; d = @(
        'Outro item da trilha de dimensões para conquistar a &eEstrela da Minezada&r.'
        ''
        'Ele vem do capítulo &aTwilight 1&r. Jogue esse capítulo até conseguir a mesa, mantenha ela no inventário e volte aqui para entregar. Use &eR&r no JEI se precisar ver a receita.'
        ''
        'Objetivo: 1 &eMesa de desfazer&r.'
    ) }
    @{ t = 'Infusor do Undergarden'; id = 'Estrela da Minezada > Infusor do Undergarden'; marco = $true; item = 'undergarden:infuser'; depois = 'Martelo do Aether'; d = @(
        'Item da trilha de dimensões pedido para a &eEstrela da Minezada&r.'
        ''
        'Ele vem do capítulo &aUndergarden&r. Consiga esse item avançando no capítulo correspondente, guarde no inventário e entregue nesta missão. Se quiser ver como usar, aperte &eU&r no JEI.'
        ''
        'Objetivo: 1 &eInfusor do Undergarden&r.'
    ) }
    @{ t = 'Livro dos bichos'; id = 'Estrela da Minezada > Livro dos bichos'; item = 'alexsmobs:animal_dictionary'; depois = 'A Estrela'; d = @(
        'Este item inicia a trilha de aventura da &eEstrela da Minezada&r.'
        ''
        'Ele vem do capítulo &aAnimais e pets&r. Siga as missões daquele capítulo para conseguir o livro, carregue no inventário e entregue aqui. No JEI, aperte &eR&r para ver a receita.'
        ''
        'Objetivo: 1 &eLivro dos bichos&r.'
    ) }
    @{ t = 'Asas do End'; id = 'Estrela da Minezada > Asas do End'; opcional = $true; item = 'minecraft:elytra'; depois = 'Livro dos bichos'; d = @(
        'Mais um item da trilha de aventura para a &eEstrela da Minezada&r.'
        ''
        'Ele vem do capítulo &aO End e dragões&r. Explore esse capítulo até conseguir as asas, deixe o item no inventário e volte aqui para entregar. Aperte &eU&r no JEI para ver usos.'
        ''
        'Objetivo: 1 &eAsas do End&r.'
    ) }
    @{ t = 'Traje espacial'; id = 'Estrela da Minezada > Traje espacial'; marco = $true; item = 'ad_astra:netherite_space_suit'; depois = 'Livro dos bichos'; d = @(
        'Item da trilha de aventura necessário para a &eEstrela da Minezada&r.'
        ''
        'Ele vem do capítulo &aEspaço 2: cosmos&r. Complete o que for preciso naquele capítulo, guarde o traje no inventário e entregue aqui. Para ver a receita no JEI, aperte &eR&r.'
        ''
        'Objetivo: 1 &eTraje espacial&r.'
    ) }
    @{ t = 'Estrela da Minezada'; id = 'Estrela da Minezada > Estrela da Minezada'; marco = $true; xp = 1000; depois = @('Câmara de injeção', 'Infusor do Undergarden', 'Traje espacial'); sub = 'Você zerou o Minezada'; d = @(
        'Parabéns! Você passou por todas as trilhas do modpack e reuniu os itens de tecnologia, dimensões e aventura.'
        ''
        'Ao concluir esta missão final, você recebe a &eEstrela da Minezada&r como recompensa por completar a jornada.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:nether_star'; n = 1 }
) }
