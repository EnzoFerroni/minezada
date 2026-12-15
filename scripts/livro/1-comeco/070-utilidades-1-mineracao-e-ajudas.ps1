@{ t = 'Utilidades 1: mineração e ajudas'; g = 'Começo'; icone = 'ironfurnaces:iron_furnace'; sub = 'Ferramentas e truques que facilitam a vida'; m = @(
    @{ t = 'Minerar em bloco'; mod = @('cf:386134'); marco = $true; p = 'minecraft:iron_ingot'; n = 8; sub = 'FTB Ultimine'; d = @(
        'Equipe uma ferramenta, segure a &etecla Ultimine&r (a tecla ao lado do 1, a crase) e quebre um bloco: os blocos iguais grudados vêm junto, até 64. Funciona com minério, tronco e outros.'
        ''
        'Um contorno mostra o que vai quebrar. Com a tecla segurada, &erole o mouse&r (ou use as setas &eCima/Baixo&r) para trocar o formato, como &eTúnel Pequeno&r e &eQuadrado Pequeno (3x3)&r. Segurar &eShift&r abre o menu de formatos.'
        ''
        'Se a tecla for outra no seu jogo, procure &eFTB Ultimine&r em &eOpções > Controles&r.'
        ''
        'Quando tiver testado, clique em &aConcluir&r.'
    ) }
    @{ t = 'Ultimine cansa'; depois = 'Minerar em bloco'; mod = @('cf:386134'); d = @(
        'Quebrar muitos blocos de uma vez com o &eUltimine&r gasta &efome&r em cada bloco. Leve comida.'
        ''
        'Os itens e o XP caem juntos no lugar do primeiro bloco.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Fornalha rápida'; depois = 'Minerar em bloco'; sub = 'Iron Furnaces'; d = @(
        'A &eFornalha de Ferro&r é uma fornalha mais rápida que a comum. Ela leva lingotes de ferro e uma fornalha comum: aperte &eR&r no item para ver a receita.'
        ''
        'Dá para subir de nível: existem fornalhas de ouro, diamante, esmeralda, obsidiana, cristal e netherita. Cada subida usa um &eAprimoramento&r (por exemplo &eAprimoramento de Fornalha de Pedra para Ferro&r): segure o item e clique com o botão direito &eagachado&r na fornalha.'
        ''
        'Objetivo: fazer a Fornalha de Ferro.'
    ); item = 'ironfurnaces:iron_furnace' }
    @{ t = 'Altura dos minérios'; depois = 'Minerar em bloco'; mod = @('just-enough-resources-jer'); sub = 'Just Enough Resources'; d = @(
        'No JEI, aperte &eU&r em cima de um minério: aparecem as abas do &eJust Enough Resources&r. A aba de geração do mundo mostra &aem que altura o minério aparece&r.'
        ''
        'Em cima de um bicho ou monstro, a aba &eMob Drops&r mostra o que ele solta, a experiência e os biomas onde aparece.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Encantamentos explicados'; depois = 'Minerar em bloco'; mod = @('enchantment-descriptions'); marco = $true; p = 'minecraft:lapis_lazuli'; n = 8; sub = 'Enchantment Descriptions'; d = @(
        'Passe o mouse em um livro encantado: aparece uma frase explicando o que &ecada encantamento faz&r.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Bigorna melhor'; depois = 'Encantamentos explicados'; mod = @('easy-anvils'); sub = 'Easy Anvils'; d = @(
        'O &eEasy Anvils&r muda a bigorna: os itens ficam nela quando você fecha a tela.'
        ''
        'Ele também deixa renomear a &eEtiqueta&r sem bigorna. O jogo mostra a tecla no texto do item.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Encantar sem surpresa'; depois = 'Encantamentos explicados'; mod = @('easy-magic', 'enchanted-book-redesign'); sub = 'Easy Magic'; d = @(
        'Na &emesa de encantamento&r, os itens ficam guardados quando você fecha a tela (&eEasy Magic&r). O &elápis-lazúli&r é o item que paga o encantamento.'
        ''
        'Não gostou das opções? O botão &eReroll enchantments&r (trocar encantamentos) troca as ofertas e gasta &eFragmentos de Ametista&r.'
        ''
        'O livro encantado muda de cor conforme o que ele encanta (&eEnchanted Book Redesign&r).'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Tirar e passar encantamentos'; depois = 'Encantar sem surpresa'; mod = @('enchantment-transfer'); sub = 'Enchantment Transfer'; d = @(
        '&eNa bigorna&r: ponha um item encantado e um livro comum. A saída é um livro com os encantamentos, e o jogo cobra XP. Passe o mouse no livro de saída para ver o que volta e se o item original some.'
        ''
        'Depois junte o livro com outro item na bigorna para passar os encantamentos. Clique em &aConcluir&r.'
    ) }
    @{ t = 'Rebolo com encantamento'; depois = 'Tirar e passar encantamentos'; mod = @('grind-enchantments'); opcional = $true; sub = 'Grind Enchantments'; d = @(
        'O &eRebolo&r (grindstone) ganhou funções novas com o &eGrind Enchantments&r.'
        ''
        'Teste com um item encantado e um livro comum e passe o mouse no resultado.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Saco de dormir'; depois = 'Minerar em bloco'; sub = 'Comforts'; d = @(
        'O &esaco de dormir&r serve para dormir fora de casa. Receita: 3 lãs brancas em coluna na mesa de trabalho. Dá para tingir com corante.'
        ''
        'O mod também tem a &erede de dormir&r (&ePano de Rede&r). Aperte &eU&r nos itens para ver o uso.'
        ''
        'Objetivo: fazer o saco de dormir.'
    ); item = 'comforts:sleeping_bag_white' }
    @{ t = 'Zoom'; depois = 'Minerar em bloco'; mod = @('ok-zoomer'); sub = 'Ok Zoomer'; d = @(
        'O &eOk Zoomer&r dá zoom. Procure a tecla na categoria &eZoom&r em &eOpções > Controles&r. Neste pack ela costuma ser &eC&r.'
        ''
        'Segure a tecla para aproximar e role o mouse para ajustar.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Tocha na mão'; depois = 'Minerar em bloco'; sub = 'Sodium Dynamic Lights'; d = @(
        'O &eSodium Dynamic Lights&r faz itens que brilham iluminarem o ambiente enquanto estão na sua mão: segure uma &etocha&r e o lugar fica claro. Bom para explorar caverna sem pôr tocha em todo lugar.'
        ''
        'Objetivo: 16 tochas.'
    ); item = 'minecraft:torch'; q = 16 }
    @{ t = 'Baús de saque'; depois = 'Minerar em bloco'; sub = 'Lootr'; d = @(
        'Os baús de saque de estruturas (masmorras, templos, vilas) são do &eLootr&r: cada jogador tem o &aseu próprio saque&r. Todo mundo pode abrir o mesmo baú e ganhar itens.'
        ''
        'Esses baús não quebram (o jogo avisa na tela). Os que você ainda não abriu soltam partículas.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Trocar ofertas do aldeão'; depois = 'Minerar em bloco'; mod = @('trade-cycling'); opcional = $true; sub = 'Trade Cycling'; d = @(
        'Aldeão com ofertas ruins? Na tela de troca tem o botão &eAlterar Trocas&r, que sorteia ofertas novas. Também existe uma tecla com o mesmo nome em &eOpções > Controles&r.'
        ''
        'O botão só funciona em aldeão que ainda não negociou com ninguém.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Netherite melhor'; marco = $true; p = 'minecraft:netherite_ingot'; depois = 'Minerar em bloco'; sub = 'Advanced Netherite'; d = @(
        'O &eAdvanced Netherite&r tem lingotes de netherita melhorados, cada um com ferramentas e armaduras próprias.'
        ''
        'Os degraus seguem uma ordem: netherita, ferro, ouro, esmeralda e diamante. Aperte &eR&r no lingote para ver a receita e &eU&r para ver o uso.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Lingote de netherita com ferro'; depois = 'Netherite melhor'; d = @(
        'Este é o primeiro degrau. A receita é sem forma na bancada de trabalho: um lingote de netherita e 4 lingotes de ferro.'
        ''
        'Aperte &eR&r no lingote para ver a receita.'
        ''
        'Objetivo: fazer o Lingote de Netherita-Ferro.'
    ); item = 'advancednetherite:netherite_iron_ingot'; p = 'minecraft:diamond'; n = 4 }
    @{ t = 'Lingote de netherita com diamante'; depois = 'Lingote de netherita com ferro'; opcional = $true; d = @(
        'O último degrau usa o lingote do degrau anterior (esmeralda) e 4 diamantes, sem forma na bancada de trabalho. Os degraus do meio (ouro e esmeralda) seguem a mesma ideia, com 4 itens do material.'
        ''
        'Objetivo: fazer o Lingote de Netherita-Diamante.'
    ); item = 'advancednetherite:netherite_diamond_ingot' }
    @{ t = 'Picareta de netherita com diamante'; depois = 'Lingote de netherita com diamante'; opcional = $true; sacola = 'epica'; d = @(
        'Uma das picaretas mais fortes do jogo. Faça na &eBancada de Ferraria&r: o molde de netherita, a picareta do degrau anterior (esmeralda) e o Lingote de Netherita-Diamante.'
        ''
        'Projeto para o fim. Aperte &eR&r na picareta para ver.'
        ''
        'Objetivo: fazer a Picareta de Netherita-Diamante.'
    ); item = 'advancednetherite:netherite_diamond_pickaxe' }
    @{ t = 'Construção gigante'; depois = 'Minerar em bloco'; opcional = $true; sub = 'Building Gadgets'; d = @(
        'O &eDispositivo de Construção&r coloca vários blocos de uma vez, e o gadget de cópia copia e cola construções (botões &eCopiar&r e &eColar&r).'
        ''
        'Eles gastam energia (FE): sem energia, o jogo avisa &eDispositivo sem energia!&r. A tecla &eAlternar Modos&r muda o modo.'
        ''
        'Receita: ferro, lápis-lazúli, redstone e diamante. Aperte &eR&r para ver.'
        ''
        'Objetivo: fazer o Dispositivo de Construção.'
    ); item = 'buildinggadgets2:gadget_building' }
    @{ t = 'Bancada que mostra'; depois = 'Minerar em bloco'; mod = @('visual-workbench'); sub = 'Visual Workbench'; d = @(
        'No &eVisual Workbench&r, os itens que você coloca na &emesa de trabalho&r ficam guardados dentro dela e aparecem em cima.'
        ''
        'Objetivo: fazer uma mesa de trabalho.'
    ); item = 'minecraft:crafting_table' }
    @{ t = 'Atravessar a grama'; depois = 'Minerar em bloco'; mod = @('cut-through'); sub = 'Cut Through'; d = @(
        'O &eCut Through&r deixa você &eatacar bichos atrás de blocos transparentes&r, como grama alta, sem quebrar o bloco.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Folhas somem'; depois = 'Minerar em bloco'; mod = @('leaves-be-gone'); sub = 'Leaves Be Gone'; d = @(
        'Corte o tronco de uma árvore: as &efolhas&r somem rápido, sem esperar elas apodrecerem.'
        ''
        'Corte uma árvore inteira e clique em &aConcluir&r.'
    ) }
    @{ t = 'Clique através da grama'; depois = 'Minerar em bloco'; mod = @('reach-behind'); sub = 'Reach Behind'; d = @(
        'O &eReach Behind&r faz o clique &aatravessar&r decorações (como placas e itens colocados) e acertar o bloco de trás.'
        ''
        'Teste em uma placa ou moldura e clique em &aConcluir&r.'
    ) }
    @{ t = 'Onde eu morri'; depois = 'Minerar em bloco'; mod = @('death-finder'); sub = 'Death Finder'; d = @(
        'A mensagem de morte no chat mostra as &ecoordenadas&r do lugar onde você morreu (&eDeath Finder&r). Anote ou copie.'
        ''
        'Seus itens ficam no chão e somem depois de 5 minutos: volte rápido.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Barco e cama'; depois = 'Minerar em bloco'; mod = @('boat-break-fix', 'better-beds'); opcional = $true; sub = 'Correções pequenas'; d = @(
        'O &ebarco&r não quebra mais ao cair de certas alturas (&eBoat Break Fix&r), e as &ecamas&r ficam desenhadas como blocos, sem custo de desempenho (&eBetter Beds&r).'
        ''
        'Nada para fazer: só saber. Clique em &aConcluir&r.'
    ) }
) }
