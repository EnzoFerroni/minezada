@{ t = 'Create: energia'; g = 'Tecnologia'; icone = 'createaddition:electric_motor'; sub = 'Create Crafts and Additions: eletricidade'; m = @(
    @{ t = 'Giro vira energia'; marco = $true; mod = @('createaddition'); sub = 'Comece por aqui'; d = @(
        'O &eCreate Crafts and Additions&r liga o Create à &eenergia elétrica&r (FE), a mesma que as máquinas de outros mods usam.'
        ''
        'O giro vira energia no &ealternador&r. A energia anda por &efio&r e vira giro de novo no &emotor elétrico&r. Assim uma fábrica longe recebe força sem eixos.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'create:andesite_alloy'; n = 8 }
    @{ t = '> Create 1'; link = 'Create 1: o básico > O que é o Create'; depois = 'Giro vira energia' }
    @{ t = 'Laminador'; depois = 'Giro vira energia'; d = @(
        'O &elaminador&r gira e transforma lingotes em &ehastes&r e chapas em &efios&r. Ele precisa de força de giro.'
        ''
        'Veja no Ponder (&eW&r no item) como encaixar o laminador.'
        ''
        'Objetivo: fazer o laminador.'
    ); item = 'createaddition:rolling_mill' }
    @{ t = 'Fio de cobre'; depois = 'Laminador'; d = @(
        'Com o laminador girando, ponha uma &echapa de cobre&r nele para sair &efio de cobre&r (lingote gera haste). Clique com o botão direito no laminador para pegar a saída.'
        ''
        'Objetivo: 8 fios de cobre.'
    ); item = 'createaddition:copper_wire'; q = 8 }
    @{ t = 'Carretel'; depois = 'Fio de cobre'; d = @(
        'O &ecarretel&r guarda o fio. Sem ele você não consegue ligar um conector ao outro.'
        ''
        'Não sabe a receita? Aperte &eR&r no item, no JEI.'
        ''
        'Objetivo: 2 carretéis de cobre.'
    ); item = 'createaddition:copper_spool'; q = 2 }
    @{ t = 'Alternador'; depois = 'Carretel'; marco = $true; sub = 'Gerar energia'; d = @(
        'O &ealternador&r recebe giro e faz &benergia elétrica&r. Quanto mais forte o giro, mais energia.'
        ''
        'Ligue o alternador em uma roda d''água, em um moinho de vento ou em outra fonte de força do Create.'
        ''
        'Objetivo: fazer o alternador.'
    ); item = 'createaddition:alternator'; p = 'minecraft:copper_ingot'; n = 8 }
    @{ t = 'Conectores'; depois = 'Alternador'; d = @(
        'Cada máquina precisa de um &econector&r. O conector é a tomada: a energia entra e sai por ele.'
        ''
        'Objetivo: 2 conectores.'
    ); item = 'createaddition:connector'; q = 2 }
    @{ t = 'Ligar o fio'; depois = 'Conectores'; mod = @('createaddition'); d = @(
        'Ponha um conector junto do alternador e outro junto da máquina que vai usar a energia.'
        ''
        'Clique com o &ecarretel&r em um conector e depois no outro: o fio liga os dois.'
        ''
        'Objetivo: ligar dois conectores e clicar em &aConcluir&r.'
    ) }
    @{ t = 'Motor elétrico'; depois = 'Ligar o fio'; marco = $true; sub = 'Energia vira giro'; d = @(
        'O &emotor elétrico&r faz o contrário do alternador: &benergia&r vira giro. Dá para escolher a velocidade.'
        ''
        'Com ele, uma máquina do Create funciona longe da fonte, só com um fio.'
        ''
        'Objetivo: fazer o motor elétrico.'
    ); item = 'createaddition:electric_motor'; p = 'minecraft:gold_ingot'; n = 4 }
    @{ t = 'Electrum'; depois = 'Motor elétrico'; marco = $true; sub = 'Fio melhor'; d = @(
        'O &eelectrum&r leva energia melhor que o cobre. Como o pack não tem prata, a mistura no misturador fica desativada.'
        ''
        'Triture &eocro&r ou &etufo&r nos britadores para conseguir pepitas de electrum. Aperte &eR&r no lingote para ver a receita no JEI.'
        ''
        'Objetivo: 4 lingotes de electrum.'
    ); item = 'createaddition:electrum_ingot'; q = 4; p = 'create:brass_ingot'; n = 4 }
    @{ t = 'Acumulador'; depois = 'Electrum'; marco = $true; sub = 'Guardar energia'; d = @(
        'O &eacumulador&r é uma bateria grande e pode ser montado em vários blocos juntos. Ele guarda energia para a noite e para quando o giro para.'
        ''
        'Configure um conector para entrada e outro para saída com a chave inglesa.'
        ''
        'Objetivo: fazer o acumulador.'
    ); item = 'createaddition:modular_accumulator'; p = 'create:brass_ingot'; n = 4 }
    @{ t = 'Energia portátil'; depois = 'Acumulador'; opcional = $true; d = @(
        'A &einterface de energia portátil&r passa energia entre uma construção que se move (trem, veículo) e a sua base.'
        ''
        'Veja no Ponder (&eW&r no item) como ligar.'
        ''
        'Objetivo: fazer a interface de energia portátil.'
    ); item = 'createaddition:portable_energy_interface' }
    @{ t = 'Conector grande'; depois = 'Electrum'; d = @(
        'O &econector grande&r é de alta corrente, levando mais energia e mais longe, e só liga com &ecarretel de ouro&r ou &ecarretel de electrum&r. Use nos fios principais da base.'
        ''
        'Objetivo: 2 conectores grandes.'
    ); item = 'createaddition:large_connector'; q = 2 }
    @{ t = 'Bobina de Tesla'; depois = 'Conector grande'; opcional = $true; d = @(
        'A &ebobina de Tesla&r carrega com energia os itens que passam embaixo dela e dá choque nos bichos.'
        ''
        'Objetivo: fazer a bobina de Tesla.'
    ); item = 'createaddition:tesla_coil' }
    @{ t = 'Combustível líquido'; depois = 'Ligar o fio'; marco = $true; mod = @('createaddition'); sub = 'Biocombustível'; d = @(
        'Compacte sementes na bacia com a prensa para fazer &bóleo de sementes&r, que já queima no queimador com canudo.'
        ''
        'Para fazer &bbioetanol&r (que &csuperaquece&r o queimador), misture o óleo aquecido com plantas para virar &ebiomassa&r e depois processe a biomassa no misturador. Aperte &eR&r no item para ver a receita.'
        ''
        'Líquidos andam por canos: veja o capítulo de fluidos.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'minecraft:wheat_seeds'; n = 16 }
    @{ t = '> Create 4'; link = 'Create 4: fluidos e vapor > Canos'; depois = 'Combustível líquido' }
    @{ t = 'Canudo'; depois = 'Combustível líquido'; opcional = $true; d = @(
        'O &ecanudo&r deixa o queimador de blaze usar combustível líquido em vez de itens.'
        ''
        'Objetivo: fazer um canudo.'
    ); item = 'createaddition:straw' }
) }
