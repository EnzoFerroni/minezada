@{ t = 'Create 4: vapor'; g = 'Create'; era = 4; icone = 'create:steam_engine'; sub = 'Fluidos, vapor, velas especiais e encantamento com XP'; m = @(
    @{ t = 'Líquidos e vapor'; id = 'Create 4: fluidos e vapor > Líquidos e vapor'; marco = $true; depois = ''; sub = 'Comece por aqui'; d = @(
        'O Create também movimenta &bfluidos&r, como água, lava, leite, mel e outros líquidos do jogo.'
        ''
        'Neste capítulo, você vai ligar tanques com canos, encher itens e, no final, gerar vapor, a fonte de giro mais forte do mod.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'create:copper_sheet'; n = 4 }
    @{ t = 'Canos'; id = 'Create 4: fluidos e vapor > Canos'; item = 'create:fluid_pipe'; q = 8; depois = 'Líquidos e vapor'; d = @(
        'Os &ecanos&r levam líquidos de um lugar para outro, ligando tanques e máquinas pelo caminho.'
        ''
        'Sozinhos, os canos não empurram nada: você ainda vai precisar de uma bomba para mover o líquido.'
        ''
        'Objetivo: 8 canos.'
    ) }
    @{ t = 'Tanque'; id = 'Create 4: fluidos e vapor > Tanque'; item = 'create:fluid_tank'; q = 4; depois = 'Canos'; d = @(
        'O &etanque&r serve para guardar líquidos que chegam ou saem pelos canos.'
        ''
        'Quando você coloca vários tanques juntos, eles se unem e viram um tanque grande, com muito mais espaço.'
        ''
        'Objetivo: 4 tanques.'
    ) }
    @{ t = 'Bomba'; id = 'Create 4: fluidos e vapor > Bomba'; marco = $true; item = 'create:mechanical_pump'; depois = 'Canos'; sub = 'Empurrar o líquido'; d = @(
        'A &ebomba&r recebe giro e empurra o líquido pelo cano, sempre no sentido indicado pelas setas.'
        ''
        'Se precisar mudar a direção do líquido, gire a bomba com a &echave inglesa&r para inverter o sentido.'
        ''
        'Objetivo: fazer uma bomba.'
    ); p = 'create:copper_sheet'; n = 4 }
    @{ t = 'Válvula'; id = 'Create 4: fluidos e vapor > Válvula'; opcional = $true; item = 'create:fluid_valve'; depois = 'Canos'; d = @(
        'A &eválvula&r abre e fecha a passagem do cano quando recebe giro, ajudando a controlar o fluxo.'
        ''
        'Existe também o &ecano inteligente&r, que possui filtro para deixar passar apenas o líquido escolhido.'
        ''
        'Objetivo: fazer uma válvula.'
    ) }
    @{ t = 'Bico'; id = 'Create 4: fluidos e vapor > Bico'; item = 'create:spout'; depois = 'Bomba'; d = @(
        'O &ebico&r recebe líquido por um cano ligado a ele e despeja esse fluido em cima de um depósito ou esteira.'
        ''
        'Ele serve para encher garrafas, baldes e fazer receitas especiais que pedem líquidos.'
        ''
        'Objetivo: fazer um bico.'
    ) }
    @{ t = 'Ralo'; id = 'Create 4: fluidos e vapor > Ralo'; item = 'create:item_drain'; depois = 'Bomba'; d = @(
        'O &eralo&r retira líquidos de baldes, garrafas e poções, deixando o fluido pronto para seguir pelos canos.'
        ''
        'Clique nele segurando o item na mão, ou passe os itens pela lateral usando esteira ou funil.'
        ''
        'Objetivo: fazer um ralo.'
    ) }
    @{ t = 'Mangueira'; id = 'Create 4: fluidos e vapor > Mangueira'; item = 'create:hose_pulley'; sacola = 'epica'; depois = 'Bomba'; d = @(
        'A &epolia de mangueira&r serve para tirar líquido de uma área ou colocar líquido nela.'
        ''
        'Quando você usa a mangueira em um lago bem grande, a &bágua&r tirada dali nunca acaba.'
        ''
        'Objetivo: fazer uma polia de mangueira.'
    ); p = 'create:fluid_pipe'; n = 4 }
    @{ t = 'Motor a vapor'; id = 'Create 4: fluidos e vapor > Motor a vapor'; marco = $true; item = 'create:steam_engine'; depois = 'Bomba'; sub = 'A força mais forte'; d = @(
        'Junte pelo menos &e4 tanques&r com &equeimadores de blaze&r embaixo e bombeie &bágua&r para gerar vapor. Os óculos mostram se falta água, tamanho ou calor.'
        ''
        'Ponha o &emotor a vapor&r na lateral do tanque com um eixo. Mais queimadores e tanques permitem mais motores. Aperte &eW&r para ver a posição.'
        ''
        'Objetivo: fazer um motor a vapor.'
    ); p = 'minecraft:coal_block'; n = 8 }
    @{ t = 'Velas especiais'; id = 'Create: Dreams and Desires > Velas especiais'; marco = $true; item = 'dndesires:freezing_sail'; depois = ''; sub = 'Dreams and Desires'; d = @(
        'As &evelas catalisadoras&r dão novos efeitos ao vento do &eventilador revestido&r: a de congelar congela, a &evela de lixar&r lixa e a &evela de ferver&r ferve os itens.'
        ''
        'Coloque a vela na frente do ventilador para o ar atravessar ela e atingir os itens. Aperte &eR&r na vela para ver a receita.'
        ''
        'Objetivo: fazer a vela de congelar.'
    ); p = 'create:white_sail'; n = 2 }
    @{ t = 'Motor Stirling'; id = 'Create: Dreams and Desires > Motor Stirling'; item = 'dndesires:stirling_engine'; depois = 'Velas especiais'; d = @(
        'O &emotor Stirling&r funciona usando calor para produzir movimento de giro.'
        ''
        'Ele é uma fonte de força pequena e simples, prática para ligar máquinas menores.'
        ''
        'Objetivo: fazer o motor Stirling.'
    ); p = 'create:iron_sheet'; n = 4 }
    @{ t = 'Prensa hidráulica'; id = 'Create: Dreams and Desires > Prensa hidráulica'; item = 'dndesires:hydraulic_press'; depois = 'Velas especiais'; d = @(
        'A &eprensa hidráulica&r e o &eventilador industrial&r são versões mais fortes das máquinas comuns do Create.'
        ''
        'Comece pela prensa hidráulica quando quiser evoluir sua oficina com equipamentos mais potentes.'
        ''
        'Objetivo: fazer a prensa hidráulica.'
    ); p = 'create:copper_casing'; n = 1 }
    @{ t = 'Ventilador industrial'; id = 'Create: Dreams and Desires > Ventilador industrial'; opcional = $true; item = 'dndesires:industrial_fan'; depois = 'Prensa hidráulica'; d = @(
        'O &eventilador industrial&r é uma versão melhorada que sopra com muito mais força do que o ventilador comum.'
        ''
        'Ele é opcional, mas ajuda bastante quando você quiser mais potência no vento.'
        ''
        'Objetivo: fazer o ventilador industrial.'
    ) }
    @{ t = 'Encantar com máquinas'; id = 'Create: encantamento > Encantar com máquinas'; marco = $true; item = 'create_enchantment_industry:blaze_enchanter'; depois = ''; sub = 'Magia com XP líquido'; d = @(
        'O &eencantador de blaze&r encanta itens sozinho usando &bXP líquido&r no lugar da mesa de encantamento. Ele é feito na mesa de ferraria: aperte &eR&r para ver o molde e os materiais.'
        ''
        'Aperte &eW&r nele para ajustar o nível e ligar o &bXP líquido&r, que vem do &eesmeril mecânico&r ou do &eralo&r.'
        ''
        'Objetivo: fazer o encantador de blaze.'
    ); p = 'minecraft:experience_bottle'; n = 8 }
    @{ t = 'Esmeril mecânico'; id = 'Create: encantamento > Esmeril mecânico'; item = 'create_enchantment_industry:mechanical_grindstone'; depois = 'Encantar com máquinas'; d = @(
        'O &eesmeril mecânico&r sozinho desencanta e lixa itens na mão. Para recuperar o &bXP líquido&r, clique com o item em um &eralo&r e ponha outro &eesmeril mecânico&r em cima.'
        ''
        'Aperte &eW&r no item para ver a montagem completa.'
        ''
        'Objetivo: fazer o esmeril mecânico.'
    ) }
    @{ t = 'Forja de blaze'; id = 'Create: encantamento > Forja de blaze'; opcional = $true; item = 'create_enchantment_industry:blaze_forger'; depois = 'Encantar com máquinas'; d = @(
        'A &eforja de blaze&r junta encantamentos em itens e também faz receitas especiais usando &bXP líquido&r.'
        ''
        'Para conferir as combinações possíveis, procure no JEI apertando &eR&r em cima do item.'
        ''
        'Objetivo: fazer a forja de blaze.'
    ) }
    @{ t = 'Impressora'; id = 'Create: encantamento > Impressora'; opcional = $true; item = 'create_enchantment_industry:printer'; depois = 'Encantar com máquinas'; d = @(
        'A &eimpressora&r permite copiar livros encantados e livros escritos consumindo &bXP líquido&r no processo.'
        ''
        'Ela é opcional, mas facilita muito quando você precisa duplicar bons encantamentos.'
        ''
        'Objetivo: fazer a impressora.'
    ) }
    @{ t = 'Montar a caldeira'; depois = 'Motor a vapor'; d = @(
        'Junte pelo menos 4 &etanques&r (&eW&r no item) em cima de &equeimadores de blaze&r (&eW&r no item).'
        ''
        'Prenda o &emotor a vapor&r (&eW&r no item) na lateral do tanque e clique nele com um &eeixo&r (&eW&r no item) para criar a saída de giro.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Ligar a água'; depois = 'Montar a caldeira'; d = @(
        'Ligue &ecanos&r (&eW&r no item) com uma &ebomba&r (&eW&r no item) de uma fonte de &bágua&r até o &etanque&r, com a seta apontando para dentro.'
        ''
        'Alimente os queimadores e dê giro na bomba para a &bágua&r entrar na caldeira.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Testar o vapor'; depois = 'Ligar a água'; marco = $true; sub = 'Projeto a vapor'; item = 'create:steam_whistle'; q = 1; d = @(
        'Faça 1 &eapito a vapor&r (&eW&r no item; aperte &eR&r para ver a receita) e coloque no &etanque&r.'
        ''
        'Olhe o nível da caldeira com os &eóculos de engenheiro&r, mande redstone no apito para ele tocar e confira o eixo do motor girando.'
        ''
        'Objetivo: 1 apito a vapor.'
    ); p = 'create:fluid_tank'; n = 4 }
) }
