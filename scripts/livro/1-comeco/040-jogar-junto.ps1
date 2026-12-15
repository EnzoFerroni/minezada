@{ t = 'Jogar junto'; g = 'Começo'; icone = 'minecraft:player_head'; sub = 'Terreno protegido, grupo com os amigos e emotes'; m = @(
    @{ t = 'Servidor de amigos'; marco = $true; sub = 'Comece por aqui'; d = @(
        'O Minezada é um mundo dividido com os amigos. Estas missões mostram como proteger o que é seu, jogar em grupo e se divertir junto.'
        ''
        'Cada missão diz qual tecla apertar. Se a tecla estiver diferente no seu jogo, procure o nome do mod em &eOpções > Controles&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:bread'; n = 4 }
    @{ t = 'Seu terreno'; marco = $true; mod = @('open-parties-and-claims'); depois = 'Servidor de amigos'; sub = 'Open Parties and Claims'; d = @(
        'Aperte a tecla &e,&r (vírgula) para abrir o menu &eOpen Parties and Claims&r. É nele que você cuida do seu terreno e do seu grupo.'
        ''
        'O terreno é dividido em quadrados chamados chunks. O botão &eClaim&r marca um chunk como seu e o botão &eUnclaim&r solta o chunk de novo.'
        ''
        'Se a tecla não abrir nada, procure &eOpen Parties and Claims Menu&r em &eOpções > Controles&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:torch'; n = 8 }
    @{ t = 'Grupo com os amigos'; marco = $true; sub = 'Jogar em grupo'; mod = @('open-parties-and-claims'); depois = 'Seu terreno'; d = @(
        'Abra o menu com &e,&r (vírgula) e use o botão &eCriar&r para fazer o seu grupo. Depois convide os amigos pelo nome.'
        ''
        'Quem recebe o convite vê no chat uma mensagem com o botão &e[ACCEPT]&r. É só clicar nele para entrar.'
        ''
        'A tela &eMeu grupo&r tem as abas &eMembros&r, &eOnline&r e &eConvites&r. O amigo precisa estar online para ser convidado.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:cake'; n = 1 }
    @{ t = 'Emotes'; marco = $true; mod = @('emotecraft'); depois = 'Servidor de amigos'; sub = 'Emotecraft'; d = @(
        'Aperte a tecla &e.&r (ponto) para abrir a &eroda de emotes&r. Escolha um emote nela, como acenar ou dançar.'
        ''
        'Para parar o emote, use a tecla &eParar de executar emote&r. Você acha as teclas em &eOpções > Controles > Emotecraft&r.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:cookie'; n = 8 }
    @{ t = 'Marcar um lugar'; mod = @('ping-wheel'); depois = 'Servidor de amigos'; opcional = $true; d = @(
        'Aponte para um bloco ou bicho e use a tecla &ePing Location&r. Aparece uma marca nesse ponto para você e para os amigos.'
        ''
        'Neste pack a tecla é o &ebotão do meio&r do mouse. A lista de teclas fica em &eOpções > Controles > Ping Wheel&r.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Desmaiado, não morto'; depois = 'Servidor de amigos'; mod = @('hardcore-revival'); sub = 'Hardcore Revival'; d = @(
        'Quando a vida acaba, você fica &enocauteado&r em vez de morrer na hora. A tela mostra os segundos que faltam para ser resgatado.'
        ''
        'Um amigo precisa chegar perto e &asegurar o clique&r em você, como a tela dele indica (&eAguarde ... para resgatar&r). Aparece &eResgatando&r até acabar.'
        ''
        'Sem ninguém por perto, a tela diz qual tecla apertar para morrer de vez (&ePressione ... para morrer&r).'
        ''
        'Clique em &aConcluir&r.'
    ) }
) }
