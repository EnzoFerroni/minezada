@{ t = 'Nunca joguei Minecraft'; g = 'Começo'; icone = 'minecraft:grass_block'; sub = 'O básico do zero: andar, quebrar, fazer e sobreviver à primeira noite'; m = @(
    @{ t = 'Primeira vez?'; marco = $true; sub = 'Comece por aqui'; d = @(
        'Este capítulo é para quem &enunca jogou&r. Cada missão ensina uma coisa e pede uma só.'
        ''
        'Já sabe jogar? Pule para o capítulo &aPrimeiros passos&r.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Andar e olhar'; depois = 'Primeira vez?'; d = @(
        '&eW A S D&r andam (frente, esquerda, trás, direita). O &emouse&r vira a câmera.'
        ''
        '&eEspaço&r pula. &eShift&r agacha (assim você não cai de beiradas). &eCtrl&r corre.'
        ''
        'Ande um pouco e clique em &aConcluir&r.'
    ) }
    @{ t = 'Quebrar e colocar'; depois = 'Andar e olhar'; d = @(
        '&eSegure o botão esquerdo&r do mouse em um bloco para quebrar. O bloco vira um item pequeno no chão: chegue perto e ele vai para você.'
        ''
        '&eBotão direito&r coloca o bloco que está na sua mão.'
        ''
        'A barra de baixo mostra o que você segura. Troque com os números &e1 a 9&r ou a rodinha do mouse.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Socar uma árvore'; depois = 'Quebrar e colocar'; d = @(
        'Tudo começa com &emadeira&r. Segure o botão esquerdo em um tronco de árvore até ele quebrar.'
        ''
        'Aperte &eE&r para abrir o &einventário&r. No quadradinho 2x2 de fabricação, ponha um tronco: vira &etábuas&r. Duas tábuas, uma em cima da outra, viram &egravetos&r.'
        ''
        'Objetivo: 4 gravetos.'
    ); item = 'minecraft:stick'; q = 4 }
    @{ t = 'Mesa de trabalho'; depois = 'Socar uma árvore'; d = @(
        'Quatro tábuas no quadradinho 2x2 fazem a &emesa de trabalho&r. Coloque no chão e clique com o botão direito: abre uma grade 3x3, com muito mais receitas.'
        ''
        'Não sabe a receita de algo? Mouse em cima do item na lista da direita e aperte &eR&r.'
        ''
        'Objetivo: fazer a mesa de trabalho.'
    ); item = 'minecraft:crafting_table' }
    @{ t = 'Primeira picareta'; depois = 'Mesa de trabalho'; d = @(
        'Na mesa: três tábuas em cima e dois gravetos no meio fazem a &epicareta de madeira&r.'
        ''
        'Picareta quebra pedra. Machado é melhor para madeira, pá para terra e areia.'
        ''
        'Objetivo: fazer a picareta de madeira.'
    ); item = 'minecraft:wooden_pickaxe'; p = 'minecraft:stick'; n = 4 }
    @{ t = 'Pedra'; depois = 'Primeira picareta'; d = @(
        'Cave um pouco para baixo com a picareta: embaixo da terra tem &epedra&r. Quebrada, ela vira &epedregulho&r.'
        ''
        'Objetivo: 16 pedregulhos.'
    ); item = 'minecraft:cobblestone'; q = 16 }
    @{ t = 'Ferramentas de pedra'; depois = 'Pedra'; d = @(
        'Troque as tábuas por pedregulho na receita: a &epicareta de pedra&r dura mais e quebra minério de ferro.'
        ''
        'Faça também uma &eespada&r de pedra. Ela vai ajudar à noite.'
        ''
        'Objetivo: fazer a picareta de pedra.'
    ); item = 'minecraft:stone_pickaxe' }
    @{ t = 'Fornalha'; depois = 'Pedra'; d = @(
        'Oito pedregulhos em volta da mesa (meio vazio) fazem a &efornalha&r. Ela cozinha comida e derrete minério.'
        ''
        'Em cima vai o que você quer cozinhar, embaixo o combustível (madeira, carvão).'
        ''
        'Objetivo: fazer a fornalha.'
    ); item = 'minecraft:furnace' }
    @{ t = 'Luz'; depois = 'Fornalha'; d = @(
        '&eCarvão&r (minério preto na pedra) mais um graveto fazem 4 &etochas&r. Sem carvão? Queime um tronco na fornalha: vira &ecarvão vegetal&r, que serve igual.'
        ''
        'Monstros nascem no &eescuro&r. Tochas em volta da casa deixam tudo mais seguro.'
        ''
        'Objetivo: 16 tochas.'
    ); item = 'minecraft:torch'; q = 16 }
    @{ t = 'Comida'; depois = 'Primeira vez?'; d = @(
        'A barra de &ecoxinhas&r embaixo é a fome. Com fome zerada, você perde vida.'
        ''
        'Carne de vaca, porco e galinha, cozida na fornalha, alimenta bem. Segure o botão direito com a comida na mão para comer.'
        ''
        'Objetivo: comer algo e clicar em &aConcluir&r.'
    ) }
    @{ t = 'Um baú'; depois = 'Mesa de trabalho'; d = @(
        'Oito tábuas em volta da mesa fazem um &ebaú&r. Guarde nele o que não cabe no inventário.'
        ''
        'Objetivo: fazer um baú.'
    ); item = 'minecraft:chest' }
    @{ t = 'Dormir'; depois = 'Luz'; marco = $true; sub = 'Pule a noite'; d = @(
        'A &ecama&r (3 lãs + 3 tábuas) pula a noite e marca onde você renasce. A lã sai das &eovelhas&r: bata nelas ou use uma tesoura.'
        ''
        'No Minezada, basta um jogador dormir para a noite passar para todos.'
        ''
        'Objetivo: dormir em uma cama.'
    ); conquista = 'minecraft:adventure/sleep_in_bed'; p = 'minecraft:bread'; n = 8 }
    @{ t = 'Ferro'; depois = 'Ferramentas de pedra'; d = @(
        'O &eminério de ferro&r tem pintinhas cor de pêssego. Quebre com picareta de pedra e derreta o ferro bruto na fornalha.'
        ''
        'Dica: segure a tecla &eao lado do 1&r enquanto quebra um minério para tirar o veio inteiro.'
        ''
        'Objetivo: 8 lingotes de ferro.'
    ); item = 'minecraft:iron_ingot'; q = 8 }
    @{ t = 'Equipado'; depois = @('Ferro', 'Dormir'); marco = $true; sub = 'Pronto para o resto do livro'; d = @(
        'Com ferro você faz &earmadura&r, &eescudo&r e ferramentas melhores. Você já sabe o básico!'
        ''
        'Agora escolha qualquer capítulo à esquerda: cada um ensina um mod ou assunto, do básico ao avançado.'
        ''
        'Objetivo: fazer uma picareta de ferro.'
    ); item = 'minecraft:iron_pickaxe'; p = 'minecraft:shield'; n = 1 }
) }
