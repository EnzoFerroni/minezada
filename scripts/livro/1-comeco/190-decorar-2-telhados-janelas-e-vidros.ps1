@{ t = 'Decorar 2: telhados, janelas e vidros'; g = 'Começo'; icone = 'mcwroofs:oak_roof'; sub = 'Telhados, janelas e vidros conectados'; m = @(
    @{ t = 'Telhado de verdade'; marco = $true; sub = 'Macaw''s Roofs'; d = @(
        'O &eMacaw''s Roofs&r tem telhados em várias formas, de várias madeiras e de pedra.'
        ''
        'Na &emesa de trabalho&r, junte &e2 troncos de carvalho&r e &e1 graveto&r. Rende 2 &eTelhados de Carvalho&r. Aperte &eR&r no item no JEI para ver o desenho.'
        ''
        'Para outra madeira, troque o tronco pelo da madeira que quiser.'
        ''
        'Objetivo: 8 telhados de carvalho.'
    ); item = 'mcwroofs:oak_roof'; q = 8 }
    @{ t = 'Sótão'; depois = 'Telhado de verdade'; d = @(
        'O &eTelhado de Sótão de Carvalho&r tem janela, para o quarto debaixo do telhado.'
        ''
        'Na &emesa de trabalho&r: &e2 troncos de carvalho&r e &e1 vidro&r. Rende 2.'
        ''
        'Objetivo: 1 telhado de sótão.'
    ); item = 'mcwroofs:oak_attic_roof' }
    @{ t = 'Cumeeira'; depois = 'Telhado de verdade'; d = @(
        'O &eTopo de Telhado de Carvalho&r fecha a parte de cima, onde os dois lados do telhado se encontram.'
        ''
        'Na &emesa de trabalho&r, em uma linha: &etronco, graveto, tronco&r. Rende 2.'
        ''
        'Objetivo: 1 cumeeira.'
    ); item = 'mcwroofs:oak_top_roof' }
    @{ t = 'Telhado íngreme'; depois = 'Telhado de verdade'; d = @(
        'O &eTelhado de Base Íngreme de Carvalho&r sobe mais rápido que o comum.'
        ''
        'Na &emesa de trabalho&r: &e4 troncos de carvalho&r e &e1 graveto&r. Rende 4.'
        ''
        'Objetivo: 1 telhado íngreme.'
    ); item = 'mcwroofs:oak_steep_roof' }
    @{ t = 'Beiral'; depois = 'Telhado íngreme'; opcional = $true; d = @(
        'O &eTelhado de Base Inferior de Carvalho&r é uma peça mais baixa, boa para a beirada.'
        ''
        'Na &emesa de trabalho&r: &e4 troncos de carvalho&r e &e1 graveto&r. Rende 4.'
        ''
        'Objetivo: 1 telhado de baixo.'
    ); item = 'mcwroofs:oak_lower_roof' }
    @{ t = 'Íngreme com degrau'; depois = 'Telhado íngreme'; opcional = $true; d = @(
        'O &eTelhado de Topo Íngreme de Carvalho&r combina com o telhado íngreme. Coloque um perto do outro para ver como encaixam.'
        ''
        'Na &emesa de trabalho&r: &e3 troncos de carvalho&r e &e1 graveto&r. Rende 3.'
        ''
        'Objetivo: 1 telhado íngreme com degrau.'
    ); item = 'mcwroofs:oak_upper_steep_roof' }
    @{ t = 'Telhado de tábuas'; depois = 'Telhado de verdade'; opcional = $true; d = @(
        'O &eTelhado de Tábuas de Carvalho&r tem a textura de tábuas.'
        ''
        'Na &emesa de trabalho&r: &e2 tábuas de carvalho&r e &e1 graveto&r. Rende 2.'
        ''
        'Objetivo: 1 telhado de tábuas.'
    ); item = 'mcwroofs:oak_planks_roof' }
    @{ t = 'Telhado de pedra'; depois = 'Telhado de verdade'; d = @(
        'O &eTelhado de Pedra&r serve para castelos e casas mais fortes.'
        ''
        'Ponha &e1 pedra&r no &ecortador de pedras&r e pegue o telhado. Rende 1.'
        ''
        'Objetivo: 1 telhado de pedra.'
    ); item = 'mcwroofs:stone_roof' }
    @{ t = 'Sótão escuro'; depois = 'Sótão'; opcional = $true; d = @(
        'O sótão também existe em outras madeiras. Faça o &eTelhado de Sótão de Carvalho Escuro&r.'
        ''
        'Na &emesa de trabalho&r: &e2 troncos de carvalho escuro&r e &e1 vidro&r. Rende 2.'
        ''
        'Objetivo: 1 sótão de carvalho escuro.'
    ); item = 'mcwroofs:dark_oak_attic_roof' }
    @{ t = 'Sótão de pedra'; depois = 'Telhado de pedra'; opcional = $true; d = @(
        'O &eTelhado de Sótão de Pedra&r é o sótão em pedra.'
        ''
        'Ponha &e1 pedra&r no &ecortador de pedras&r e pegue o telhado. Rende 1.'
        ''
        'Objetivo: 1 sótão de pedra.'
    ); item = 'mcwroofs:stone_attic_roof' }
    @{ t = 'Janela'; marco = $true; depois = 'Decorar 1: móveis e interior > Casa com cara de casa'; sub = 'Macaw''s Windows'; d = @(
        'O &eMacaw''s Windows&r tem janelas, persianas, portinholas e parapeitos.'
        ''
        'Primeiro faça a &eBase de Janela&r na &emesa de trabalho&r: &e8 gravetos&r em volta de &e1 vidro&r. Rende 4.'
        ''
        'Depois ponha &e4 bases&r em cruz com &e1 tronco de carvalho&r no meio. Rende 4 &eJanelas Redimensionáveis de Carvalho&r.'
        ''
        'Objetivo: 4 janelas de carvalho.'
    ); item = 'mcwwindows:oak_window'; q = 4 }
    @{ t = 'Janela de quatro'; depois = 'Janela'; d = @(
        'A &eJanela de Quatro Painéis de Carvalho&r tem quatro vidros.'
        ''
        'Junte &e2 Bases de Janela&r para fazer &e2 Bases de Meio Painel&r. Junte 2 delas para fazer &e2 Bases de Quatro Painéis&r (tudo sem forma, na mesa de trabalho).'
        ''
        'Então ponha &e8 bases de quatro painéis&r em volta de &e1 tronco de carvalho&r. Rende 8.'
        ''
        'Objetivo: 1 janela de quatro.'
    ); item = 'mcwwindows:oak_four_window' }
    @{ t = 'Janela de pedra'; depois = 'Janela'; d = @(
        'A &eJanela Redimensionável de Pedra&r tem moldura de pedra.'
        ''
        'Na &emesa de trabalho&r: &e4 Bases de Janela&r em cruz com &e1 pedra&r no meio. Rende 4.'
        ''
        'Objetivo: 1 janela de pedra.'
    ); item = 'mcwwindows:stone_window' }
    @{ t = 'Persiana'; depois = 'Janela'; d = @(
        'As &ePersianas de Carvalho&r abrem e fecham. Veja como se comportam ao clicar nelas depois de colocar.'
        ''
        'Na &emesa de trabalho&r: &e3 lajes de carvalho&r em cima e &e6 gravetos&r embaixo. Rende 3.'
        ''
        'Objetivo: 1 persiana.'
    ); item = 'mcwwindows:oak_blinds' }
    @{ t = 'Veneziana'; depois = 'Persiana'; d = @(
        'A &ePersiana de Carvalho&r (no singular) é a portinhola de janela. Ela tem estado aberto e fechado, como um alçapão.'
        ''
        'Na &emesa de trabalho&r: &e3 alçapões de carvalho&r em coluna. Rende 3.'
        ''
        'Objetivo: 1 veneziana.'
    ); item = 'mcwwindows:oak_shutter' }
    @{ t = 'Seteira'; depois = 'Janela de pedra'; opcional = $true; d = @(
        'A &eSeteira de Tijolos de Pedra&r é a fresta estreita dos castelos.'
        ''
        'Na &emesa de trabalho&r: &e4 tijolos de pedra&r e &e2 lajes de tijolos de pedra&r. Rende 3. Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 1 seteira.'
    ); item = 'mcwwindows:stone_brick_arrow_slit' }
    @{ t = 'Janela gótica'; depois = 'Janela de pedra'; opcional = $true; d = @(
        'A &eJanela Gótica de Tijolos de Pedra&r é boa para igrejas e castelos.'
        ''
        'Na &emesa de trabalho&r: &e4 tijolos de pedra&r em cruz com &e1 vidraça&r no meio. Rende 4.'
        ''
        'Objetivo: 1 janela gótica.'
    ); item = 'mcwwindows:stone_brick_gothic' }
    @{ t = 'Parapeito'; depois = 'Janela'; opcional = $true; d = @(
        'O &eParapeito de Tábuas de Carvalho&r vai embaixo da janela.'
        ''
        'Na &emesa de trabalho&r: &e5 gravetos&r e &e1 tábua de carvalho&r. Rende 5. Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 1 parapeito.'
    ); item = 'mcwwindows:oak_plank_parapet' }
    @{ t = 'Janela de tronco'; depois = 'Janela'; opcional = $true; d = @(
        'A &eJanela Redimensionável de Carvalho Descascado&r usa o tronco descascado.'
        ''
        'Na &emesa de trabalho&r: &e4 Bases de Janela&r em cruz com &e1 tronco de carvalho descascado&r no meio. Rende 4.'
        ''
        'Objetivo: 1 janela de tronco.'
    ); item = 'mcwwindows:stripped_oak_log_window' }
    @{ t = 'Vidro limpo'; depois = 'Decorar 1: móveis e interior > Casa com cara de casa'; sub = 'Connected Glass'; d = @(
        'O &eConnected Glass&r tem vidros que se conectam ao vidro vizinho, sem moldura entre eles.'
        ''
        'Primeiro faça o &eVidro Conectado&r: &e4 vidros&r em quadrado na &emesa de trabalho&r. Rende 4.'
        ''
        'Depois &e4 Vidros Conectados&r em quadrado fazem &e4 Vidros Límpidos&r.'
        ''
        'Objetivo: 8 vidros limpos.'
    ); item = 'connectedglass:clear_glass'; q = 8 }
    @{ t = 'Vidro sem borda'; depois = 'Vidro limpo'; d = @(
        'O &eVidro Conectado&r junta com os vizinhos e forma uma janela só.'
        ''
        'Na &emesa de trabalho&r: &e4 vidros&r em quadrado. Rende 4.'
        ''
        'Objetivo: 8 vidros sem borda.'
    ); item = 'connectedglass:borderless_glass'; q = 8 }
    @{ t = 'Vidro arranhado'; depois = 'Vidro limpo'; d = @(
        'O &eVidro Arranhado&r tem riscos na textura.'
        ''
        'Na &emesa de trabalho&r: &e4 Vidros Límpidos&r em quadrado. Rende 4.'
        ''
        'Objetivo: 8 vidros arranhados.'
    ); item = 'connectedglass:scratched_glass'; q = 8 }
    @{ t = 'Painel limpo'; depois = 'Vidro limpo'; d = @(
        'A &eVidraça Límpida&r é a versão fina do vidro.'
        ''
        'Na &emesa de trabalho&r: &e6 Vidros Límpidos&r (duas fileiras de 3). Rende 16.'
        ''
        'Objetivo: 8 painéis de vidro limpo.'
    ); item = 'connectedglass:clear_glass_pane'; q = 8 }
    @{ t = 'Vidro azul conectado'; depois = 'Vidro sem borda'; opcional = $true; d = @(
        'O &eVidro Azul Conectado&r tem cor e também se conecta.'
        ''
        'Na &emesa de trabalho&r: &e4 vidros azuis&r em quadrado. Rende 4. Ou ponha 1 corante azul no meio de 8 Vidros Conectados.'
        ''
        'Objetivo: 8 vidros azuis conectados.'
    ); item = 'connectedglass:borderless_glass_blue'; q = 8 }
) }
