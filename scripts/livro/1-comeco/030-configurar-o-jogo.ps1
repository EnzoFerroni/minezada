@{ t = 'Configurar o jogo'; g = 'Começo'; icone = 'minecraft:comparator'; sub = 'Deixe o jogo do seu jeito: gráfico, mapa, teclas e pacotes'; m = @(
    @{ t = 'Do seu jeito'; marco = $true; sub = 'Nada aqui é obrigatório'; d = @(
        'O pack já vem configurado para funcionar bem. Este capítulo mostra &aonde mudar cada coisa&r, se você quiser.'
        ''
        'Clique em &aConcluir&r em cada missão depois de olhar a opção.'
    ); p = 'minecraft:bread'; n = 2 }
    @{ t = 'Perfis de gráfico'; marco = $true; mod = @('options-profiles'); depois = 'Do seu jeito'; sub = 'Opções > Perfis'; d = @(
        'Em &eOpções > Perfis&r tem 7 perfis prontos, iguais no PC e no Mac:'
        ''
        '&a1 - Mínimo&r e &a2 - Leve&r para computador fraco, &a3 - Médio&r e &a4 - Alto&r para o dia a dia, &a5 - Shader Leve&r, &a6 - Shader&r e &a7 - Ultra&r para quem tem placa boa.'
        ''
        'Escolha um e mude o que quiser por cima. Jogo travando? Volte para o 1.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:torch'; n = 4 }
    @{ t = 'Shaders'; mod = @('iris', 'complementary-reimagined', 'bsl-shaders', 'photon-shader', 'bliss-shader', 'makeup-ultra-fast-shaders'); depois = 'Perfis de gráfico'; sub = 'Luz e sombra de cinema'; d = @(
        'Shaders deixam o jogo muito mais bonito e pesam bastante. Vêm desligados.'
        ''
        'Tecla &eK&r liga e desliga o shader. Para trocar: &eOpções > Vídeo > Shader Packs&r.'
        ''
        'Vêm cinco: &aComplementary&r (o padrão, bonito e leve), &aBSL&r, &aPhoton&r, &aBliss&r e &aMakeUp&r (o mais leve). Em Mac ou computador fraco, comece pelo perfil &e5 - Shader Leve&r. Ficou travando? Desligue o shader com &eK&r.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Pacotes de recursos'; marco = $true; mod = @('fresh-animations', 'fresh-animations-extensions', '3d-crops', 'better-leaves', 'low-on-fire'); depois = 'Do seu jeito'; sub = 'Opções > Pacotes de recursos'; d = @(
        'Pacotes de recursos mudam a aparência sem mudar o jogo. Vários já vêm ligados: bichos animados (&aFresh Animations&r), plantações em 3D, folhas mais cheias e fogo menor na tela.'
        ''
        'Em &eOpções > Pacotes de recursos&r você liga, desliga e muda a ordem (o de cima ganha).'
        ''
        'Folhas cheias pesam em computador fraco: desligar ajuda.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:painting'; n = 1 }
    @{ t = 'Modo patinho'; depois = 'Pacotes de recursos'; sub = 'Um pacote só nosso'; opcional = $true; d = @(
        'O &eModo patinho&r é um pacote feito para o Minezada: as &aáguas-vivas viram patinhos de borracha&r e as águas-vivas de pente viram &abolinhas rosa felizes&r.'
        ''
        'Vem desligado. Ligue em &eOpções > Pacotes de recursos&r, passando o &eModo patinho&r para a direita.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Datapacks'; mod = @('bubblellaneous'); depois = 'Do seu jeito'; sub = 'Conteúdo que vem pelo servidor'; d = @(
        'Um &edatapack&r muda o jogo pelo servidor, sem mod. O pack tem o &aBubblellaneous&r: móveis, comidas e blocos variados.'
        ''
        'Ele carrega sozinho, no servidor e no mundo sozinho, e o pacote de recursos dele já vem ligado. Procure &e@bubblellaneous&r no JEI para ver tudo.'
        ''
        'Para ver os datapacks de um mundo, digite &e/datapack list&r.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Minimapa do seu jeito'; marco = $true; mod = @('xaeros-minimap'); depois = 'Do seu jeito'; sub = 'Tecla Y'; d = @(
        'O minimapa vem simples: só mostra os outros jogadores, com a cabeça de cada um.'
        ''
        'Tecla &eY&r abre as opções dele: tamanho, posição, formato, informações embaixo (coordenadas, bioma, hora).'
        ''
        'Quer ver bichos e monstros também? Em &eY > Radar de entidades&r ligue as categorias que quiser.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:paper'; n = 4 }
    @{ t = 'Mapa grande e marcadores'; mod = @('xaeros-world-map'); depois = 'Minimapa do seu jeito'; d = @(
        'Tecla &eM&r abre o mapa do mundo. Clique com o botão direito em um ponto: abre um menu para &acriar um marcador&r ali. Arraste para mexer no mapa e use a roda do mouse para o zoom.'
        ''
        'Tecla &eN&r marca onde você está. Quando você morre, o mapa guarda o lugar da morte. Procure o marcador para pegar suas coisas de volta.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Teclas'; marco = $true; mod = @('controlling'); depois = 'Do seu jeito'; sub = 'Opções > Controles'; d = @(
        'Muitos mods usam teclas. Em &eOpções > Controles > Teclas&r tem busca por nome ou pela própria tecla.'
        ''
        'O pack já tirou os conflitos: a ação mais usada fica na tecla sozinha e as outras com &eAlt&r ou &eShift&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:bread'; n = 2 }
    @{ t = 'Ver mais longe'; mod = @('distanthorizons'); depois = 'Perfis de gráfico'; sub = 'Distant Horizons'; opcional = $true; d = @(
        'O &aDistant Horizons&r desenha montanhas lá no horizonte. É opcional: o instalador pergunta na primeira vez.'
        ''
        'No PC fica bonito com shader. &cNo Mac fica desligado&r, porque ele fechou o jogo nos testes.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Opções de cada mod'; depois = 'Do seu jeito'; sub = 'Opções > Mods'; d = @(
        'Quase todo mod tem opções. No menu, &eMods&r lista todos; escolha um e clique em &eConfig&r.'
        ''
        'Mudou algo e ficou estranho? Rode o comando de jogar de novo: ele reaplica o que o pack precisa.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Tudo que existe'; mod = @('completionists-index'); depois = 'Opções de cada mod'; sub = "Completionist's Index"; d = @(
        'O botão do &eCompletionist''s Index&r no inventário mostra todos os itens do jogo e dos mods, marca o que você já pegou e quanto falta de cada mod.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Mundo sozinho'; depois = 'Do seu jeito'; sub = 'Treinar sem o servidor'; d = @(
        'Este livro também funciona em &emundo sozinho&r (Um jogador). O progresso é de cada mundo: o do servidor não mistura com o seu.'
        ''
        'Bom para testar uma máquina antes de construir no servidor.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Informações na tela'; mod = @('bocchud'); depois = 'Do seu jeito'; sub = 'BoccHUD'; d = @(
        'O &eBoccHUD&r escreve no canto da tela coordenadas, direção, bioma, hora e o que mais você quiser.'
        ''
        'Aperte &eH&r para ligar e desligar. Segure &eH&r e aperte &eC&r para escolher o que aparece.'
        ''
        'Objetivo: ligar as informações e ver pelo menos uma na tela.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Câmera no ombro'; mod = @('shoulder-surfing-reloaded'); depois = 'Do seu jeito'; sub = 'Shoulder Surfing'; d = @(
        'Aperte &eF5&r: a câmera em terceira pessoa fica &apor cima do ombro&r, boa para construir e lutar.'
        ''
        'Para trocar de ombro e ajustar a distância da câmera, procure &eShoulder Surfing&r em &eOpções > Controles&r (use a busca).'
        ''
        'Objetivo: apertar &eF5&r e ver a câmera mudar.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Descrição dos itens'; mod = @('legendary-tooltips', 'item-borders'); depois = 'Do seu jeito'; sub = 'Cor da raridade'; d = @(
        'Passe o mouse em um item: a moldura da descrição e a borda do espaço no inventário mudam de cor conforme a &araridade&r.'
        ''
        'Branco é comum, amarelo é incomum, ciano é raro e roxo é épico.'
        ''
        'Objetivo: ver um item com borda colorida no inventário.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Estatísticas'; mod = @('better-stats'); depois = 'Do seu jeito'; sub = 'Better Stats'; d = @(
        'Na pausa (&eEsc&r), o botão &eEstatísticas&r abre uma tela mais completa: blocos quebrados, bichos mortos, distância andada e muito mais.'
        ''
        'Tem busca e filtro para achar o número que você quer.'
        ''
        'Objetivo: abrir a tela de estatísticas.'
        ''
        'Clique em &aConcluir&r.'
    ) }
) }
