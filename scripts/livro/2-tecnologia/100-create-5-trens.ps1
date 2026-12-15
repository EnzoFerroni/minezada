@{ t = 'Create 5: trens'; g = 'Tecnologia'; icone = 'create:track_station'; sub = 'Linhas de trem entre as bases'; m = @(
    @{ t = 'Linhas de trem'; marco = $true; sub = 'Comece por aqui'; d = @(
        'Com o Create você faz trens de verdade: trilhos que fazem curvas, estações com nome e vagões que você monta do jeito que quiser.'
        ''
        'É a melhor forma de ligar duas bases distantes. Mande o trem sozinho entre as estações.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'create:iron_sheet'; n = 4 }
    @{ t = 'Trilhos'; depois = 'Linhas de trem'; d = @(
        'Os &etrilhos do Create&r fazem curvas grandes e subidas. Clique em um ponto e depois no outro para a curva aparecer.'
        ''
        'Objetivo: 32 trilhos.'
    ); item = 'create:track'; q = 32; motivoQ = 'a receita rende muitos trilhos de uma vez'; p = 'create:track'; n = 32 }
    @{ t = 'Revestimento de trem'; depois = 'Trilhos'; d = @(
        'O &erevestimento de trem&r é feito aplicando &echapa resistente&r em um &erevestimento de latão&r.'
        ''
        'A &echapa resistente&r vem de montagem sequenciada (não do ventilador): aperte &eR&r no item para ver as receitas.'
        ''
        'Objetivo: 4 revestimentos de trem.'
    ); item = 'create:railway_casing'; q = 4 }
    @{ t = 'Estação'; depois = 'Revestimento de trem'; marco = $true; sub = 'Onde o trem para'; d = @(
        'A &eestação&r fica ao lado do trilho. É onde o trem para e onde ele é montado.'
        ''
        'Clique nela para dar um nome. Nomes diferentes deixam cada parada fácil de achar.'
        ''
        'Objetivo: fazer uma estação.'
    ); item = 'create:track_station'; p = 'create:railway_casing'; n = 2 }
    @{ t = 'Truque'; depois = 'Estação'; d = @(
        'O &etruque&r (bogie) são as rodas do trem. Todo vagão precisa de pelo menos um, apoiado no trilho.'
        ''
        'Na &eestação&r, entre no modo de montagem e clique nos trilhos destacados com o &erevestimento de trem&r para criar o truque. Outros cliques trocam o tamanho dele.'
        ''
        'Objetivo: colocar um truque em um trilho e clicar em &aConcluir&r.'
    ) }
    @{ t = 'Controles'; depois = 'Estação'; d = @(
        'Os &econtroles&r são o volante do trem e sem eles o trem não anda.'
        ''
        'Depois de montar o trem, clique neles com o botão direito para assumir a direção e use &eW A S D&r.'
        ''
        'Objetivo: fazer os controles.'
    ); item = 'create:controls' }
    @{ t = 'Montar um trem'; depois = 'Controles'; marco = $true; sub = 'Seu primeiro trem'; d = @(
        'Na estação, clique em &eMontar&r para entrar no modo de montagem. Ponha os truques no trilho e construa os blocos em cima.'
        ''
        'Cole tudo com &esuper cola&r, ponha os controles e clique em &eMontar&r de novo.'
        ''
        'Objetivo: ver o trem andar e clicar em &aConcluir&r.'
    ); p = 'create:sturdy_sheet'; n = 2 }
    @{ t = 'Horário'; sacola = 'epica'; depois = 'Montar um trem'; marco = $true; sub = 'Trem que anda sozinho'; d = @(
        'Com um &ehorário&r na mão, clique em quem está nos controles (pode ser um bicho sentado). O trem anda sozinho entre as estações da lista.'
        ''
        'Objetivo: fazer um horário.'
    ); item = 'create:schedule'; p = 'create:track'; n = 16 }
    @{ t = 'Sinais'; depois = 'Montar um trem'; d = @(
        'Os &esinais&r dividem a linha em partes. Dois trens nunca ficam na mesma parte: &asem batida&r.'
        ''
        'Objetivo: 2 sinais de trilho.'
    ); item = 'create:track_signal'; q = 2 }
    @{ t = 'Observador de trilho'; depois = 'Sinais'; opcional = $true; d = @(
        'O &eobservador de trilho&r dá sinal de redstone quando um trem passa. Bom para cancelas e luzes.'
        ''
        'Objetivo: fazer um observador de trilho.'
    ); item = 'create:track_observer' }
    @{ t = 'Porta de trem'; depois = 'Montar um trem'; opcional = $true; d = @(
        'A &eporta de trem&r abre sozinha quando o trem para na estação.'
        ''
        'Objetivo: fazer uma porta de trem.'
    ); item = 'create:train_door' }
) }
