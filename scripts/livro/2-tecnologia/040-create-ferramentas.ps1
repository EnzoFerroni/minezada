@{ t = 'Create: ferramentas'; g = 'Tecnologia'; icone = 'create:copper_backtank'; sub = 'Equipamentos e construções prontas'; m = @(
    @{ t = 'Ferramentas do Create'; marco = $true; sub = 'Comece por aqui'; d = @(
        'Além das máquinas, o Create tem &eequipamentos&r para você usar (ar comprimido, mergulho, alcance) e uma forma de &econstruir casas inteiras&r de arquivos prontos.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Tanque de ar'; depois = 'Ferramentas do Create'; marco = $true; sub = 'Equipamento'; d = @(
        '{image:create:textures/block/copper_backtank.png width:32 height:32 align:center}'
        'O &etanque de ar&r nas costas guarda ar comprimido. Encha colocando ele no chão ligado a um giro.'
        ''
        'Objetivo: fazer um tanque de ar.'
    ); item = 'create:copper_backtank' }
    @{ t = 'Capacete de mergulho'; depois = 'Tanque de ar'; d = @(
        'Com o tanque nas costas, o &ecapacete de mergulho&r deixa respirar embaixo da água.'
        ''
        'Objetivo: fazer o capacete de mergulho.'
    ); item = 'create:copper_diving_helmet' }
    @{ t = 'Botas de mergulho'; depois = 'Capacete de mergulho'; d = @(
        'As &ebotas de mergulho&r deixam andar no fundo da água sem boiar e sem lentidão.'
        ''
        'Objetivo: fazer as botas de mergulho.'
    ); item = 'create:copper_diving_boots' }
    @{ t = 'Canhão de batata'; depois = 'Tanque de ar'; opcional = $true; d = @(
        'O &ecanhão de batata&r atira comida e outros itens usando o ar do tanque.'
        ''
        'Objetivo: fazer um canhão de batata.'
    ); item = 'create:potato_cannon' }
    @{ t = 'Braço extensor'; depois = 'Tanque de ar'; d = @(
        'Com o &ebraço extensor&r em uma mão, você alcança blocos bem mais longe.'
        ''
        'Objetivo: fazer um braço extensor.'
    ); item = 'create:extendo_grip' }
    @{ t = 'Caixa de ferramentas'; depois = 'Ferramentas do Create'; opcional = $true; d = @(
        'A &ecaixa de ferramentas&r guarda itens em 8 compartimentos. Clique com o botão direito para abrir e guarde ali o que você usa junto.'
        ''
        'Objetivo: fazer uma caixa de ferramentas.'
    ); item = 'create:white_toolbox' }
    @{ t = 'Varinha de simetria'; depois = 'Ferramentas do Create'; opcional = $true; d = @(
        'Construa um lado e a &evarinha de simetria&r copia do outro lado. Ótima para castelos.'
        ''
        'Objetivo: fazer uma varinha de simetria.'
    ); item = 'create:wand_of_symmetry' }
    @{ t = 'Mesa de esquemas'; depois = 'Ferramentas do Create'; marco = $true; sub = 'Construções prontas'; d = @(
        '{image:create:textures/item/schematic.png width:32 height:32 align:center}'
        'A &emesa de esquemas&r carrega construções prontas (arquivos .nbt). Ponha os arquivos na pasta &eschematics&r do jogo. Há muitas no site createmod.com.'
        ''
        'Objetivo: fazer uma mesa de esquemas.'
    ); item = 'create:schematic_table' }
    @{ t = 'Esquema e pena'; depois = 'Mesa de esquemas'; opcional = $true; d = @(
        'Com o &eesquema e pena&r você grava uma construção sua: marque dois cantos e salve. Depois dá para usar em outro mundo.'
        ''
        'Objetivo: fazer um esquema e pena.'
    ); item = 'create:schematic_and_quill' }
    @{ t = 'Canhão de esquemas'; depois = 'Mesa de esquemas'; marco = $true; sub = 'Construir sozinho'; d = @(
        'O &ecanhão de esquemas&r constrói o esquema inteiro sozinho, usando os blocos de um baú ao lado dele.'
        ''
        'Objetivo: fazer um canhão de esquemas.'
    ); item = 'create:schematicannon' }
) }
