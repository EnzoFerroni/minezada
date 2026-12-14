@{ t = 'Create: encantamento'; g = 'Tecnologia'; icone = 'create_enchantment_industry:blaze_enchanter'; sub = 'Create Enchantment Industry: encantar com XP líquido'; m = @(
    @{ t = 'Encantar com máquinas'; marco = $true; sub = 'Comece por aqui'; d = @(
        'O &eencantador de blaze&r encanta itens sozinho, usando &eXP líquido&r no lugar da mesa de encantamento.'
        ''
        'Veja no JEI e no Ponder (&eW&r no item) como juntar o XP líquido e montar a linha.'
        ''
        'Objetivo: fazer o encantador de blaze.'
    ); item = 'create_enchantment_industry:blaze_enchanter' }
    @{ t = '> Create 4'; link = 'Create 4: fluidos e vapor > Canos'; depois = 'Encantar com máquinas' }
    @{ t = 'Esmeril mecânico'; depois = 'Encantar com máquinas'; d = @(
        'O &eesmeril mecânico&r tira os encantos de um item e devolve o XP em líquido.'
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
