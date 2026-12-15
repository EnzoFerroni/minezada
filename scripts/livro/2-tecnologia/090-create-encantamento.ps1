@{ t = 'Create: encantamento'; g = 'Tecnologia'; icone = 'create_enchantment_industry:blaze_enchanter'; sub = 'Create Enchantment Industry: encantar com XP líquido'; m = @(
    @{ t = 'Encantar com máquinas'; marco = $true; sub = 'Comece por aqui'; d = @(
        'O &eencantador de blaze&r encanta itens sozinho, usando &bXP líquido&r no lugar da mesa de encantamento. Ele é feito na mesa de ferraria: aperte &eR&r no item para ver o molde e os materiais.'
        ''
        'Aperte &eW&r no item para ajustar o nível e ligar o &bXP líquido&r (que vem do &eesmeril mecânico&r ou do &eralo&r).'
        ''
        'Objetivo: fazer o encantador de blaze.'
    ); item = 'create_enchantment_industry:blaze_enchanter'; p = 'minecraft:experience_bottle'; n = 8 }
    @{ t = '> Create 4'; link = 'Create 4: fluidos e vapor > Canos'; depois = 'Encantar com máquinas' }
    @{ t = 'Esmeril mecânico'; depois = 'Encantar com máquinas'; d = @(
        'O &eesmeril mecânico&r sozinho desencanta e lixa itens à mão. Para devolver o &bXP líquido&r, clique com ele em um &eralo&r e ponha outro &eesmeril mecânico&r em cima.'
        ''
        'Aperte &eW&r no item para ver a montagem.'
        ''
        'Objetivo: fazer o esmeril mecânico.'
    ); item = 'create_enchantment_industry:mechanical_grindstone' }
    @{ t = 'Forja de blaze'; depois = 'Encantar com máquinas'; opcional = $true; d = @(
        'A &eforja de blaze&r junta encantos e faz receitas especiais com XP líquido. Veja no JEI (&eR&r no item).'
        ''
        'Objetivo: fazer a forja de blaze.'
    ); item = 'create_enchantment_industry:blaze_forger' }
    @{ t = 'Impressora'; depois = 'Encantar com máquinas'; opcional = $true; d = @(
        'A &eimpressora&r copia livros encantados e livros escritos usando XP líquido.'
        ''
        'Objetivo: fazer a impressora.'
    ); item = 'create_enchantment_industry:printer' }
    @{ t = 'Lanterna de XP'; depois = 'Encantar com máquinas'; opcional = $true; d = @(
        'A &elanterna de experiência&r ilumina e guarda XP. Fica bonita na base.'
        ''
        'Objetivo: fazer a lanterna de experiência.'
    ); item = 'create_enchantment_industry:experience_lantern' }
) }
