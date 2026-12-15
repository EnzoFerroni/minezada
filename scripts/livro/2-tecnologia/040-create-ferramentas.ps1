@{ t = 'Create: ferramentas'; g = 'Tecnologia'; icone = 'create:copper_backtank'; sub = 'Equipamentos e construções prontas'; m = @(
    @{ t = 'Ferramentas do Create'; marco = $true; sub = 'Comece por aqui'; d = @(
        'Além das máquinas, o Create tem &eequipamentos&r para você usar (ar comprimido, mergulho, alcance) e uma forma de &econstruir casas inteiras&r de arquivos prontos.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'create:andesite_alloy'; n = 8 }
    @{ t = 'Tanque de ar'; depois = 'Ferramentas do Create'; marco = $true; sub = 'Equipamento'; d = @(
        '{image:create:textures/block/copper_backtank.png width:32 height:32 align:center}'
        ''
        'O &etanque de ar&r vai equipado no lugar do peitoral e guarda ar comprimido para os equipamentos.'
        ''
        'Para encher, coloque ele no chão ligado a um giro.'
        ''
        'Objetivo: fazer um tanque de ar.'
    ); item = 'create:copper_backtank'; p = 'minecraft:copper_ingot'; n = 8 }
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
        'A receita pede peças dos capítulos &aCreate 3&r e &aCreate 4&r (crafters mecânicos, mecanismo de precisão e canos). Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer um canhão de batata.'
    ); item = 'create:potato_cannon' }
    @{ t = 'Braço extensor'; depois = 'Tanque de ar'; d = @(
        'Com o &ebraço extensor&r na segunda mão (tecla &eF&r), você alcança blocos e usa itens da mão principal bem mais longe.'
        ''
        'A receita pede peças da era do latão, ensinadas no capítulo &aCreate 3&r. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer um braço extensor.'
    ); item = 'create:extendo_grip' }
    @{ t = 'Caixa de ferramentas'; depois = 'Ferramentas do Create'; opcional = $true; d = @(
        'A &ecaixa de ferramentas&r guarda itens em 8 compartimentos. Coloque ela no chão e clique com o botão direito para abrir.'
        ''
        'Quando estiver perto da caixa colocada, segure o atalho dela para acessar os itens à distância.'
        ''
        'Objetivo: fazer uma caixa de ferramentas.'
    ); item = 'create:white_toolbox' }
    @{ t = 'Varinha de simetria'; depois = 'Ferramentas do Create'; opcional = $true; d = @(
        'Construa um lado e a &evarinha de simetria&r copia do outro lado, ótima para castelos. Ela funciona enquanto estiver na barra rápida e exige peças de &aCreate 3&r.'
        ''
        'Clique com o botão direito em um bloco para colocar ou mover o espelho, &eShift&r + botão direito para configurar e clique no ar para remover.'
        ''
        'Objetivo: fazer uma varinha de simetria.'
    ); item = 'create:wand_of_symmetry' }
    @{ t = 'Mesa de esquemas'; depois = 'Ferramentas do Create'; marco = $true; sub = 'Construções prontas'; d = @(
        '{image:create:textures/item/schematic.png width:32 height:32 align:center}'
        ''
        'A &emesa de esquemas&r grava construções prontas (arquivos .nbt da pasta &eschematics&r) em um &eesquema vazio&r. Há muitas no site createmod.com.'
        ''
        'Com o esquema gravado na mão, clique com o botão direito no chão para posicionar o holograma no mundo.'
        ''
        'Objetivo: fazer uma mesa de esquemas.'
    ); item = 'create:schematic_table'; p = 'minecraft:paper'; n = 4 }
    @{ t = 'Esquema e pena'; depois = 'Mesa de esquemas'; opcional = $true; d = @(
        'Com o &eesquema e pena&r você grava uma construção sua: marque dois cantos e salve. Depois dá para usar em outro mundo.'
        ''
        'Objetivo: fazer um esquema e pena.'
    ); item = 'create:schematic_and_quill' }
    @{ t = 'Canhão de esquemas'; depois = 'Mesa de esquemas'; marco = $true; sub = 'Construir sozinho'; d = @(
        'O &ecanhão de esquemas&r constrói o esquema inteiro sozinho, usando os blocos de um baú ao lado dele.'
        ''
        'Coloque o esquema já posicionado dentro do canhão, abasteça com &epólvora&r e inicie a construção.'
        ''
        'Objetivo: fazer um canhão de esquemas.'
    ); item = 'create:schematicannon'; p = 'minecraft:gunpowder'; n = 8 }
) }
