@{ t = 'Guias do pack'; g = 'Começo'; era = 1; icone = 'minecraft:book'; sub = 'Guias e ferramentas para começar no modpack'; m = @(
    @{ t = 'Bem-vindo ao Minezada'; id = 'Primeiros passos > Bem-vindo ao Minezada'; marco = $true; depois = ''; sub = 'Comece por aqui'; d = @(
        'Este é o &elivro de missões&r. Ele explica mods e dá &aXP&r ou itens de prêmio ao cumprir cada bolinha.'
        ''
        'Abra pelo &ebotão do livro&r no inventário (&eE&r) ou configure &eAbrir Missões&r em Opções > Controles. Os capítulos ficam à &eesquerda&r.'
        ''
        '&eNunca jogou Minecraft?&r Veja o capítulo &aComece aqui&r, acima deste. As missões são só um guia.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:oak_log'; n = 4 }
    @{ t = 'Receitas: R e U'; id = 'Primeiros passos > Receitas: R e U'; marco = $true; mod = @('jei'); depois = 'Bem-vindo ao Minezada'; sub = 'A tecla mais importante'; d = @(
        'Use o &eJEI&r, a lista de itens na direita do inventário, para ver receitas sem decorar nada.'
        ''
        'Passe o mouse em um item e aperte &eR&r para ver como fazer, ou &eU&r para saber onde ele é usado.'
        ''
        'Busque pelo nome ou comece com &e@&r para filtrar um mod (exemplo: &e@create&r).'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:torch'; n = 8 }
    @{ t = 'O que é isso?'; id = 'Primeiros passos > O que é isso?'; mod = @('jade', 'jade-addons-forge'); depois = 'Bem-vindo ao Minezada'; sub = 'Jade'; d = @(
        'Mire em qualquer bloco ou criatura para ver o nome e o mod no &etopo da tela&r.'
        ''
        'Isso mostra de qual mod é um bloco, a vida de uma criatura ou o que há dentro de uma máquina.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Para que serve?'; id = 'Primeiros passos > Para que serve?'; mod = @('item-descriptions'); depois = 'Receitas: R e U'; sub = 'Item Descriptions'; d = @(
        'Achou um item, bloco ou animal e não sabe para que serve? Passe o mouse nele e segure &eCtrl&r.'
        ''
        'Aparece uma explicação curta do item. Para ver a receita no JEI, aperte &eR&r nele.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:book'; n = 1 }
    @{ t = 'Mapa e minimapa'; id = 'Primeiros passos > Mapa'; marco = $true; mod = @('xaeros-minimap', 'xaeros-world-map'); depois = 'Bem-vindo ao Minezada'; sub = 'Nunca mais se perca'; d = @(
        'O &eminimapa&r fica no canto da tela. A tecla &eM&r abre o mapa do mundo e &eN&r marca um ponto (waypoint) na sua casa.'
        ''
        'Aperte &eY&r para mudar tamanho, posição e mostrar coordenadas, bioma ou hora. Em &eY > Radar de entidades&r, ligue animais e monstros.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:bread'; n = 4 }
    @{ t = 'Zoom'; id = 'Utilidades 1: mineração e ajudas > Zoom'; mod = @('ok-zoomer'); depois = 'O que é isso?'; sub = 'Ok Zoomer'; d = @(
        'O &eOk Zoomer&r aproxima a câmera. A tecla costuma ser &eC&r, e você pode conferir na categoria &eZoom&r em &eOpções > Controles&r.'
        ''
        'Segure a tecla para dar zoom e role o mouse para ajustar o nível.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Atravessar a grama'; id = 'Utilidades 1: mineração e ajudas > Atravessar a grama'; mod = @('cut-through'); depois = 'O que é isso?'; sub = 'Cut Through'; d = @(
        'Com o &eCut Through&r, você consegue &eatacar criaturas atrás de blocos transparentes&r, como grama alta, sem quebrar o bloco.'
        ''
        'Basta mirar na criatura atrás da grama e atacar normalmente.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Clicar atrás de placas'; id = 'Utilidades 1: mineração e ajudas > Clique através da grama'; opcional = $true; mod = @('reach-behind'); depois = 'Atravessar a grama'; sub = 'Reach Behind'; d = @(
        'O &eReach Behind&r faz o clique atravessar decorações, como placas, molduras e itens colocados, para acertar o bloco de trás.'
        ''
        'Você pode testar esse efeito clicando em uma placa ou moldura presa em um bloco.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Barco e cama'; id = 'Utilidades 1: mineração e ajudas > Barco e cama'; opcional = $true; mod = @('boat-break-fix', 'better-beds'); depois = 'Mapa e minimapa'; sub = 'Correções pequenas'; d = @(
        'Duas melhorias automáticas do pack: o &ebarco&r não quebra ao cair de certas alturas (&eBoat Break Fix&r).'
        ''
        'Além disso, as &ecamas&r são desenhadas como blocos comuns para melhorar o desempenho (&eBetter Beds&r). Não há nada para configurar.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Bancada que mostra'; id = 'Utilidades 1: mineração e ajudas > Bancada que mostra'; marco = $true; item = 'minecraft:crafting_table'; mod = @('visual-workbench'); depois = 'Receitas: R e U'; sub = 'Visual Workbench'; d = @(
        'No &eVisual Workbench&r, os itens que você coloca na &emesa de trabalho&r ficam guardados dentro dela.'
        ''
        'Além disso, os itens colocados aparecem desenhados em cima da bancada.'
        ''
        'Objetivo: fazer uma mesa de trabalho.'
    ) }
    @{ t = 'Folhas somem'; id = 'Utilidades 1: mineração e ajudas > Folhas somem'; mod = @('leaves-be-gone'); depois = 'Bancada que mostra'; sub = 'Leaves Be Gone'; d = @(
        'Ao cortar o tronco de uma árvore, as &efolhas&r somem rápido, sem precisar esperar que apodreçam aos poucos.'
        ''
        'Faça o teste cortando uma árvore inteira para ver o mod funcionando.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Carregar baús e animais'; id = 'Primeiros passos > Carregar baús e bichos'; opcional = $true; mod = @('carry-on'); depois = 'Bancada que mostra'; sub = 'Carry On'; d = @(
        'Com as &emãos vazias&r, segure &eShift&r (tecla &eCarry&r em Controles) e clique com o botão direito em um baú para carregá-lo inteiro, com os itens dentro.'
        ''
        'Clique com o botão direito em um bloco para soltar. Funciona com alguns animais, mas alguns blocos de mods não podem ser carregados.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Se você morrer'; id = 'Primeiros passos > Se você morrer'; mod = @('corpse'); depois = 'Mapa e minimapa'; d = @(
        'Se você morrer, seus itens ficam guardados em um &ecorpo&r no lugar da morte.'
        ''
        'Volte até lá e clique no corpo com o botão direito para pegar tudo. Esqueceu o local? Aperte &eAlt + U&r para abrir o histórico de mortes.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Onde eu morri'; id = 'Utilidades 1: mineração e ajudas > Onde eu morri'; mod = @('death-finder'); depois = 'Se você morrer'; sub = 'Death Finder'; d = @(
        'A mensagem de morte no chat mostra as &ecoordenadas&r de onde você morreu (&eDeath Finder&r). Anote ou copie esse ponto.'
        ''
        'Atenção: seus itens no chão &csomem depois de 5 minutos&r, então volte rápido para recuperar tudo.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Um livro para todos'; id = 'Primeiros passos > Um livro para todos'; opcional = $true; item = 'akashictome:tome'; depois = 'Para que serve?'; sub = 'Tomo Akáshico'; d = @(
        'Muitos mods têm um &elivro de guia&r. Faça o &eAkashic Tome&r juntando um livro e uma estante de livros, sem forma fixa.'
        ''
        'Depois, junte os livros de guia nele na mesa de trabalho. Segure &eShift&r + clique direito com o Tome na mão para trocar o livro.'
        ''
        'Objetivo: fazer o Tomo Akáshico.'
    ) }
    @{ t = 'Altura dos minérios'; id = 'Utilidades 1: mineração e ajudas > Altura dos minérios'; mod = @('just-enough-resources-jer'); depois = 'Bem-vindo ao Minezada'; sub = 'Just Enough Resources'; d = @(
        'No JEI, aperte &eU&r sobre um minério para abrir as abas do &eJust Enough Resources&r. A aba de geração do mundo mostra em qual altura o minério aparece.'
        ''
        'Sobre um animal ou monstro, a aba &eMob Drops&r mostra o que ele solta, a experiência e os biomas onde aparece.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Bigorna melhor'; id = 'Utilidades 1: mineração e ajudas > Bigorna melhor'; opcional = $true; mod = @('easy-anvils'); depois = 'Bem-vindo ao Minezada'; sub = 'Easy Anvils'; d = @(
        'O &eEasy Anvils&r melhora a &ebigorna&r: os itens que você colocou continuam guardados nela mesmo quando você fecha a tela.'
        ''
        'Também dá para renomear a &eEtiqueta&r sem usar bigorna; o jogo mostra a tecla certa no texto do item.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Encantar sem surpresa'; id = 'Utilidades 1: mineração e ajudas > Encantar sem surpresa'; mod = @('easy-magic', 'enchanted-book-redesign'); depois = 'Bem-vindo ao Minezada'; sub = 'Easy Magic'; d = @(
        'Na &emesa de encantamento&r (&eEasy Magic&r), os itens ficam guardados ao fechar a tela, e o &elápis-lazúli&r paga o encantamento.'
        ''
        'Use &eReroll enchantments&r para trocar as ofertas gastando &eFragmentos de Ametista&r. O livro encantado muda de cor conforme o que encanta.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Tirar e passar encantamentos'; id = 'Utilidades 1: mineração e ajudas > Tirar e passar encantamentos'; mod = @('enchantment-transfer'); depois = 'Encantar sem surpresa'; sub = 'Enchantment Transfer'; d = @(
        'Coloque um item encantado e um &elivro comum&r na &ebigorna&r para tirar os encantamentos para um livro, pagando XP.'
        ''
        'Passe o mouse no livro de saída para ver o que volta e &cse o item original some&r. Depois, junte o livro com outro item na bigorna.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Rebolo com encantamento'; id = 'Utilidades 1: mineração e ajudas > Rebolo com encantamento'; opcional = $true; mod = @('grind-enchantments'); depois = 'Tirar e passar encantamentos'; sub = 'Grind Enchantments'; d = @(
        'O &eRebolo&r (grindstone) ganhou novas funções com o mod &eGrind Enchantments&r.'
        ''
        'Coloque nele um item encantado junto com um &elivro comum&r e passe o mouse sobre o resultado para ver o que acontece.'
        ''
        'Clique em &aConcluir&r.'
    ) }
) }
