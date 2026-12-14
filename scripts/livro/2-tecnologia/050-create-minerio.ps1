@{ t = 'Create: minério'; g = 'Tecnologia'; icone = 'createoreexcavation:drilling_machine'; sub = 'Create Ore Excavation: veios de minério sem fim'; m = @(
    @{ t = 'Minério infinito'; marco = $true; sub = 'Comece por aqui'; d = @(
        'Há &everos de minério&r escondidos embaixo dos chunks. O &elocalizador de veios&r diz o que tem no chunk onde você está.'
        ''
        'Depois de achar um veio, uma máquina tira minério dele &asem acabar&r.'
        ''
        'Objetivo: fazer o localizador de veios.'
    ); item = 'createoreexcavation:vein_finder' }
    @{ t = 'Broca'; depois = 'Minério infinito'; d = @(
        'A &ebroca&r é a peça que gasta e fura o veio. Quanto melhor o material, mais ela dura.'
        ''
        'Objetivo: fazer uma broca.'
    ); item = 'createoreexcavation:drill' }
    @{ t = 'Perfuratriz'; depois = 'Broca'; marco = $true; sub = 'Tirar minério'; d = @(
        'A &eperfuratriz&r fica em cima de um veio. Com uma broca e giro, ela tira minério sem acabar.'
        ''
        'Veja no Ponder (&eW&r no item) como montar.'
        ''
        'Objetivo: fazer a perfuratriz.'
    ); item = 'createoreexcavation:drilling_machine' }
    @{ t = 'Ligar o giro'; depois = 'Perfuratriz'; mod = @('create-ore-excavation'); d = @(
        'A perfuratriz precisa de força de giro, como as outras máquinas do Create. Ligue um eixo na entrada dela.'
        ''
        'Objetivo: ligar a perfuratriz e clicar em &aConcluir&r.'
    ) }
    @{ t = 'Broca de diamante'; depois = 'Broca'; opcional = $true; d = @(
        'A &ebroca de diamante&r é uma broca melhor, para quem já tem diamante de sobra.'
        ''
        'Objetivo: fazer a broca de diamante.'
    ); item = 'createoreexcavation:diamond_drill' }
    @{ t = 'Atlas de veios'; depois = 'Minério infinito'; opcional = $true; d = @(
        'O &eatlas&r guarda os veios que você já achou, para não perder o lugar.'
        ''
        'Objetivo: fazer o atlas de veios.'
    ); item = 'createoreexcavation:vein_atlas' }
) }
