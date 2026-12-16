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
) }
