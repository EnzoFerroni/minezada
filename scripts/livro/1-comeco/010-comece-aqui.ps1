@{ t = 'Comece aqui'; g = 'Começo'; era = 1; icone = 'minecraft:crafting_table'; sub = 'Aprenda o básico para sobreviver no Minezada'; m = @(
    @{ t = 'Como usar o livro'; marco = $true; depois = ''; sub = 'Leia primeiro'; d = @(
        'Este livro guia você pelo pack; os grupos ficam na lateral esquerda. Em um item, aperte &eR&r para ver a receita no JEI e &eU&r para ver onde é usado.'
        ''
        '&eEngrenagem grande&r é marco, &elosango&r é chefe, &ehexágono&r é fim, &eoctógono&r é Museu e &ecírculo&r é opcional. Segure a &esacola&r e clique com o botão direito para abrir.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:torch'; n = 16 }
    @{ t = 'Primeira vez?'; id = 'Nunca joguei Minecraft > Primeira vez?'; marco = $true; depois = 'Como usar o livro'; sub = 'Comece por aqui'; d = @(
        'Este capítulo é para quem &enunca jogou&r. Cada missão ensina uma coisa e pede uma só.'
        ''
        'Já sabe jogar? Pule direto para o capítulo &eGuias do pack&r quando terminar de ler esta página.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:apple'; n = 4 }
    @{ t = 'Andar e olhar'; id = 'Nunca joguei Minecraft > Andar e olhar'; opcional = $true; depois = 'Primeira vez?'; d = @(
        'Use as teclas &eW A S D&r para andar (frente, esquerda, trás e direita) e mexa o &emouse&r para virar a câmera.'
        ''
        'Aperte &eEspaço&r para pular, &eShift&r para agachar sem cair de beiradas e &eCtrl&r para correr. Ande um pouco pelo mundo.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Quebrar e colocar'; id = 'Nunca joguei Minecraft > Quebrar e colocar'; depois = 'Primeira vez?'; d = @(
        'Segure o &ebotão esquerdo&r do mouse em um bloco para quebrar e chegue perto para pegar o item. O &ebotão direito&r coloca o bloco da sua mão.'
        ''
        'A barra de baixo mostra o que você segura. Troque o item com as teclas &e1 a 9&r ou com a rodinha do mouse.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Comida'; id = 'Nunca joguei Minecraft > Comida'; opcional = $true; depois = 'Primeira vez?'; d = @(
        'A barra de &ecoxinhas&r embaixo mostra a sua fome. Com a fome zerada, &cvocê perde vida&r.'
        ''
        'Frutas, pão ou carne (cozida quando fizer uma fornalha) enchem a fome. Segure o &ebotão direito&r com a comida na mão para comer algo.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Socar uma árvore'; id = 'Nunca joguei Minecraft > Socar uma árvore'; item = 'minecraft:stick'; q = 4; depois = 'Quebrar e colocar'; d = @(
        'Tudo começa com &emadeira&r: segure o &ebotão esquerdo&r em um tronco de árvore até ele quebrar.'
        ''
        'Aperte &eE&r para abrir o inventário. No quadradinho 2x2, um tronco vira &etábuas&r, e duas tábuas uma sobre a outra viram &egravetos&r.'
        ''
        'Objetivo: 4 gravetos.'
    ) }
    @{ t = 'Mesa de trabalho'; id = 'Nunca joguei Minecraft > Mesa de trabalho'; item = 'minecraft:crafting_table'; depois = 'Socar uma árvore'; d = @(
        'Quatro tábuas no quadradinho 2x2 fazem a &emesa de trabalho&r. Coloque no chão e use o &ebotão direito&r para abrir uma grade 3x3 com mais receitas.'
        ''
        'Para ver uma receita, passe o mouse sobre o item na lista da direita e aperte &eR&r.'
        ''
        'Objetivo: fazer a mesa de trabalho.'
    ) }
    @{ t = 'Um baú'; id = 'Nunca joguei Minecraft > Um baú'; opcional = $true; item = 'minecraft:chest'; depois = 'Mesa de trabalho'; d = @(
        'Oito tábuas em volta da &emesa de trabalho&r fazem um &ebaú&r. Use o baú para guardar os itens que não cabem no seu inventário.'
        ''
        'Objetivo: fazer um baú.'
    ) }
    @{ t = 'Primeira picareta'; id = 'Nunca joguei Minecraft > Primeira picareta'; item = 'minecraft:wooden_pickaxe'; depois = 'Mesa de trabalho'; d = @(
        'Na mesa de trabalho, três tábuas em cima e dois gravetos no meio fazem a &epicareta de madeira&r.'
        ''
        'A picareta quebra pedra; já o machado é melhor para madeira e a pá para terra e areia.'
        ''
        'Objetivo: fazer a picareta de madeira.'
    ); p = 'minecraft:stick'; n = 4 }
    @{ t = 'Pedra'; id = 'Nunca joguei Minecraft > Pedra'; item = 'minecraft:cobblestone'; q = 16; depois = 'Primeira picareta'; d = @(
        'Use a sua &epicareta de madeira&r para cavar um pouco para baixo. Embaixo da camada de terra existe &epedra&r.'
        ''
        'Quando você quebra a pedra com a picareta, ela vira &epedregulho&r para fazer itens melhores.'
        ''
        'Objetivo: 16 pedregulhos.'
    ) }
    @{ t = 'Ferramentas de pedra'; id = 'Nunca joguei Minecraft > Ferramentas de pedra'; item = 'minecraft:stone_pickaxe'; depois = 'Pedra'; d = @(
        'Troque as tábuas por &epedregulho&r na receita da picareta para criar ferramentas mais resistentes.'
        ''
        'A &epicareta de pedra&r dura mais tempo do que a de madeira e consegue quebrar minério de ferro.'
        ''
        'Objetivo: fazer a picareta de pedra.'
    ) }
    @{ t = 'Fornalha'; id = 'Nunca joguei Minecraft > Fornalha'; item = 'minecraft:furnace'; depois = 'Pedra'; d = @(
        'Oito pedregulhos em volta da mesa, com o meio vazio, fazem a &efornalha&r. Ela cozinha comida e derrete minérios.'
        ''
        'No espaço de cima vai o que você quer cozinhar ou derreter; embaixo vai o combustível, como madeira ou carvão.'
        ''
        'Objetivo: fazer a fornalha.'
    ) }
    @{ t = 'Luz'; id = 'Nunca joguei Minecraft > Luz'; opcional = $true; item = 'minecraft:torch'; q = 16; depois = 'Fornalha'; d = @(
        '&eCarvão&r (minério preto na pedra) e um graveto fazem 4 &etochas&r. Sem carvão, queime um tronco na fornalha para fazer &ecarvão vegetal&r.'
        ''
        '&cMonstros nascem no escuro&r, então coloque tochas em volta da casa. Pelo &eSodium Dynamic Lights&r, segurar uma &etocha&r na mão também ilumina ao explorar cavernas.'
        ''
        'Objetivo: 16 tochas.'
    ) }
    @{ t = 'Dormir'; id = 'Nunca joguei Minecraft > Dormir'; marco = $true; conquista = 'minecraft:adventure/sleep_in_bed'; depois = 'Fornalha'; sub = 'Pule a noite'; d = @(
        'A &ecama&r (3 lãs e 3 tábuas) pula a noite e marca onde você renasce. A lã vem das &eovelhas&r, batendo nelas ou usando tesoura.'
        ''
        'No Minezada, basta um jogador dormir para a noite passar para todos. Faça sua cama e durma nela.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:bread'; n = 8 }
    @{ t = 'Ferro'; id = 'Nunca joguei Minecraft > Ferro'; item = 'minecraft:iron_ingot'; q = 8; depois = 'Ferramentas de pedra'; d = @(
        'O &eminério de ferro&r tem pintinhas cor de pêssego. Quebre com a picareta de pedra e derreta o ferro bruto na fornalha.'
        ''
        'Dica: segure a tecla &eao lado do 1&r enquanto quebra o minério para tirar o veio inteiro de uma vez.'
        ''
        'Objetivo: 8 lingotes de ferro.'
    ) }
    @{ t = 'Equipado'; id = 'Nunca joguei Minecraft > Equipado'; marco = $true; item = 'minecraft:iron_pickaxe'; depois = 'Ferro'; sub = 'Pronto para o resto do livro'; d = @(
        'Com ferro você faz &earmadura&r, &eescudo&r e ferramentas melhores. Você já sabe o básico para começar!'
        ''
        'Agora escolha qualquer capítulo à esquerda: cada um ensina um mod ou assunto, do básico ao avançado.'
        ''
        'Objetivo: fazer uma picareta de ferro.'
    ); p = 'minecraft:shield'; n = 1 }
    @{ t = 'Minerar em bloco'; id = 'Utilidades 1: mineração e ajudas > Minerar em bloco'; marco = $true; mod = @('cf:386134'); depois = 'Ferramentas de pedra'; sub = 'FTB Ultimine'; d = @(
        'Equipe uma ferramenta, segure a &etecla Ultimine&r (crase, ao lado do 1) e quebre um bloco para puxar até 64 iguais grudados. Veja &eFTB Ultimine&r em &eOpções > Controles&r.'
        ''
        'Segurando a tecla, &erole o mouse&r ou segure &eShift&r para mudar o formato. Quebrar muitos blocos &cgasta fome&r; leve comida. Itens e XP caem juntos.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:iron_ingot'; n = 8 }
) }
