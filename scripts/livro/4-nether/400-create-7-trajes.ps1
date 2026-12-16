@{ t = 'Create 7: trajes'; g = 'Era do Nether'; era = 4; icone = 'create:copper_backtank'; sub = 'Equipamentos, trajes e esquemas do Create'; m = @(
    @{ t = 'Trajes e ferramentas'; id = 'Create: ferramentas > Ferramentas do Create'; marco = $true; depois = ''; sub = 'Comece por aqui'; d = @(
        'Além das máquinas, o Create tem &eequipamentos&r de ar comprimido, mergulho e alcance, além de uma forma de construir casas inteiras com arquivos prontos.'
        ''
        'Os &eaddons&r do Create acrescentam itens como o &ejetpack&r e os &eóculos&r. Outros addons têm capítulo próprio.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'create:andesite_alloy'; n = 8 }
    @{ t = 'Caixa de ferramentas'; id = 'Create: ferramentas > Caixa de ferramentas'; opcional = $true; item = 'create:white_toolbox'; depois = 'Trajes e ferramentas'; d = @(
        'A &ecaixa de ferramentas&r guarda itens em 8 compartimentos. Coloque a caixa no chão e clique com o botão direito para abrir.'
        ''
        'Quando estiver perto da caixa colocada, segure o atalho dela para acessar seus itens à distância.'
        ''
        'Objetivo: fazer uma caixa de ferramentas.'
    ) }
    @{ t = 'Tanque de ar'; id = 'Create: ferramentas > Tanque de ar'; marco = $true; item = 'create:copper_backtank'; depois = 'Trajes e ferramentas'; sub = 'Ar comprimido'; d = @(
        '{image:create:textures/block/copper_backtank.png width:32 height:32 align:center}'
        ''
        'O &etanque de ar&r vai equipado no lugar do peitoral e guarda ar comprimido para alimentar os seus equipamentos.'
        ''
        'Para encher o tanque, coloque ele no chão ligado a um giro.'
        ''
        'Objetivo: fazer um tanque de ar.'
    ); p = 'minecraft:copper_ingot'; n = 8 }
    @{ t = 'Capacete de mergulho'; id = 'Create: ferramentas > Capacete de mergulho'; item = 'create:copper_diving_helmet'; depois = 'Tanque de ar'; d = @(
        'Com o &etanque de ar&r nas costas, o &ecapacete de mergulho&r deixa você respirar embaixo da água.'
        ''
        'Se quiser completar o conjunto, as &ebotas de mergulho&r deixam andar no fundo da água sem boiar e sem lentidão.'
        ''
        'Objetivo: fazer o capacete de mergulho.'
    ) }
    @{ t = 'Mesa de esquemas'; id = 'Create: ferramentas > Mesa de esquemas'; item = 'create:schematic_table'; depois = 'Trajes e ferramentas'; d = @(
        '{image:create:textures/item/schematic.png width:32 height:32 align:center}'
        ''
        'A &emesa de esquemas&r grava construções prontas (arquivos .nbt da pasta schematics) em um &eesquema vazio&r, com opções no site createmod.com. Clique no chão com o botão direito para posicionar o holograma.'
        ''
        'Para salvar uma construção sua e usar em outro mundo, use o &eesquema e pena&r marcando dois cantos.'
        ''
        'Objetivo: fazer uma mesa de esquemas.'
    ); p = 'minecraft:paper'; n = 4 }
    @{ t = 'Canhão de esquemas'; id = 'Create: ferramentas > Canhão de esquemas'; marco = $true; item = 'create:schematicannon'; depois = 'Mesa de esquemas'; sub = 'Construir sozinho'; d = @(
        'O &ecanhão de esquemas&r constrói o esquema inteiro sozinho, usando os blocos guardados em um baú colocado ao lado dele.'
        ''
        'Coloque o esquema já posicionado dentro do canhão, abasteça com &epólvora&r e inicie a construção.'
        ''
        'Objetivo: fazer um canhão de esquemas.'
    ); p = 'minecraft:gunpowder'; n = 8 }
    @{ t = 'Exoesqueleto de andesito'; id = 'Create: viagem e motores > Exoesqueleto'; marco = $true; item = 'create_sa:andesite_exoskeleton_chestplate'; depois = 'Trajes e ferramentas'; sub = 'Armadura com combustível'; d = @(
        'O &eexoesqueleto de andesito&r é um peitoral que acelera a mineração gastando combustível. Segure &eShift&r no item para ler o resumo e &eCtrl&r para ver os controles.'
        ''
        'Recarregue levando um tanque de combustível ou segurando o exoesqueleto na mão secundária ao dropar &ecarvão&r.'
        ''
        'Objetivo: fazer 1 exoesqueleto de andesito.'
    ); p = 'minecraft:copper_ingot'; n = 8 }
    @{ t = 'Gancho'; id = 'Create: viagem e motores > Gancho'; opcional = $true; item = 'create_sa:grapplin_whisk'; depois = 'Exoesqueleto de andesito'; d = @(
        'O &egancho&r é um equipamento que puxa você até um lugar.'
        ''
        'Segure a tecla &eCtrl&r sobre o item no inventário para ler como usar.'
        ''
        'Objetivo: fazer 1 gancho.'
    ) }
    @{ t = 'Tanque de combustível'; id = 'Create: viagem e motores > Tanque de combustível'; item = 'create_sa:small_fueling_tank'; depois = 'Exoesqueleto de andesito'; d = @(
        'O &etanque de combustível pequeno&r guarda combustível ao clicar com o botão direito na &clava&r e recarrega sozinho seus equipamentos no inventário.'
        ''
        'Equipamentos que usam água precisam de outro item, o &etanque de enchimento&r, preenchido clicando na &eágua&r.'
        ''
        'Objetivo: fazer 1 tanque de combustível pequeno.'
    ) }
    @{ t = 'Broca portátil'; id = 'Create: viagem e motores > Broca portátil'; item = 'create_sa:portable_drill'; depois = 'Tanque de combustível'; d = @(
        'A &ebroca portátil&r é uma ferramenta de mineração que funciona com &ecombustível&r e &eágua&r ao mesmo tempo. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Recarregue levando um &etanque de combustível&r e um &etanque de enchimento&r no inventário, ou segure a broca na mão secundária e drope carvão e água.'
        ''
        'Objetivo: fazer 1 broca portátil.'
    ) }
    @{ t = 'Furadeira de mão'; id = 'Create: Dreams and Desires > Furadeira de mão'; item = 'dndesires:handheld_drill'; depois = 'Broca portátil'; d = @(
        'A &efuradeira de mão&r é uma ferramenta que permite quebrar blocos rápido usando a força do Create.'
        ''
        'Objetivo: fazer a furadeira de mão.'
    ) }
    @{ t = 'Braço extensor'; id = 'Create: ferramentas > Braço extensor'; item = 'create:extendo_grip'; depois = 'Tanque de ar'; d = @(
        'Com o &ebraço extensor&r na segunda mão (tecla &eF&r), você alcança blocos e usa itens da mão principal bem mais longe.'
        ''
        'A receita pede peças da era do latão, ensinadas no capítulo Create 3. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer um braço extensor.'
    ) }
    @{ t = 'Varinha de simetria'; id = 'Create: ferramentas > Varinha de simetria'; opcional = $true; item = 'create:wand_of_symmetry'; depois = 'Trajes e ferramentas'; d = @(
        'Construa um lado e a &evarinha de simetria&r copia do outro enquanto estiver na barra rápida. Ela exige peças de Create 3.'
        ''
        'Clique com o botão direito em um bloco para posicionar o espelho, &eShift&r com botão direito para configurar e clique no ar para remover.'
        ''
        'Objetivo: fazer uma varinha de simetria.'
    ) }
    @{ t = 'Canhão de batata'; id = 'Create: ferramentas > Canhão de batata'; opcional = $true; item = 'create:potato_cannon'; depois = 'Tanque de ar'; d = @(
        'O &ecanhão de batata&r atira comida e outros itens usando o ar comprimido do &etanque de ar&r.'
        ''
        'A receita pede crafters mecânicos, mecanismo de precisão e canos dos capítulos Create 3 e Create 4. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer um canhão de batata.'
    ) }
    @{ t = 'Capacete com óculos'; id = 'Create: addons > Capacete com óculos'; item = 'creategoggles:goggle_iron_helmet'; depois = 'Tanque de ar'; d = @(
        'Os &eóculos de engenheiro&r mostram a velocidade e o esforço das máquinas, e aqui vêm embutidos em um capacete. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Também existe o &ecapacete de mergulho com óculos&r, que deixa respirar na água e mostra as máquinas.'
        ''
        'Objetivo: fazer o capacete de ferro com óculos.'
    ); p = 'minecraft:diamond'; n = 2 }
    @{ t = 'Tanque de diamante'; id = 'Create: addons > Tanque de diamante'; item = 'creategoggles:diamond_backtank'; depois = 'Capacete com óculos'; d = @(
        'Os tanques de ar de ferro, ouro e diamante protegem como peitoral enquanto guardam ar comprimido.'
        ''
        'Entre essas versões, o &etanque de ar de diamante&r é o mais forte.'
        ''
        'Objetivo: fazer o tanque de ar de diamante.'
    ) }
    @{ t = 'Jetpack'; id = 'Create: addons > Jetpack'; marco = $true; opcional = $true; item = 'create_jetpack:jetpack'; depois = 'Tanque de ar'; sub = 'Voo com ar'; d = @(
        '&cA receita pede um Elytra, do End.&r O &ejetpack&r é feito a partir do tanque de ar de cobre, usa ar comprimido para voar e enche como o tanque normal. Aperte &eR&r no JEI para ver a receita.'
        ''
        'Com o jetpack cheio no peito, segure &eEspaço&r no ar para subir e veja em &eControles&r a tecla do modo pairar.'
        ''
        'Objetivo: fazer o jetpack.'
    ); p = 'create:brass_ingot'; n = 4 }
    @{ t = 'Jetpack de netherita'; id = 'Create: addons > Jetpack de netherita'; opcional = $true; item = 'create_jetpack:netherite_jetpack'; depois = 'Jetpack'; d = @(
        'O &ejetpack de netherita&r é uma melhoria que aguenta mais ar comprimido e protege como o peitoral de netherita.'
        ''
        'Objetivo: fazer o jetpack de netherita.'
    ) }
) }
