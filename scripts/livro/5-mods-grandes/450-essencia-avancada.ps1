@{ t = 'Essência avançada'; g = 'Outros mods grandes'; era = 4; icone = 'mysticalagradditions:insanium_essence'; sub = 'Vasos, máquinas, cozinha e nível 6'; m = @(
    @{ t = 'Agricultura conectada'; id = 'Agricultura mística 2: addons > Agricultura conectada'; marco = $true; mod = @('mystical-agriculture'); depois = ''; sub = 'Comece por aqui'; d = @(
        'Complete antes o capítulo &aPlantar minérios&r até conseguir sua primeira semente.'
        ''
        'Aqui as sementes se conectam com outros mods: o &eVaso de Botânica&r, as máquinas do &eCreate&r e a cozinha do &eFarmer''s Delight&r. Você também encontra os cristais de cada nível e o nível 6.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'mysticalagriculture:inferium_farmland'; n = 2 }
    @{ t = 'Semente no vaso'; id = 'Agricultura mística 2: addons > Semente no vaso'; marco = $true; mod = @('botany-pots-mystical-agriculture-compat'); depois = 'Agricultura conectada'; sub = 'Botany Pots'; d = @(
        'As sementes do Mystical Agriculture podem crescer dentro de um &eVaso de Botânica&r.'
        ''
        'Use uma &eTerra Arada&r de essência como solo do vaso. A terra de um nível funciona para sementes desse mesmo nível e de níveis abaixo. Colha uma planta mística em um vaso.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'mysticalagriculture:inferium_essence'; n = 16 }
    @{ t = 'Triturar no Create'; id = 'Agricultura mística 2: addons > Triturar no Create'; mod = @('cf:1809837'); depois = 'Semente no vaso'; sub = 'Create'; d = @(
        'As &eRodas Moedoras&r do Create transformam Minério de Infério em 3 essências, com chance de vir mais uma, e Minério de Prosperita em 2 fragmentos, com chance de mais um.'
        ''
        'Se sobrar semente de recurso, coloque no &eMoedor&r para receber &e2 essências&r dela.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Pacachado de Infério'; id = 'Agricultura mística 2: addons > Paxel'; opcional = $true; item = 'mysticalagradditions:inferium_paxel'; depois = 'Agricultura conectada'; d = @(
        'O &ePacachado&r junta picareta, machado e pá em uma ferramenta só.'
        ''
        'O &ePacachado de Infério&r une as três ferramentas de Infério. Aperte &eR&r no item, dentro do JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Pacachado de Infério.'
    ) }
    @{ t = 'Faca de Inferium'; id = 'Agricultura mística 2: addons > Faca de essência'; item = 'mysticaldelight:inferium_knife'; depois = 'Agricultura conectada'; sub = 'Mystical Delight'; d = @(
        'A &eFaca de Inferium&r corta na tábua de corte do Farmer''s Delight, sendo a versão inicial de uma série que tem uma faca para cada nível de essência.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Faca de Inferium.'
    ); p = 'farmersdelight:pie_crust'; n = 1 }
    @{ t = 'Aglomerado do Fazendeiro'; id = 'Agricultura mística 2: addons > Ingredientes plantados'; opcional = $true; item = 'mysticaldelight:crop_agglomeratio'; depois = 'Faca de Inferium'; d = @(
        'O &eAglomerado do Fazendeiro&r junta quatro plantações do Farmer''s Delight: arroz, tomate, repolho e cebola.'
        ''
        'Ele serve como material para fazer uma semente que produz esses ingredientes. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Aglomerado do Fazendeiro.'
    ) }
    @{ t = 'Cristais de essência'; id = 'Agricultura mística 2: addons > Cristal de Prudentium'; marco = $true; item = 'matc:prudentium_crystal'; depois = 'Agricultura conectada'; sub = 'Tiered Crystals'; d = @(
        'Cada nível tem seu &ecristal&r, que pede o cristal anterior e gera a essência seguinte. Depois do de Infério, faça o &eCristal de Prudênio&r com Prudênio para gerar Tértio, depois o de Tértio para Imperita e o de Imperita para Suprêmio.'
        ''
        'Aperte &eR&r no JEI para ver a receita e &eU&r para ver usos.'
        ''
        'Objetivo: fazer 1 Cristal de Prudênio.'
    ) }
    @{ t = 'Cristal de Suprêmio'; id = 'Agricultura mística 2: addons > Cristal de Supremium'; item = 'matc:supremium_crystal'; depois = 'Cristais de essência'; d = @(
        'O &eCristal de Suprêmio&r é o último cristal da fila. Ele pede essências de Suprêmio junto com o Cristal de Imperita e libera a criação da Essência de Insânio.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Cristal de Suprêmio.'
    ) }
    @{ t = 'Essência de Insânio'; id = 'Agricultura mística 2: addons > Insanium'; marco = $true; item = 'mysticalagradditions:insanium_essence'; depois = 'Cristal de Suprêmio'; sub = 'Mystical Agradditions'; d = @(
        'A &eEssência de Insânio&r marca o nível 6, acima de Suprêmio, feita com essências de Suprêmio e o Cristal de Suprêmio.'
        ''
        'Plantas de nível 6 não soltam segunda semente e não crescem com Fertilizante Místico. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Essência de Insânio.'
    ); p = 'minecraft:diamond_block'; n = 1 }
    @{ t = 'Cristal mestre'; id = 'Agricultura mística 2: addons > Cristal mestre'; item = 'mysticalagriculture:master_infusion_crystal'; sacola = 'epica'; depois = 'Essência de Insânio'; d = @(
        'O &eCristal de Infusão Mestre&r tem durabilidade infinita e substitui o cristal de qualquer nível nas receitas.'
        ''
        'Neste pacote ele é feito com o Cristal de Suprêmio e essências de Insânio. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Cristal de Infusão Mestre.'
    ) }
    @{ t = 'Terra de Insânio'; id = 'Agricultura mística 2: addons > Terra de Insanium'; item = 'mysticalagradditions:insanium_farmland'; depois = 'Essência de Insânio'; d = @(
        'A &eTerra Arada de Insânio&r é o solo próprio para o nível 6.'
        ''
        'Para criá-la, clique com uma Essência de Insânio em uma terra arada no mundo ou monte direto na mesa de trabalho.'
        ''
        'Objetivo: ter 1 Terra Arada de Insânio.'
    ) }
    @{ t = 'Catalisador do Nether'; id = 'Agricultura mística 2: addons > Plantar Estrela do Nether'; opcional = $true; item = 'mysticalagradditions:nether_star_crux'; sacola = 'epica'; depois = 'Terra de Insânio'; d = @(
        'Sementes de nível 6 só crescem com um &eCatalisador&r embaixo da terra arada. O &eCatalisador de Estrela do Nether&r serve para a semente de Estrela do Nether.'
        ''
        'Ele pede Estrelas do Nether, Almas do &cWither&r (obtidas ao derrotar o &cWither&r) e um bloco de diamante. Aperte &eR&r no item, no JEI.'
        ''
        'Objetivo: fazer 1 Catalisador de Estrela do Nether.'
    ) }
    @{ t = 'Sementes de Ósmio'; marco = $true; item = 'mysticalagriculture:osmium_seeds'; depois = 'Cristais de essência'; sub = 'Sementes avançadas'; d = @(
        'No nível 4, você pode cultivar metais avançados, como as &eSementes de Ósmio&r para o &eMekanism&r, além de ouro e lápis-lazúli.'
        ''
        'A essência vira 4 lingotes de ósmio sem precisar minerar. Aperte &eR&r na semente para ver a receita no altar.'
        ''
        'Objetivo: fazer Sementes de Ósmio.'
    ); p = 'mysticalagriculture:supremium_essence'; n = 4 }
    @{ t = 'Sementes de Netherita'; item = 'mysticalagriculture:netherite_seeds'; sacola = 'epica'; depois = 'Sementes de Ósmio'; d = @(
        'No nível 5 ficam os recursos mais raros, como diamante, esmeralda e &eSementes de Netherita&r.'
        ''
        'Uma receita com essências de netherita vira 1 lingote. Aperte &eR&r na semente e &eU&r na essência, no JEI.'
        ''
        'Objetivo: fazer Sementes de Netherita.'
    ) }
    @{ t = 'Melhoria de Infério'; marco = $true; item = 'mysticalagriculture:inferium_upgrade'; depois = 'Semente no vaso'; sub = 'Melhorias de máquina'; d = @(
        'As melhorias servem na &eColheitadeira&r, no &eReprocessador de Semente&r, na &eFornalha&r, no &eExtrator de Almas&r e no &eGerador de Almalio&r. Cada nível deixa a máquina mais rápida e com mais espaço para combustível, mas ela gasta mais.'
        ''
        'Comece pela &eBase de Melhoria de Máquina&r e transforme na &eMelhoria de Máquina de Infério&r com essência e &eLingote de Infério&r. Aperte &eR&r no JEI.'
        ''
        'Objetivo: fazer 1 Melhoria de Máquina de Infério.'
    ); p = 'mysticalagriculture:prudentium_essence'; n = 4 }
    @{ t = 'Melhoria de Prudênio'; item = 'mysticalagriculture:prudentium_upgrade'; depois = 'Melhoria de Infério'; d = @(
        'A &eMelhoria de Máquina de Prudênio&r aumenta em 2 o alcance da &eColheitadeira&r. Nesse nível, a máquina trabalha mais rápido que com a de Infério.'
        ''
        'Ela pede a melhoria de Infério cercada por &eEssência de Prudênio&r e &eLingote de Prudênio&r. Aperte &eR&r no item para conferir.'
        ''
        'Objetivo: fazer 1 Melhoria de Máquina de Prudênio.'
    ) }
    @{ t = 'Melhoria de Tértio'; item = 'mysticalagriculture:tertium_upgrade'; depois = 'Melhoria de Prudênio'; d = @(
        'A &eMelhoria de Máquina de Tértio&r aumenta em 3 o alcance da &eColheitadeira&r. Nesse nível, o gasto de combustível sobe junto com a velocidade.'
        ''
        'Combine a melhoria de Prudênio com &eEssência de Tértio&r e &eLingote de Tértio&r na bancada. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: fazer 1 Melhoria de Máquina de Tértio.'
    ) }
    @{ t = 'Melhoria de Imperita'; item = 'mysticalagriculture:imperium_upgrade'; depois = 'Melhoria de Tértio'; d = @(
        'A &eMelhoria de Máquina de Imperita&r aumenta em 4 o alcance da &eColheitadeira&r. Nesse nível, deixe um baú de combustível ligado na máquina.'
        ''
        'Ela evolui a melhoria de Tértio usando &eEssência de Imperita&r e &eLingote de Imperita&r. Aperte &eR&r no JEI para conferir.'
        ''
        'Objetivo: fazer 1 Melhoria de Máquina de Imperita.'
    ) }
    @{ t = 'Melhoria de Suprêmio'; item = 'mysticalagriculture:supremium_upgrade'; depois = 'Melhoria de Imperita'; d = @(
        'A &eMelhoria de Máquina de Suprêmio&r aumenta em 5 o alcance da &eColheitadeira&r. Nesse nível, é o último nível feito na mesa de trabalho.'
        ''
        'Ela usa &eEssência de Suprêmio&r e &eLingote de Suprêmio&r, sendo o último nível antes do despertar. Aperte &eR&r no item.'
        ''
        'Objetivo: fazer 1 Melhoria de Máquina de Suprêmio.'
    ) }
    @{ t = 'Aprimoramentos úteis'; opcional = $true; item = 'mysticalagriculture:unattuned_augment'; depois = 'Pacachado de Infério'; d = @(
        'Use o &eAprimoramento Não Sintonizado&r no &eAltar de Infusão&r e equipe na &eMesa de Ajustes&r.'
        ''
        'Em ferramentas, destaque para mineração ou ataque em área, pressa, sorte e força. Em armaduras, busque voo, velocidade, visão noturna, vida extra e resistência a queda, fogo e Wither.'
        ''
        'Objetivo: fazer 1 Aprimoramento Não Sintonizado.'
    ) }
    @{ t = 'Farm automática'; depois = 'Triturar no Create'; d = @(
        'Monte sua farm em etapas. Primeiro, prepare &eTerra Arada&r de essência com &eAceleradores de Crescimento&r embaixo e posicione a &eColheitadeira&r.'
        ''
        'Depois, abasteça a &eColheitadeira&r com combustível sólido e ligue funis nela para puxar a colheita. As melhorias aumentam a velocidade e o alcance.'
        ''
        'Por fim, mande as sementes que sobrarem para o &eReprocessador de Semente&r. Elas viram mais essência.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Extrator de Almas'; marco = $true; item = 'mysticalagriculture:soul_extractor'; depois = 'Cristal de Suprêmio'; sub = 'Almas e geradores'; d = @(
        'O &eExtrator de Almas&r retira almas direto de itens de criaturas, sem precisar sair caçando.'
        ''
        'Ele aceita ossos, pólvora, pérola do end, vara de blaze e crânios para extrair almas. Pede &eEstrutura de Máquina&r, &eAdaga de Almalio&r e &eLingote de Almalio&r. Aperte &eR&r no item.'
        ''
        'Objetivo: fazer 1 Extrator de Almas.'
    ); p = 'mysticalagriculture:soulium_ingot'; n = 2 }
    @{ t = 'Gerador de Almalio'; opcional = $true; item = 'mysticalagriculture:soulium_spawner'; depois = 'Extrator de Almas'; d = @(
        'O &eGerador de Almalio&r cria criaturas usando essências de criaturas, como zumbi, esqueleto, creeper, blaze, enderman e esqueleto wither.'
        ''
        'Ele usa &eEstrutura de Máquina&r, &eLingote de Almalio&r, ferro e crânio de esqueleto wither. Aperte &eR&r para ver a receita e &eU&r para essências aceitas.'
        ''
        'Objetivo: fazer 1 Gerador de Almalio.'
    ) }
    @{ t = 'Altar de Despertar'; marco = $true; opcional = $true; item = 'mysticalagriculture:awakening_altar'; depois = 'Cristal de Suprêmio'; sub = 'Despertar'; d = @(
        'O &eAltar de Despertar&r transforma itens de Suprêmio na versão desperta com ajuda de &ePedestal de Despertar&r e &eRecipiente de Essência&r.'
        ''
        'Ele fabrica &eBloco de Suprêmio Desperto&r, a melhoria desperta e ferramentas e armaduras despertas. Aperte &eR&r no altar e &eU&r para ver as receitas.'
        ''
        'Objetivo: fazer 1 Altar de Despertar.'
    ); p = 'mysticalagriculture:essence_vessel'; n = 4 }
    @{ t = 'Melhoria Desperta'; opcional = $true; item = 'mysticalagriculture:awakened_supremium_upgrade'; sacola = 'epica'; depois = 'Altar de Despertar'; d = @(
        'A &eMelhoria de Máquina de Suprêmio Desperto&r é o último nível possível de upgrade.'
        ''
        'Diferente das anteriores, ela nasce no &eAltar de Despertar&r usando a melhoria de Suprêmio e &eLingote de Suprêmio Desperto&r. Aperte &eR&r no JEI.'
        ''
        'Objetivo: fazer 1 Melhoria de Máquina de Suprêmio Desperto.'
    ) }
) }
