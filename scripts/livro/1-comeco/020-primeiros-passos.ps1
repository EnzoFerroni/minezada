@{ t = 'Primeiros passos'; g = 'Começo'; icone = 'minecraft:crafting_table'; sub = 'O que muda neste Minecraft e as teclas que ajudam'; m = @(
    @{ t = 'Bem-vindo ao Minezada'; marco = $true; sub = 'Comece por aqui'; d = @(
        'Este é o &elivro de missões&r. Ele mostra o que fazer, explica cada mod e dá prêmios: toda missão dá &aXP&r e algumas dão itens.'
        ''
        'Abra quando quiser pelo &ebotão do livro&r, na lateral da tela do inventário (tecla &eE&r abre o inventário). Se preferir uma tecla, procure &eAbrir Missões&r em Opções > Controles.'
        ''
        '&eNunca jogou Minecraft?&r Comece pelo capítulo &aNunca joguei Minecraft&r, logo acima deste na lista.'
        ''
        'Cada bolinha é uma missão. Clique nela para ler. Quando você cumpre o pedido, ela fica verde e o prêmio aparece para pegar.'
        '{@pagebreak}'
        'Os capítulos ficam na &eesquerda&r, em grupos: &aComeço&r, &aTecnologia&r, &aDimensões&r e &aAventura&r.'
        ''
        'Não precisa seguir na ordem. Quer só construir e explorar? Tudo bem. As missões são um guia, não uma obrigação.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Receitas: R e U'; marco = $true; mod = @('jei'); depois = 'Bem-vindo ao Minezada'; sub = 'A tecla mais importante'; d = @(
        'O pack tem centenas de itens novos. Ninguém decora receita: use o &eJEI&r, a lista de itens na direita do inventário.'
        ''
        '&eR&r com o mouse em cima de um item: mostra &acomo fazer&r.'
        '&eU&r com o mouse em cima de um item: mostra &aonde ele é usado&r.'
        ''
        'Use a barra de busca da lista para achar um item pelo nome. Comece o texto com &e@&r para ver só os itens de um mod (exemplo: &e@create&r).'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'O que é isso?'; mod = @('jade', 'jade-addons-forge'); depois = 'Bem-vindo ao Minezada'; sub = 'Jade'; d = @(
        'Mire em qualquer bloco ou bicho: o nome e o mod de onde ele vem aparecem no &etopo da tela&r.'
        ''
        'Serve para saber de qual mod é um item, a vida de um bicho ou o que tem dentro de uma máquina.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Mesa de trabalho'; depois = 'Bem-vindo ao Minezada'; d = @(
        'O começo de sempre: bata em um tronco de árvore (segure o botão esquerdo do mouse) para juntar madeira e faça uma &emesa de trabalho&r no seu inventário. Você pode ver a receita com &eR&r.'
        ''
        'Dica: segure a tecla &eao lado do 1&r (acento grave) enquanto quebra um tronco para derrubar a árvore inteira de uma vez. Funciona com minério também (&eFTB Ultimine&r).'
        ''
        'Objetivo: fazer a mesa de trabalho.'
    ); item = 'minecraft:crafting_table'; p = 'minecraft:bread'; n = 4 }
    @{ t = 'Mapa'; marco = $true; mod = @('xaeros-minimap', 'xaeros-world-map'); depois = 'Bem-vindo ao Minezada'; sub = 'Nunca mais se perca'; d = @(
        'O &eminimapa&r fica no canto da tela. A tecla &eM&r abre o mapa do mundo, com tudo que você já explorou.'
        ''
        'A tecla &eN&r cria um ponto marcado (waypoint) onde você está. Marque a sua casa!'
        ''
        'Outros jogadores aparecem no minimapa como cabecinhas. Se uma tecla não funcionar, veja Opções > Controles.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Mochila'; depois = 'Mesa de trabalho'; d = @(
        'Faça uma &eMochila&r: ela guarda muito mais que o inventário. Aperte &eR&r nela no JEI para ver a receita (precisa de couro, barbante e um baú de madeira).'
        ''
        'Para abrir, use a tecla &eAbrir Mochila&r (padrão &eB&r) com ela equipada nas costas.'
        ''
        'Ela aceita &amódulos&r, como o &eMódulo de Coleta&r (pega itens do chão) e o &eMódulo de Alimentação&r (come por você), e vira &eMochila de Ferro&r, de &eOuro&r e de &eDiamante&r para ficar maior. Aperte &eU&r na mochila no JEI para ver.'
        ''
        'Objetivo: fazer a mochila.'
    ); item = 'sophisticatedbackpacks:backpack'; p = 'minecraft:leather'; n = 4 }
    @{ t = 'Waystone'; depois = 'Mesa de trabalho'; sub = 'Teleporte'; d = @(
        'Waystones (no jogo, pode aparecer como &eObelisco&r) são pedras de teleporte. Elas aparecem nas vilas e pelo mundo.'
        ''
        'Clique com o botão direito em uma para &aativar&r. Depois, de qualquer waystone, você viaja para as que já ativou.'
        ''
        'Para fazer a sua, aperte &eR&r no item no JEI: ela usa uma &ePedra de Teletransporte&r (esmeralda, pérolas do Ender e fragmentos de ametista), blocos de tijolo de pedra e obsidiana. Coloque perto de casa para sempre voltar rápido.'
        ''
        'Objetivo: fazer uma waystone.'
    ); item = 'waystones:waystone'; p = 'minecraft:ender_pearl'; n = 2 }
    @{ t = 'Se você morrer'; mod = @('corpse'); depois = 'Bem-vindo ao Minezada'; d = @(
        'Morreu? Seus itens ficam guardados em um &ecorpo&r no lugar da morte.'
        ''
        'Volte lá e clique no corpo com o botão direito para pegar tudo.'
        ''
        'Esqueceu onde foi? &eAlt + U&r abre o histórico de mortes, com o lugar de cada uma.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Cozinha'; depois = 'Mesa de trabalho'; d = @(
        '&eFarmer''s Delight&r traz &ePanela&r, &eFrigideira&r, &eTábua de corte&r e dezenas de comidas.'
        ''
        'Comer comidas &ediferentes&r dá &acorações extras de vida&r (Spice of Life): você ganha 1 coração a mais ao provar 2, 7, 13 comidas diferentes e assim por diante, até 40 corações extras.'
        ''
        'O capítulo &eCozinha e fazenda 1: o básico&r explica tudo. Aperte &eR&r na panela para ver a receita.'
        ''
        'Objetivo: fazer a panela de cozinha.'
    ); item = 'farmersdelight:cooking_pot'; p = 'minecraft:golden_carrot'; n = 4 }
    @{ t = 'Carregar baús e bichos'; mod = @('carry-on'); depois = 'Bem-vindo ao Minezada'; sub = 'Carry On'; opcional = $true; d = @(
        'Com as &emãos vazias&r, segure &eShift&r (a tecla &eCarry&r, em Controles) e clique com o botão direito em um baú: você carrega ele inteiro, com os itens dentro. Para soltar, clique com o botão direito em um bloco.'
        ''
        'Funciona com alguns bichos também. Alguns blocos de mods não podem ser carregados.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Avisar os amigos'; mod = @('ping-wheel'); depois = 'Mapa'; sub = 'Ping Wheel'; opcional = $true; d = @(
        'Clique com o &ebotão do meio do mouse&r para marcar um ponto que os outros jogadores veem na tela deles.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Jogo lento?'; depois = 'Bem-vindo ao Minezada'; sub = 'Perfis de gráfico'; opcional = $true; d = @(
        'Em &eOpções > Perfis&r tem 7 perfis prontos: do &e1 - Mínimo&r (computador fraco) ao &e7 - Ultra&r (com shader). Comece pelo Mínimo se o jogo estiver travando.'
        ''
        'Clique em um e ele muda tudo na hora. Não use &cSalvar&r nem &cCriar perfil&r: pode fechar o jogo.'
        ''
        'Tecla &eK&r liga e desliga o shader.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Achar uma tecla'; mod = @('controlling'); depois = 'Bem-vindo ao Minezada'; sub = 'Controles'; opcional = $true; d = @(
        'Em &eOpções > Controles > Teclas&r tem uma &abusca&r: digite o nome da ação (ou do mod) para ver e trocar a tecla.'
        ''
        'Tecla em vermelho está em conflito com outra.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Para que serve?'; marco = $true; mod = @('item-descriptions'); depois = 'Bem-vindo ao Minezada'; sub = 'Item Descriptions'; d = @(
        'Achou um item, bloco ou bicho e não sabe para que serve? Passe o mouse no item e segure &eCtrl&r: aparece uma explicação curta.'
        ''
        'Para a receita, aperte &eR&r no mesmo item (JEI).'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Um livro para todos'; depois = 'Para que serve?'; sub = 'Tomo Akáshico'; opcional = $true; d = @(
        'Muitos mods têm um &elivro de guia&r. Em vez de carregar todos, faça o &eAkashic Tome&r (receita: um livro e uma estante de livros, sem forma fixa) e junte os livros de guia nele na mesa de trabalho.'
        ''
        'Depois, &eShift&r + clique direito com o Tome na mão troca o livro que ele abre.'
        ''
        'Objetivo: fazer o Tomo Akáshico.'
    ); item = 'akashictome:tome' }
) }
