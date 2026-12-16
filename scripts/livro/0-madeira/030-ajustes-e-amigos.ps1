@{ t = 'Ajustes e amigos'; g = 'Era da Madeira'; era = 1; icone = 'minecraft:comparator'; sub = 'Ajuste gráficos, controles e jogue com amigos'; m = @(
    @{ t = 'Do seu jeito'; id = 'Configurar o jogo > Do seu jeito'; marco = $true; depois = ''; sub = 'Nada aqui é obrigatório'; d = @(
        'O pack já vem configurado para funcionar bem. Este capítulo mostra onde mudar cada coisa, se você quiser.'
        ''
        'Veja cada opção com calma antes de avançar pelas próximas missões.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:bread'; n = 2 }
    @{ t = 'Teclas'; id = 'Configurar o jogo > Teclas'; mod = @('controlling'); depois = 'Do seu jeito'; sub = 'Opções > Controles'; d = @(
        'Muitos mods usam teclas próprias. Em &eOpções > Controles > Teclas&r você pode buscar ações pelo nome ou pela própria tecla.'
        ''
        'O pack já tirou os conflitos: a ação mais usada fica na tecla sozinha e as outras usam &eAlt&r ou &eShift&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:bread'; n = 2 }
    @{ t = 'Informações na tela'; id = 'Configurar o jogo > Informações na tela'; mod = @('bocchud'); depois = 'Do seu jeito'; sub = 'BoccHUD'; d = @(
        'O &eBoccHUD&r mostra no canto da tela coordenadas, direção, bioma, hora e outras informações.'
        ''
        'Aperte &eH&r para ligar ou desligar. Segure &eH&r e aperte &eC&r para escolher o que aparece na tela.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Câmera no ombro'; id = 'Configurar o jogo > Câmera no ombro'; opcional = $true; mod = @('shoulder-surfing-reloaded'); depois = 'Do seu jeito'; sub = 'Shoulder Surfing'; d = @(
        'Aperte &eF5&r para usar a câmera em terceira pessoa por cima do ombro, útil para construir e lutar.'
        ''
        'Para trocar de ombro ou ajustar a distância, busque &eShoulder Surfing&r em &eOpções > Controles&r.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Descrição dos itens'; id = 'Configurar o jogo > Descrição dos itens'; mod = @('legendary-tooltips', 'item-borders'); depois = 'Do seu jeito'; sub = 'Cor da raridade'; d = @(
        'Passe o mouse em um item no inventário para ver a moldura e a borda mudarem de cor conforme a raridade.'
        ''
        'Branco é comum, amarelo é incomum, ciano é raro e roxo é épico.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Estatísticas'; id = 'Configurar o jogo > Estatísticas'; mod = @('better-stats'); depois = 'Do seu jeito'; sub = 'Better Stats'; d = @(
        'Na pausa (&eEsc&r), o botão &eEstatísticas&r abre uma tela completa com blocos quebrados, bichos mortos e distância andada.'
        ''
        'A tela tem busca e filtro para você encontrar qualquer número.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Pacotes de recursos'; id = 'Configurar o jogo > Pacotes de recursos'; mod = @('fresh-animations', 'fresh-animations-extensions', '3d-crops', 'better-leaves', 'low-on-fire'); depois = 'Do seu jeito'; sub = 'Opções > Pacotes de recursos'; d = @(
        'Em &eOpções > Pacotes de recursos&r você ativa pacotes visuais sem mudar o jogo. Bichos animados, plantações em 3D, folhas cheias e fogo menor já vêm ligados.'
        ''
        'Folhas cheias pesam em computador fraco. O &eModo patinho&r vem desligado e transforma águas-vivas em patinhos de borracha e bolinhas rosa.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:painting'; n = 1 }
    @{ t = 'Perfis de gráfico'; id = 'Configurar o jogo > Perfis de gráfico'; marco = $true; mod = @('options-profiles'); depois = 'Do seu jeito'; sub = 'Opções > Perfis'; d = @(
        'Em &eOpções > Perfis&r existem 7 perfis prontos, iguais no PC e no Mac: &e1 - Mínimo&r, &e2 - Leve&r, &e3 - Médio&r, &e4 - Alto&r, &e5 - Shader Leve&r, &e6 - Shader&r e &e7 - Ultra&r.'
        ''
        'Escolha o ideal para seu aparelho e ajuste como preferir. Se travar, volte para o 1.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:torch'; n = 4 }
    @{ t = 'Shaders'; id = 'Configurar o jogo > Shaders'; opcional = $true; mod = @('iris', 'complementary-reimagined', 'bsl-shaders', 'photon-shader', 'bliss-shader', 'makeup-ultra-fast-shaders'); depois = 'Perfis de gráfico'; sub = 'Luz e sombra de cinema'; d = @(
        'Shaders deixam o jogo mais bonito, mas pesam bastante e vêm desligados. Aperte &eK&r para ligar e desligar.'
        ''
        'Troque em &eOpções > Vídeo > Shader Packs&r entre &eComplementary&r, &eBSL&r, &ePhoton&r, &eBliss&r e &eMakeUp&r. Em computador fraco ou Mac, comece pelo &e5 - Shader Leve&r.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Servidor de amigos'; id = 'Jogar junto > Servidor de amigos'; marco = $true; depois = ''; sub = 'Comece por aqui'; d = @(
        'O Minezada é um mundo dividido com amigos. Estas missões mostram como proteger seu espaço e jogar em grupo.'
        ''
        'Se alguma tecla indicada estiver diferente no seu jogo, procure o nome do mod em &eOpções > Controles&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:bread'; n = 4 }
    @{ t = 'Emotes'; id = 'Jogar junto > Emotes'; opcional = $true; mod = @('emotecraft'); depois = 'Servidor de amigos'; sub = 'Emotecraft'; d = @(
        'Aperte &e.&r (ponto) para abrir a roda de emotes e escolher ações como acenar ou dançar.'
        ''
        'Para parar, use a tecla &eParar de executar emote&r. Veja os atalhos em &eOpções > Controles > Emotecraft&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:cookie'; n = 8 }
    @{ t = 'Marcar um lugar'; id = 'Jogar junto > Marcar um lugar'; opcional = $true; mod = @('ping-wheel'); depois = 'Servidor de amigos'; d = @(
        'Aponte para um bloco ou bicho e aperte o &ebotão do meio&r do mouse (&ePing Location&r) para marcar o ponto.'
        ''
        'A marca aparece para você e seus amigos. Confira as teclas em &eOpções > Controles > Ping Wheel&r.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Seu terreno'; id = 'Jogar junto > Seu terreno'; marco = $true; mod = @('open-parties-and-claims'); depois = 'Servidor de amigos'; sub = 'Open Parties and Claims'; d = @(
        'Aperte &e,&r (vírgula) para abrir o menu &eOpen Parties and Claims&r e cuidar do seu terreno.'
        ''
        'O terreno é dividido em chunks. Use &eClaim&r para marcar um chunk como seu e &eUnclaim&r para soltar.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:torch'; n = 8 }
    @{ t = 'Grupo com os amigos'; id = 'Jogar junto > Grupo com os amigos'; mod = @('open-parties-and-claims'); depois = 'Seu terreno'; sub = 'Jogar em grupo'; d = @(
        'Abra o menu com &e,&r (vírgula) e clique em &eCriar&r para montar seu grupo e convidar amigos online pelo nome.'
        ''
        'Quem recebe o convite clica em &e[ACCEPT]&r no chat. A tela &eMeu grupo&r mostra &eMembros&r, &eOnline&r e &eConvites&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:cake'; n = 1 }
    @{ t = 'Desmaiado, não morto'; id = 'Jogar junto > Desmaiado, não morto'; mod = @('hardcore-revival'); depois = 'Servidor de amigos'; sub = 'Hardcore Revival'; d = @(
        'Quando a vida acaba, você fica &enocauteado&r em vez de morrer na hora. A tela mostra os segundos para ser resgatado.'
        ''
        'Um amigo pode chegar perto e segurar o clique para salvar você. Sozinho, a tela mostra qual tecla aperta para morrer.'
        ''
        'Clique em &aConcluir&r.'
    ) }
) }
