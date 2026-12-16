@{ t = 'Minerar e magia'; g = 'Era do Ferro'; era = 2; icone = 'minecraft:iron_pickaxe'; sub = 'Mineração rápida, encantamentos sem mistério e gadgets de construção.'; m = @(
    @{ t = 'Minerar em bloco'; id = 'Utilidades 1: mineração e ajudas > Minerar em bloco'; marco = $true; mod = @('cf:386134'); depois = ''; sub = 'FTB Ultimine'; d = @(
        'Equipe uma ferramenta, segure a &etecla Ultimine&r (crase, ao lado do 1) e quebre um bloco para puxar até 64 iguais grudados. Veja &eFTB Ultimine&r em &eOpções > Controles&r.'
        ''
        'Segurando a tecla, &erole o mouse&r ou segure &eShift&r para mudar o formato. Quebrar muitos blocos &cgasta fome&r; leve comida. Itens e XP caem juntos.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:iron_ingot'; n = 8 }
    @{ t = 'Altura dos minérios'; id = 'Utilidades 1: mineração e ajudas > Altura dos minérios'; mod = @('just-enough-resources-jer'); depois = 'Minerar em bloco'; sub = 'Just Enough Resources'; d = @(
        'No JEI, aperte &eU&r sobre um minério para abrir as abas do &eJust Enough Resources&r. A aba de geração do mundo mostra em qual altura o minério aparece.'
        ''
        'Sobre um bicho ou monstro, a aba &eMob Drops&r mostra o que ele solta, a experiência e os biomas onde aparece.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Encantamentos explicados'; id = 'Utilidades 1: mineração e ajudas > Encantamentos explicados'; marco = $true; mod = @('enchantment-descriptions'); depois = 'Minerar em bloco'; sub = 'Enchantment Descriptions'; d = @(
        'Com o &eEnchantment Descriptions&r, você entende os encantamentos facilmente.'
        ''
        'Passe o mouse sobre um &elivro encantado&r e veja uma frase explicando exatamente o que cada encantamento faz.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:lapis_lazuli'; n = 8 }
    @{ t = 'Bigorna melhor'; id = 'Utilidades 1: mineração e ajudas > Bigorna melhor'; opcional = $true; mod = @('easy-anvils'); depois = 'Encantamentos explicados'; sub = 'Easy Anvils'; d = @(
        'O &eEasy Anvils&r melhora a &ebigorna&r: os itens que você colocou continuam guardados nela mesmo quando você fecha a tela.'
        ''
        'Também dá para renomear a &eEtiqueta&r sem usar bigorna; o jogo mostra a tecla certa no texto do item.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Encantar sem surpresa'; id = 'Utilidades 1: mineração e ajudas > Encantar sem surpresa'; mod = @('easy-magic', 'enchanted-book-redesign'); depois = 'Encantamentos explicados'; sub = 'Easy Magic'; d = @(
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
    @{ t = 'Gadget de construção'; id = 'Decorar 3: portas, pontes e gadgets > Gadget de construção'; marco = $true; item = 'buildinggadgets2:gadget_building'; depois = ''; sub = 'Building Gadgets'; d = @(
        'O &eDispositivo de Construção&r coloca vários blocos de uma vez com &eenergia (FE)&r. Receita: &e4 lingotes de ferro&r, &e2 diamantes&r, &e2 pós de redstone&r e &e1 lápis-lazúli&r.'
        ''
        'Carregue em máquina de energia; use &eShift + botão direito&r para escolher o bloco, botão direito para colocar e &eShift + Y&r para configurar. O livro de prêmio explica &eGadgets&r e &eModos&r.'
        ''
        'Objetivo: 1 gadget de construção.'
    ); p = 'minecraft:redstone'; n = 8 }
    @{ t = 'Copiar e colar'; id = 'Decorar 3: portas, pontes e gadgets > Copiar e colar'; item = 'buildinggadgets2:gadget_copy_paste'; depois = 'Gadget de construção'; d = @(
        'Copia e cola construções usando itens do seu inventário. Faça com &e4 lingotes de ferro&r, &e2 esmeraldas&r, &e2 pós de redstone&r e &e1 lápis-lazúli&r.'
        ''
        'No modo &eCopiar&r, clique com o botão direito em um canto e &eShift + botão direito&r no oposto. No modo &eColar&r, confira a prévia e clique com o botão direito.'
        ''
        'Objetivo: 1 gadget de copiar e colar.'
    ) }
    @{ t = 'Gadget de destruição'; id = 'Decorar 3: portas, pontes e gadgets > Gadget de destruição'; opcional = $true; item = 'buildinggadgets2:gadget_destruction'; depois = 'Gadget de construção'; d = @(
        'Apaga uma área de blocos de uma vez, &csem devolver os itens&r. Receita: &e4 lingotes de ferro&r, &e2 pérolas de Ender&r, &e2 pós de redstone&r e &e1 lápis-lazúli&r.'
        ''
        'Abra as configurações com &eShift + Y&r para ajustar a área e clique com o botão direito em um bloco. Dá para desfazer.'
        ''
        'Objetivo: 1 gadget de destruição.'
    ) }
) }
