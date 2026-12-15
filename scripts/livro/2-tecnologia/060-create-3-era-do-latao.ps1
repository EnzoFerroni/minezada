@{ t = 'Create 3: era do latão'; g = 'Tecnologia'; icone = 'create:brass_ingot'; sub = 'Misturar, aquecer e montar peças'; m = @(
    @{ t = 'Latão e precisão'; marco = $true; sub = 'Comece por aqui'; d = @(
        'Nesta era você mistura materiais em uma &ebacia&r, aquece com &equeimadores de blaze&r e faz o &elatão&r. Com ele vêm os &edeployers&r, o &ebraço mecânico&r e a automação de verdade.'
        ''
        'Precisa de zinco (capítulo &aCreate 1&r) e de uma viagem ao Nether por um blaze.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'create:andesite_alloy'; n = 4 }
    @{ t = 'Bacia'; depois = 'Latão e precisão'; d = @(
        'A &ebacia&r guarda ingredientes para o misturador e a prensa trabalharem. Ela recebe e solta itens pelos lados e por cima.'
        ''
        'Objetivo: fazer uma bacia.'
    ); item = 'create:basin' }
    @{ t = 'Misturador'; depois = 'Bacia'; d = @(
        'O &emisturador&r fica &edois blocos acima da bacia&r (um de espaço). Ele mistura o que está na bacia.'
        ''
        'Aperte &eW&r no item para ver o posicionamento no Ponder.'
        ''
        'Objetivo: fazer um misturador.'
    ); item = 'create:mechanical_mixer' }
    @{ t = 'Compactar'; depois = 'Bacia'; opcional = $true; d = @(
        'A &eprensa em cima da bacia&r compacta: 9 itens viram um bloco, e há receitas novas (veja no JEI).'
        ''
        'Objetivo: compactar algo e clicar em &aConcluir&r.'
    ) }
    @{ t = 'Queimador vazio'; depois = 'Misturador'; d = @(
        'O &equeimador vazio&r ainda não tem fogo. Ele precisa de um &eblaze&r preso, no Nether (fortaleza).'
        ''
        'Objetivo: fazer um queimador vazio.'
    ); item = 'create:empty_blaze_burner' }
    @{ t = 'Queimador de blaze'; depois = 'Queimador vazio'; marco = $true; sub = 'Calor para a bacia'; d = @(
        'Clique com o queimador vazio em um &eblaze&r para prendê-lo dentro. Debaixo da bacia, o queimador &aaquece&r as receitas. Alimente com carvão ou madeira.'
        ''
        'Objetivo: ter um queimador de blaze.'
    ); item = 'create:blaze_burner'; p = 'minecraft:coal'; n = 8 }
    @{ t = 'Superaquecido'; depois = 'Queimador de blaze'; opcional = $true; d = @(
        'Com &ebolo de blaze&r o queimador fica &csuperaquecido&r, para receitas difíceis. Ele não usa creme de magma: a base é compactada na bacia e enchida com lava no bico (&aCreate 4&r).'
        ''
        'Aperte &eR&r no item para ver a receita no JEI.'
        ''
        'Objetivo: ter um bolo de blaze.'
    ); item = 'create:blaze_cake' }
    @{ t = 'Latão'; depois = 'Queimador de blaze'; marco = $true; sub = 'O metal da automação'; d = @(
        'Ponha &ecobre&r e &ezinco&r na bacia aquecida e ligue o misturador: saem lingotes de &elatão&r. Receita no JEI com &eR&r.'
        ''
        'Objetivo: 16 lingotes de latão.'
    ); item = 'create:brass_ingot'; q = 16; p = 'create:brass_ingot'; n = 8 }
    @{ t = 'Revestimento de latão'; depois = 'Latão'; d = @(
        'O &erevestimento de latão&r é a carcaça das máquinas avançadas. Sai do mesmo jeito que o de andesito, mas com latão.'
        ''
        'Objetivo: 4 revestimentos de latão.'
    ); item = 'create:brass_casing'; q = 4 }
    @{ t = 'Quartzo rosa'; depois = 'Bacia'; d = @(
        'O &equartzo rosa&r precisa ser polido com uma &elixa&r (aperte &eR&r nos itens para ver as receitas).'
        ''
        'Segure o quartzo rosa na segunda mão (tecla &eF&r) ou jogue no chão, olhe para ele e segure o botão direito com a &elixa&r na mão principal.'
        ''
        'Objetivo: 4 quartzos rosa polidos.'
    ); item = 'create:polished_rose_quartz'; q = 4 }
    @{ t = 'Tubo de elétrons'; depois = 'Quartzo rosa'; d = @(
        'O &etubo de elétrons&r é a peça eletrônica do Create. Usa o quartzo rosa polido e a chapa de ferro.'
        ''
        'Objetivo: 4 tubos de elétrons.'
    ); item = 'create:electron_tube'; q = 4 }
    @{ t = 'Deployer'; depois = @('Tubo de elétrons', 'Latão'); marco = $true; sub = 'Uma mão de máquina'; d = @(
        'O &edeployer&r usa o item da mão dele no bloco da frente, como um jogador. Põe blocos, usa ferramentas, até ataca.'
        ''
        'Ele precisa de &elatão&r e é a base da montagem automática.'
        ''
        'Objetivo: fazer um deployer.'
    ); item = 'create:deployer'; p = 'create:golden_sheet'; n = 2 }
    @{ t = 'Mecanismo de precisão'; depois = 'Deployer'; marco = $true; sub = 'Montagem em sequência'; d = @(
        'Esta peça sai de uma &emontagem em sequência&r: a esteira passa a chapa de ouro por três deployers, repetindo 5 vezes, sem prensa. Aperte &eR&r no item para ver as etapas no JEI.'
        ''
        'Algumas peças saem quebradas: é normal, recicle.'
        ''
        'Objetivo: 2 mecanismos de precisão.'
    ); item = 'create:precision_mechanism'; q = 2; p = 'create:precision_mechanism'; n = 2 }
    @{ t = 'Funil de latão'; depois = 'Revestimento de latão'; d = @(
        'O &efunil de latão&r tem &efiltro&r: escolha qual item passa. Também tira a quantidade exata.'
        ''
        'Objetivo: 2 funis de latão.'
    ); item = 'create:brass_funnel'; q = 2 }
    @{ t = 'Túnel de latão'; depois = 'Funil de latão'; d = @(
        'O &etúnel de latão&r em cima da esteira divide os itens entre várias saídas, com filtro.'
        ''
        'Objetivo: 2 túneis de latão.'
    ); item = 'create:brass_tunnel'; q = 2 }
    @{ t = 'Braço mecânico'; sacola = 'epica'; depois = @('Mecanismo de precisão', 'Funil de latão'); marco = $true; sub = 'Pega de um lugar, põe em outro'; d = @(
        'O &ebraço mecânico&r move itens entre baús, bacias, esteiras e máquinas.'
        ''
        'Segure o braço e clique nos lugares de entrada (azul) e de saída (laranja) antes de colocar.'
        ''
        'Objetivo: fazer um braço mecânico.'
    ); item = 'create:mechanical_arm'; p = 'create:brass_ingot'; n = 4 }
    @{ t = 'Crafter mecânico'; depois = 'Latão'; d = @(
        'Vários &ecrafters&r juntos fazem receitas grandes sozinhos. Use a chave inglesa para virar as setas.'
        ''
        'Objetivo: 9 crafters mecânicos.'
    ); item = 'create:mechanical_crafter'; q = 9 }
    @{ t = 'Britadores'; depois = 'Crafter mecânico'; marco = $true; sub = 'Mais minério por minério'; d = @(
        'Junte 21 &ecrafters mecânicos&r em 5x5 para fazer duas &erodas trituradoras&r (aperte &eR&r no item). Coloque uma de frente para a outra girando para dentro e jogue minério por cima.'
        ''
        'Lave o minério moído com o ventilador e água para ganhar pepitas a mais.'
        ''
        'Objetivo: 2 rodas trituradoras.'
    ); item = 'create:crushing_wheel'; q = 2; p = 'minecraft:raw_iron'; n = 8 }
    @{ t = 'Cofre'; depois = 'Revestimento de latão'; d = @(
        'O &ecofre&r guarda muito item. Vários juntos viram um cofre grande, e funis e braços tiram e põem itens nele.'
        ''
        'Objetivo: 4 cofres.'
    ); item = 'create:item_vault'; q = 4 }
    @{ t = 'Calha inteligente'; depois = 'Funil de latão'; opcional = $true; d = @(
        'A &ecalha inteligente&r é uma calha com filtro, que também controla quantos itens descem por vez.'
        ''
        'Objetivo: fazer uma calha inteligente.'
    ); item = 'create:smart_chute' }
    @{ t = 'Lançador'; depois = 'Funil de latão'; opcional = $true; d = @(
        'O &elançador&r joga itens (ou você) até um alvo. Segure e clique no destino antes de colocar.'
        ''
        'Objetivo: fazer um lançador.'
    ); item = 'create:weighted_ejector' }
) }
