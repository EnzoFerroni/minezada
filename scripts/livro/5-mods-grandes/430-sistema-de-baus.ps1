@{ t = 'Sistema de baús'; g = 'Outros mods grandes'; era = 3; icone = 'sophisticatedstorage:diamond_chest'; sub = 'Separar, guardar e pedir itens em um armazém só'; m = @(
    @{ t = 'O projeto'; marco = $true; sub = 'Leia antes'; mod = @('sophisticated-storage', 'toms-storage', 'create'); d = @(
        'Aqui você monta &eum armazém completo&r: os itens entram por uma esteira, se separam sozinhos em gavetas e baús grandes e ficam prontos para pedir em uma tela só.'
        ''
        'Separe uma parede de 7 por 4 blocos. Material: madeira, ferro, ouro, diamante, redstone, lã, algas secas e pérolas do Ender.'
        ''
        'As peças básicas estão em &aMochila e baús&r, &aCreate 2: fábrica&r e &aCreate 3: latão&r. Clique em &aConcluir&r.'
    ); p = 'minecraft:iron_ingot'; n = 8 }
    @{ t = 'Parede de gavetas'; depois = 'O projeto'; d = @(
        'Comece pela parede de itens em volume: pedregulho, terra, carvão e tábuas. O &eBarril de Ferro Limitado IV&r tem 4 casas, multiplicador base de &e16x&r e 2 espaços de módulo.'
        ''
        'Monte 4 deles em fila na parede. O barril limitado básico está em &aMochila e baús&r; aperte &eR&r para ver a versão de ferro.'
        ''
        'Objetivo: 4 barris de ferro limitados IV.'
    ); item = 'sophisticatedstorage:limited_iron_barrel_4'; q = 4 }
    @{ t = 'Travar cada gaveta'; depois = 'Parede de gavetas'; d = @(
        'Com a &eFerramenta de Armazenamento&r na mão, use &eShift + roda do mouse&r até o modo de travar. Ponha 1 item em cada casa do barril e clique nele.'
        ''
        'Travada, a gaveta só aceita aquele item mesmo quando esvazia. Ela também liga grupos separados ao &eControlador&r.'
        ''
        'Objetivo: fazer a ferramenta de armazenamento.'
    ); item = 'sophisticatedstorage:storage_tool' }
    @{ t = 'Baús de sobra'; depois = 'Travar cada gaveta'; marco = $true; sub = 'Espaço para itens variados'; d = @(
        'Nem todo item precisa de gaveta própria. Cada &eBaú de Diamante&r oferece &e108 espaços&r e &e4 casas de módulo&r em um bloco só.'
        ''
        'Coloque 2 no fim da parede para ferramentas, livros e sobras. Como evoluir o baú sem esvaziar está em &aMochila e baús&r.'
        ''
        'Objetivo: 2 baús de diamante.'
    ); item = 'sophisticatedstorage:diamond_chest'; q = 2; p = 'sophisticatedstorage:upgrade_base'; n = 4 }
    @{ t = 'Multiplicar pilhas'; depois = 'Baús de sobra'; d = @(
        'As gavetas de pedra e minério lotam rápido. O &eMódulo de Empilhamento - Intermediário&r multiplica cada pilha por &e4x&r (o Básico faz 2x e os níveis seguintes vão a 8x, 16x e 32x).'
        ''
        'Encaixe nos barris mais cheios. Dois módulos no mesmo barril multiplicam um pelo outro. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 2 módulos de empilhamento intermediários.'
    ); item = 'sophisticatedstorage:stack_upgrade_tier_2'; q = 2 }
    @{ t = 'Filtrar cada baú'; depois = 'Multiplicar pilhas'; d = @(
        'Para os baús grandes não virarem bagunça, o &eMódulo de Filtro&r tem &e9 casas&r (o avançado tem 16) e escolhe o que entra ou sai por esteiras e funis.'
        ''
        'Coloque filtros nos baús de categoria e deixe o último baú livre para sobras. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 2 módulos de filtro.'
    ); item = 'sophisticatedstorage:filter_upgrade'; q = 2 }
    @{ t = 'Triagem com Create'; depois = 'Filtrar cada baú'; marco = $true; sub = 'Separar o que entra'; d = @(
        'Passe uma &eesteira&r com &efunis de andesito&r (&aCreate 2: fábrica&r) saindo de um baú de despejo pela frente da parede. Só o item certo entra em cada gaveta travada ou baú filtrado. Funil tirando em vez de pôr? Inverta com a &echave inglesa&r.'
        ''
        'Depois do Nether, o &eFiltro de Lista&r (até &e18 itens&r) faz o mesmo em &efunis&r e &etúneis de latão&r (&aCreate 3: latão&r).'
        ''
        'Objetivo: 4 funis de andesito.'
    ); item = 'create:andesite_funnel'; q = 4; p = 'create:belt_connector'; n = 4 }
    @{ t = 'Teste da triagem'; depois = 'Triagem com Create'; mod = @('create', 'sophisticated-storage'); d = @(
        'Hora de medir a triagem. Jogue no baú de despejo &e16 pedregulhos&r, &e16 tábuas&r e &e1 espada&r e não toque em mais nada.'
        ''
        'Pedregulho e tábuas devem entrar nas gavetas travadas, e a espada deve parar sozinha no baú de sobra. Algum item passou direto? Confira a trava ou a direção do funil.'
        ''
        'Confira os baús e clique em &aConcluir&r.'
    ) }
    @{ t = 'Unir a parede'; depois = 'Teste da triagem'; marco = $true; sub = 'Rede Tom''s Simple Storage'; d = @(
        'Para pedir tudo em uma tela só, o &eConector de Inventário&r junta os baús encostados em um raio de até &e16 blocos&r.'
        ''
        'Use o &eEncaixe de Inventário&r para fechar cantos e lacunas entre as fileiras, deixando a parede inteira ligada sem quebrar o visual.'
        ''
        'Objetivo: 4 encaixes de inventário.'
    ); item = 'toms_storage:trim'; q = 4; p = 'toms_storage:inventory_cable'; n = 6 }
    @{ t = 'Ordem de entrada'; depois = 'Unir a parede'; d = @(
        'O &eConfigurador de Inventário&r ajusta a &eprioridade&r de cada baú ligado ao conector, de muito baixa a muito alta, e também aceita filtros.'
        ''
        'Deixe as gavetas em prioridade &ealta&r e o baú de sobra em &ebaixa&r: o que você despejar pelo terminal preenche primeiro as gavetas.'
        ''
        'Objetivo: fazer o configurador de inventário.'
    ); item = 'toms_storage:inventory_configurator' }
    @{ t = 'Armazém pronto'; depois = 'Ordem de entrada'; marco = $true; sacola = 'epica'; sub = 'O fim do projeto'; d = @(
        'Encoste a &eInterface de Inventário&r no conector para ligar esteiras ou a saída de &aFarm de minério&r direto na rede inteira em um bloco só.'
        ''
        'Teste final: mande &e16 pedregulhos&r por um funil até a interface. Eles devem parar na gaveta certa. Após o Nether, peça de volta pelo &eTerminal de Armazenamento&r.'
        ''
        'Objetivo: fazer a interface de inventário.'
    ); item = 'toms_storage:inventory_interface'; p = 'toms_storage:item_filter'; n = 2 }
    @{ t = 'Compactar em blocos'; depois = 'Multiplicar pilhas'; opcional = $true; d = @(
        'O &eMódulo de Compactação&r comprime sozinho receitas 2x2 dentro do baú ou barril, economizando espaço sem precisar ir à bancada.'
        ''
        'A versão avançada compacta também receitas 3x3, como lingotes em blocos. Aperte &eR&r no item para ver as receitas.'
        ''
        'Objetivo: fazer um módulo de compactação.'
    ); item = 'sophisticatedstorage:compacting_upgrade' }
    @{ t = 'Descartar excesso'; depois = 'Multiplicar pilhas'; opcional = $true; d = @(
        'Em farms de pedra ou terra, um barril lotado pode travar a esteira. O &eMódulo de Descarte&r tem &e9 casas&r de filtro e apaga o excesso quando o barril enche.'
        ''
        '&cCuidado:&r tudo o que o módulo apaga some para sempre.'
        ''
        'Objetivo: fazer um módulo de descarte.'
    ); item = 'sophisticatedstorage:void_upgrade' }
    @{ t = 'Filtro de atributo'; depois = 'Triagem com Create'; opcional = $true; d = @(
        'Em vez de listar item por item, o &eFiltro de Atributo&r filtra por categoria inteira, como todos os minérios ou todas as comidas.'
        ''
        'Ele pede pepitas de latão, do Nether (&aCreate 3: latão&r). Volte aqui quando abrir a forja de latão.'
        ''
        'Objetivo: fazer um filtro de atributo.'
    ); item = 'create:attribute_filter' }
    @{ t = 'Terminal longe'; depois = 'Unir a parede'; opcional = $true; d = @(
        'Quer abrir o armazém na oficina ou na cozinha? Estique &eCabos de Inventário&r (até &e2048&r por rede) e coloque um &eConector de Cabo de Inventário&r na ponta para ligar um terminal.'
        ''
        'Ele pede quartzo, do Nether. Sem ele, termine a parede primeiro e volte depois.'
        ''
        'Objetivo: fazer um conector de cabo de inventário.'
    ); item = 'toms_storage:inventory_cable_connector' }
    @{ t = '> Estoque por pacotes'; link = 'Create 8: estoque > Painel de estoque'; depois = 'Triagem com Create' }
    @{ t = 'Controlador'; id = 'Mochila e baús > Controlador'; item = 'sophisticatedstorage:controller'; depois = 'O projeto'; sub = 'Organiza tudo sozinho'; d = @(
        'O &eControlador de Armazenamento&r gerencia baús e barris conectados em sequência, encostados ou ligados com &eStorage Connector&r.'
        'Coloque itens nele para guardá-los automaticamente onde houver espaço. Aperte &eR&r no item para ver a receita.'
        ''
        'Objetivo: 1 controlador.'
    ); p = 'minecraft:redstone'; n = 8 }
    @{ t = 'Terminal de itens'; id = 'Mochila e baús > Terminal de itens'; marco = $true; opcional = $true; item = 'toms_storage:storage_terminal'; depois = 'O projeto'; sub = 'Tom''s Simple Storage'; d = @(
        'O &eTerminal de Armazenamento&r mostra todos os itens dos baús ligados em uma tela só, com busca para retirar sem abrir um por um.'
        'Encoste um &eConector de Inventário&r nos baús e ligue por &eCabos de Inventário&r ao terminal. Aperte &eR&r para receitas.'
        ''
        '&7Pede materiais do Nether: volte aqui depois dele.&r'
        ''
        'Objetivo: 1 terminal de itens.'
    ); p = 'toms_storage:inventory_cable'; n = 16 }
    @{ t = 'Conector de inventário'; id = 'Mochila e baús > Conector de inventário'; opcional = $true; item = 'toms_storage:inventory_connector'; depois = 'Terminal de itens'; d = @(
        'O &eConector de Inventário&r é o coração da rede: os baús ligados a ele ou aos cabos dele aparecem no terminal.'
        'Receita: 4 tábuas, 2 baús, 1 comparador, 1 diamante e 1 pérola do Ender (aperte &eR&r).'
        ''
        'Objetivo: 1 conector de inventário.'
    ) }
    @{ t = 'Terminal com mesa'; id = 'Mochila e baús > Terminal com mesa'; opcional = $true; item = 'toms_storage:crafting_terminal'; depois = 'Terminal de itens'; d = @(
        'O &eTerminal de Criação&r junta o terminal de armazenamento com uma mesa de trabalho.'
        'Receita: terminal de armazenamento, 4 diamantes e 4 mesas de trabalho (aperte &eR&r no item para ver a receita).'
        ''
        'Objetivo: 1 terminal de criação.'
    ) }
    @{ t = 'Terminal sem fio'; id = 'Mochila e baús > Terminal sem fio'; opcional = $true; item = 'toms_storage:wireless_terminal'; depois = 'Terminal de itens'; d = @(
        'O &eTerminal Sem Fio&r aumenta a distância para abrir o terminal da rede (passe o mouse para ver o alcance).'
        'O &eAdvanced Wireless Terminal&r se liga a um terminal com &eShift + botão direito&r e abre por uma tecla em &eControles&r. Aperte &eR&r para receita.'
        ''
        'Objetivo: 1 terminal sem fio.'
    ) }
) }
