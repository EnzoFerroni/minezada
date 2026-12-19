@{ t = 'Create 5: energia'; g = 'Create'; era = 4; icone = 'createaddition:electric_motor'; sub = 'Energia elétrica, motores a diesel e minério infinito'; m = @(
    @{ t = 'Giro vira energia'; id = 'Create: energia > Giro vira energia'; marco = $true; mod = @('createaddition'); depois = ''; sub = 'Comece por aqui'; d = @(
        'O &eCreate Crafts and Additions&r transforma a força de giro do Create em &eenergia elétrica&r, igual à usada por máquinas de outros mods.'
        ''
        'O giro vira energia no &ealternador&r, viaja por um &efio&r e volta a ser giro no &emotor elétrico&r, levando força para longe sem eixos.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'create:andesite_alloy'; n = 8 }
    @{ t = 'Laminador'; id = 'Create: energia > Laminador'; item = 'createaddition:rolling_mill'; depois = 'Giro vira energia'; d = @(
        'O &elaminador&r precisa de força de giro para funcionar e transforma lingotes em &ehastes&r e chapas em &efios&r.'
        ''
        'Veja no Ponder (&eW&r no item) como encaixar o laminador.'
        ''
        'Objetivo: fazer o laminador.'
    ) }
    @{ t = 'Fio e carretel'; id = 'Create: energia > Fio de cobre'; item = 'createaddition:copper_wire'; q = 8; depois = 'Laminador'; d = @(
        'Com o &elaminador&r girando, ponha uma &echapa de cobre&r nele para sair &efio de cobre&r e clique com o botão direito para pegar a saída.'
        ''
        'O &ecarretel&r guarda o fio, e sem ele você não consegue ligar conectores. Não sabe a receita? Aperte &eR&r no item, no JEI.'
        ''
        'Objetivo: 8 fios de cobre.'
    ) }
    @{ t = 'Alternador'; id = 'Create: energia > Alternador'; marco = $true; item = 'createaddition:alternator'; depois = 'Fio e carretel'; sub = 'Gerar energia'; d = @(
        'O &ealternador&r recebe força de giro e gera energia elétrica. Quanto mais forte for o giro recebido, mais energia ele produz.'
        ''
        'Ligue o alternador em uma roda d''água, em um moinho de vento ou em outra fonte de força do Create.'
        ''
        'Objetivo: fazer o alternador.'
    ); p = 'minecraft:copper_ingot'; n = 8 }
    @{ t = 'Conectores'; id = 'Create: energia > Conectores'; item = 'createaddition:connector'; q = 2; depois = 'Alternador'; d = @(
        'Cada máquina precisa de um &econector&r como tomada para a energia entrar e sair. Ponha um junto do alternador e outro na máquina, clicando nos dois com o &ecarretel&r para ligar o fio.'
        ''
        'Mais tarde, o &econector grande&r leva mais energia e mais longe nos fios principais, ligando apenas com &ecarretel de ouro&r ou &ecarretel de electrum&r.'
        ''
        'Objetivo: 2 conectores.'
    ) }
    @{ t = 'Motor elétrico'; id = 'Create: energia > Motor elétrico'; marco = $true; item = 'createaddition:electric_motor'; depois = 'Conectores'; sub = 'Energia vira giro'; d = @(
        'O &emotor elétrico&r faz o contrário do alternador: transforma energia elétrica de volta em força de giro, e permite escolher a velocidade.'
        ''
        'Com ele, você liga máquinas do Create longe da sua fonte principal usando apenas um fio conectado.'
        ''
        'Objetivo: fazer o motor elétrico.'
    ); p = 'minecraft:gold_ingot'; n = 4 }
    @{ t = 'Canudo e biocombustível'; id = 'Create: energia > Canudo'; opcional = $true; item = 'createaddition:straw'; depois = 'Conectores'; d = @(
        'O &ecanudo&r deixa o queimador de blaze usar combustível líquido em vez de itens. Compacte sementes na bacia com a prensa para fazer &eóleo de sementes&r.'
        ''
        'Para fazer &ebioetanol&r, que &csuperaquece&r o queimador, misture óleo aquecido com plantas para virar &ebiomassa&r e processe no misturador. Líquidos andam por canos.'
        ''
        'Objetivo: fazer um canudo.'
    ) }
    @{ t = 'Electrum'; id = 'Create: energia > Electrum'; item = 'createaddition:electrum_ingot'; q = 4; depois = 'Motor elétrico'; d = @(
        'O &eelectrum&r conduz energia melhor que o cobre. Como o modpack não tem prata, a mistura dele no misturador fica desativada.'
        ''
        'Triture &eocro&r ou &etufo&r nos britadores para conseguir pepitas de electrum. Aperte &eR&r no lingote para conferir a receita no JEI.'
        ''
        'Objetivo: 4 lingotes de electrum.'
    ); p = 'create:brass_ingot'; n = 4 }
    @{ t = 'Acumulador'; id = 'Create: energia > Acumulador'; item = 'createaddition:modular_accumulator'; depois = 'Electrum'; d = @(
        'O &eacumulador&r funciona como uma bateria grande e pode ser montado juntando vários blocos. Ele guarda energia para a noite ou para quando o giro parar.'
        ''
        'Use a chave inglesa nos conectores dele para configurar qual lado recebe energia e qual envia energia.'
        ''
        'Objetivo: fazer o acumulador.'
    ); p = 'create:brass_ingot'; n = 4 }
    @{ t = 'Bobina de Tesla'; id = 'Create: energia > Bobina de Tesla'; opcional = $true; item = 'createaddition:tesla_coil'; depois = 'Electrum'; d = @(
        'A &ebobina de Tesla&r usa sua rede elétrica para carregar os itens que passam embaixo dela.'
        ''
        'Além de carregar itens, ela também dá choque nas criaturas. Cada máquina precisa de um &econector&r para receber energia.'
        ''
        'Objetivo: fazer a bobina de Tesla.'
    ) }
    @{ t = 'Energia portátil'; id = 'Create: energia > Energia portátil'; opcional = $true; item = 'createaddition:portable_energy_interface'; depois = 'Acumulador'; d = @(
        'A &einterface de energia portátil&r transfere energia elétrica entre uma construção móvel, como um trem ou veículo, e a sua base fixa.'
        ''
        'Veja no Ponder (&eW&r no item) como ligar o bloco corretamente.'
        ''
        'Objetivo: fazer a interface de energia portátil.'
    ) }
    @{ t = 'Motor a diesel'; id = 'Create: viagem e motores > Motor a diesel'; marco = $true; item = 'createdieselgenerators:diesel_engine'; depois = ''; sub = 'Motores a diesel'; d = @(
        'O &emotor a diesel&r queima combustível líquido para gerar força de rotação contínua para as suas máquinas do Create.'
        ''
        'Aperte &eW&r no item para ver no Ponder como ligar o motor.'
        ''
        'Objetivo: fazer 1 motor a diesel.'
    ); p = 'create:andesite_alloy'; n = 4 }
    @{ t = 'Tampa de bacia'; id = 'Create: viagem e motores > Tampa de bacia'; item = 'createdieselgenerators:basin_lid'; depois = 'Motor a diesel'; d = @(
        'A &etampa de bacia&r fecha a bacia do Create para fermentar plantas com farinha de osso e produzir &eetanol&r.'
        ''
        'Misture o etanol com óleo vegetal prensado de sementes no misturador para criar &ebiodiesel&r. Aperte &eR&r nos combustíveis no JEI e &eW&r na tampa.'
        ''
        'Objetivo: fazer 1 tampa de bacia.'
    ) }
    @{ t = 'Motor grande'; id = 'Create: viagem e motores > Motor grande'; opcional = $true; item = 'createdieselgenerators:large_diesel_engine'; depois = 'Motor a diesel'; d = @(
        'O &emotor grande&r é uma versão modular que gera mais força que o motor a diesel comum.'
        ''
        'Você pode empilhar vários em sequência para somar o estresse gerado. Aperte &eW&r no item para ver no Ponder e &eR&r para a receita.'
        ''
        'Objetivo: fazer 1 motor a diesel grande.'
    ) }
    @{ t = 'Minério infinito'; id = 'Create: minério > Minério infinito'; item = 'createoreexcavation:vein_finder'; depois = ''; d = @(
        'Existem &eveios de minério&r escondidos embaixo dos chunks. O &elocalizador de veios&r mostra qual minério existe no chunk onde você está.'
        ''
        'Depois de encontrar um veio, uma máquina consegue extrair minério dele sem acabar.'
        ''
        'Objetivo: fazer o localizador de veios.'
    ); p = 'minecraft:diamond'; n = 1 }
    @{ t = 'Atlas de veios'; id = 'Create: minério > Atlas de veios'; opcional = $true; item = 'createoreexcavation:vein_atlas'; depois = 'Minério infinito'; d = @(
        'O &eatlas de veios&r guarda os veios que você já encontrou e ajuda a filtrar o &elocalizador de veios&r.'
        ''
        'Para registrar um veio, clique com o atlas em uma perfuratriz funcionando ou em uma broca de amostra após concluir um ciclo.'
        ''
        'Objetivo: fazer o atlas de veios.'
    ) }
    @{ t = 'Broca'; id = 'Create: minério > Broca'; item = 'createoreexcavation:drill'; depois = 'Minério infinito'; d = @(
        'A &ebroca&r vai dentro da perfuratriz para furar o veio de minério. Brocas específicas liberam veios mais raros, como netherita.'
        ''
        'Quem já tiver diamante de sobra pode fazer a &ebroca de diamante&r, que é uma opção melhor.'
        ''
        'Objetivo: fazer uma broca.'
    ) }
    @{ t = 'Perfuratriz'; id = 'Create: minério > Perfuratriz'; marco = $true; item = 'createoreexcavation:drilling_machine'; depois = 'Broca'; sub = 'Tirar minério'; d = @(
        'A &eperfuratriz&r fica em cima de um veio e exige crafters mecânicos e peças dos capítulos &aCreate 3: latão&r e &aCreate 4: vapor&r.'
        ''
        'Coloque uma broca nela, ligue o giro e extraia os minérios pela saída. Veja no Ponder (&eW&r no item) como montar.'
        ''
        'Objetivo: fazer a perfuratriz.'
    ); p = 'create:shaft'; n = 4 }
    @{ t = 'Montar o gerador'; depois = 'Acumulador'; item = 'createaddition:copper_spool'; q = 1; d = @(
        'Ligue um &eeixo&r (&eW&r no item) de sua fonte de giro até o &ealternador&r.'
        ''
        'Coloque um &econector&r no alternador e outro em uma &efornalha elétrica&r (&aMekanism 1: base&r) a até 16 blocos de distância, e faça 1 &ecarretel de cobre&r (aperte &eR&r no item).'
        ''
        'Objetivo: 1 carretel de cobre.'
    ) }
    @{ t = 'Ligar no Mekanism'; depois = 'Montar o gerador'; d = @(
        'Clique nos dois &econectores&r com o &ecarretel de cobre&r para ligar o fio, que leva até &e1.000 FE/t&r por até &e16 blocos&r.'
        ''
        'Ligue o giro no &ealternador&r (a 256 RPM gera &e360 FE/t&r) e veja a barra de &benergia&r subir na máquina do Mekanism.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Testar a energia'; depois = 'Ligar no Mekanism'; marco = $true; sub = 'Create no Mekanism'; item = 'minecraft:iron_ingot'; q = 8; d = @(
        'Coloque 8 &eferros brutos&r na &efornalha elétrica&r ligada ao &ealternador&r, sem carvão na máquina.'
        ''
        'Retire os lingotes assados apenas com a &benergia&r vinda do Create para confirmar a ponte funcionando.'
        ''
        'Objetivo: 8 lingotes de ferro.'
    ); p = 'createaddition:large_connector'; n = 2 }
) }
