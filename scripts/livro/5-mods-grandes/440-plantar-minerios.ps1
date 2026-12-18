@{ t = 'Plantar minérios'; g = 'Outros mods grandes'; era = 3; icone = 'mysticalagriculture:inferium_essence'; sub = 'Cultive minérios, recursos e criaturas'; m = @(
    @{ t = 'Minério que se planta'; id = 'Agricultura mística > Minério que se planta'; marco = $true; item = 'mysticalagriculture:inferium_essence'; q = 16; depois = ''; sub = 'Comece por aqui'; d = @(
        'O &eMystical Agriculture&r cria sementes de recursos e criaturas que crescem como trigo.'
        ''
        'Comece com &eEssência de Infério&r: ache o minério entre Y -32 e 64 ou mate criaturas. Aperte &eU&r nela no JEI.'
        ''
        'O &eguia do Mystical Agriculture&r vem de prêmio; clique com o botão direito para ver sementes, máquinas e níveis.'
        ''
        'Objetivo: 16 Essências de Infério.'
    ); p = 'mysticalagriculture:inferium_essence'; n = 16 }
    @{ t = 'Fragmentos de prosperita'; id = 'Agricultura mística > Prosperidade'; item = 'mysticalagriculture:prosperity_shard'; q = 8; depois = 'Minério que se planta'; d = @(
        'O &eMinério de Prosperita&r fica entre Y -60 e 24. Fundido na fornalha, ele vira &eFragmentos de Prosperita&r.'
        ''
        'Eles formam a &eSemente Base de Prosperita&r, base de toda semente, com 4 fragmentos em volta de uma semente de trigo.'
        ''
        'Objetivo: 8 Fragmentos de Prosperita.'
    ) }
    @{ t = 'Cristal de infusão'; id = 'Agricultura mística > Cristal de infusão'; item = 'matc:inferium_crystal'; depois = 'Fragmentos de prosperita'; sub = 'Subir de nível'; d = @(
        'Para subir o nível das essências, você precisa de um cristal por nível, começando pelo &eCristal de Infério&r.'
        ''
        'A receita usa uma Gema de Infério e uma de Prosperita com diamante. Aperte &eR&r no cristal, no JEI, para conferir.'
        ''
        'Os próximos cristais ficam em &aEssência avançada&r.'
        ''
        'Objetivo: fazer 1 Cristal de Infério.'
    ); p = 'minecraft:gold_ingot'; n = 2 }
    @{ t = 'Altar de infusão'; id = 'Agricultura mística > Altar de infusão'; marco = $true; item = 'mysticalagriculture:infusion_altar'; depois = 'Cristal de infusão'; sub = 'Onde as sementes nascem'; d = @(
        'O &eAltar de Infusão&r fabrica as sementes de recurso no centro de &e8 Pedestais de Infusão&r.'
        ''
        'Ao colocá-lo no chão, o jogo marca a posição dos pedestais, que vêm de prêmio aqui. Aperte &eR&r no altar para ver a receita.'
        ''
        'Objetivo: fazer 1 Altar de Infusão.'
    ); p = 'mysticalagriculture:infusion_pedestal'; n = 8 }
    @{ t = 'Varinha de ativação'; id = 'Agricultura mística > Varinha'; item = 'mysticalagriculture:wand'; depois = 'Altar de infusão'; d = @(
        'A &eVarinha&r ativa o altar: com a receita montada nos pedestais, clique com o botão direito no altar.'
        ''
        'Um sinal de redstone também ativa. Aperte &eR&r na varinha, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Varinha.'
    ) }
    @{ t = 'Primeira semente'; id = 'Agricultura mística > Primeira semente'; marco = $true; depois = 'Varinha de ativação'; sub = 'A primeira colheita'; d = @(
        'Comece plantando uma &eSemente de Infério&r em terra arada para gerar mais essência.'
        ''
        'Depois faça uma semente de recurso usando o material, a essência dele e uma Semente Base de Prosperita. Aperte &eR&r no JEI para ver a receita.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:iron_ingot'; n = 8 }
    @{ t = 'Terra mística'; id = 'Agricultura mística > Terra mística'; item = 'mysticalagriculture:inferium_farmland'; q = 4; depois = 'Primeira semente'; d = @(
        'A &eTerra Arada de Infério&r aumenta o rendimento: aplique uma Essência de Infério na terra arada ou crie na mesa de trabalho.'
        ''
        'Terras de essência dão 10% de chance de semente extra, ou mais 10% no mesmo nível.'
        ''
        'Objetivo: 4 Terras Aradas de Infério.'
    ) }
    @{ t = 'Fertilizante místico'; id = 'Agricultura mística > Fertilizante místico'; opcional = $true; item = 'mysticalagriculture:mystical_fertilizer'; q = 4; depois = 'Terra mística'; d = @(
        'O &eFertilizante Místico&r faz qualquer plantação ou muda crescer na hora, inclusive sementes de recurso.'
        ''
        'Basta usar o item direto na planta. Aperte &eR&r nele, no JEI, para ver a receita que rende 4.'
        ''
        'Objetivo: 4 Fertilizantes Místicos.'
    ) }
    @{ t = 'Acelerador de crescimento'; id = 'Agricultura mística > Acelerador'; item = 'mysticalagriculture:inferium_growth_accelerator'; depois = 'Terra mística'; d = @(
        'O &eAcelerador de Crescimento&r acelera a planta acima dele. Coloque-o &eembaixo da terra arada&r, dentro do alcance mostrado no item.'
        ''
        'Você pode empilhar vários aceleradores embaixo da mesma planta. Aperte &eR&r no JEI para ver a receita.'
        ''
        'Objetivo: fazer 1 Acelerador de Crescimento de Infério.'
    ) }
    @{ t = 'Essências superiores'; id = 'Agricultura mística > Prudentium'; item = 'mysticalagriculture:prudentium_essence'; q = 8; depois = 'Cristal de infusão'; sub = 'De Prudênio a Imperita'; d = @(
        '&ePrudênio&r é o segundo nível de essência, feito com o &eCristal de Infério&r. Sementes melhores pedem essências mais altas.'
        ''
        'Depois vêm &eTértio&r (com Cristal de Prudênio) e &eImperita&r (com Cristal de Tértio), cujos cristais ficam em &aEssência avançada&r. Aperte &eR&r e &eU&r no JEI.'
        ''
        'Objetivo: 8 Essências de Prudênio.'
    ) }
    @{ t = 'Foice de essência'; id = 'Agricultura mística > Ferramentas de essência'; item = 'mysticalagriculture:inferium_sickle'; depois = 'Essências superiores'; d = @(
        'A &eFoice&r colhe ou destrói várias plantas em área de uma vez, e níveis maiores aumentam o alcance.'
        ''
        'A &eFoice de Infério&r parte de uma &eFoice de Diamante&r com gemas e lingotes de Infério. Aperte &eR&r no JEI.'
        ''
        'Objetivo: fazer 1 Foice de Infério.'
    ) }
    @{ t = 'Mesa de melhorias'; id = 'Agricultura mística > Mesa de melhorias'; opcional = $true; item = 'mysticalagriculture:tinkering_table'; depois = 'Foice de essência'; d = @(
        'A &eMesa de Ajustes&r aplica &eaprimoramentos&r nas suas ferramentas e armaduras de essência.'
        ''
        'Ela usa &ePó de Almalio&r, obtido ao fundir Minério de Almalio. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Mesa de Ajustes.'
    ) }
    @{ t = 'Sementes de criaturas'; id = 'Agricultura mística > Sementes de bichos'; item = 'mysticalagriculture:soul_jar'; depois = 'Primeira semente'; sub = 'Almas'; d = @(
        'Sementes de criaturas pedem almas: mate criaturas com a &eAdaga de Almalio&r para encher o &eJarro de Almas&r e criar a semente.'
        ''
        'O &eMinério de Almalio&r nasce em Pedra das Almas no Nether e funde em Pó de Almalio. Aperte &eR&r no JEI.'
        ''
        'Objetivo: fazer 1 Jarro de Almas.'
    ); p = 'mysticalagriculture:soulium_dagger' }
    @{ t = 'Colheitadeira automática'; id = 'Agricultura mística > Fábrica de essência'; opcional = $true; item = 'mysticalagriculture:harvester'; depois = 'Primeira semente'; d = @(
        'A &eColheitadeira&r colhe plantas prontas e replanta sozinha, usando &ecombustível sólido&r e guardando tudo no próprio inventário.'
        ''
        'A receita pede uma &eEstrutura de Máquina&r e duas Gadanhas de Diamante. Aperte &eR&r no item, no JEI.'
        ''
        'Objetivo: fazer 1 Colheitadeira.'
    ) }
    @{ t = 'Reprocessador de sementes'; id = 'Agricultura mística > Reprocessador de sementes'; opcional = $true; item = 'mysticalagriculture:seed_reprocessor'; depois = 'Colheitadeira automática'; d = @(
        'O &eReprocessador de Semente&r transforma sementes sobrando de volta em essência, funcionando também com combustível sólido.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 Reprocessador de Semente.'
    ) }
    @{ t = 'Essência de Suprêmio'; id = 'Agricultura mística > Supremium'; marco = $true; item = 'mysticalagriculture:supremium_essence'; q = 8; sacola = 'epica'; depois = 'Essências superiores'; d = @(
        '&eSuprêmio&r é o nível comum mais alto e pede o &eCristal de Imperita&r, de &aEssência avançada&r.'
        ''
        'Ele libera o bloco para o Suprêmio Desperto. O Cristal de Infusão Mestre, que nunca gasta, também vem dos addons.'
        ''
        'Objetivo: 8 Essências de Suprêmio.'
    ); p = 'mysticalagriculture:supremium_essence'; n = 4 }
    @{ t = 'Suprêmio desperto'; id = 'Agricultura mística > Supremium desperto'; marco = $true; opcional = $true; item = 'mysticalagriculture:awakened_supremium_essence'; sacola = 'epica'; depois = 'Essência de Suprêmio'; sub = 'O fim do mod'; d = @(
        'O &eSuprêmio Desperto&r sai do &eAltar de Despertar&r com 4 Pedestais de Despertar e 4 Recipientes de Essência.'
        ''
        'Infunde um &eBloco de Suprêmio&r com 4 &ePó Cognitivo&r (do Wither e Dragão do Ender com arma de essência e Iluminação Mística) e 10 essências de cada elemento.'
        ''
        'Desfazer o bloco dá 9 essências; aperte &eR&r no JEI.'
        ''
        'Objetivo: fazer 1 Essência de Suprêmio Desperto.'
    ) }
    @{ t = 'Sementes de Madeira'; marco = $true; item = 'mysticalagriculture:wood_seeds'; depois = 'Primeira semente'; sub = 'Sementes úteis'; d = @(
        'No nível 1, plante &eSementes de Madeira&r logo após a semente de Infério, usando troncos no &eAltar de Infusão&r.'
        ''
        'A essência vira 16 troncos de vários tipos. Junto com &eEssência da Natureza&r vira 8 mudas. Aperte &eU&r na essência, no JEI, para ver os desenhos.'
        ''
        'Objetivo: fazer Sementes de Madeira.'
    ); p = 'mysticalagriculture:prudentium_essence'; n = 4 }
    @{ t = 'Sementes de Carvão'; item = 'mysticalagriculture:coal_seeds'; depois = 'Sementes de Madeira'; d = @(
        'As &eSementes de Carvão&r são de nível 2 e usam carvão como material no &eAltar de Infusão&r.'
        ''
        'A essência vira 12 carvões. Misturada com essência de madeira vira 12 carvões vegetais, e com essência de pedra vira 20 pedras. Aperte &eU&r na essência para conferir.'
        ''
        'Objetivo: fazer Sementes de Carvão.'
    ) }
    @{ t = 'Sementes de Ferro'; item = 'mysticalagriculture:iron_seeds'; depois = 'Sementes de Carvão'; d = @(
        'No nível 3, &eSementes de Ferro&r garantem metal constante sem depender de mineração.'
        ''
        'A essência vira 6 lingotes de ferro ou 16 crimsitas do &eCreate&r quando combinada com essência de pedra. Aperte &eR&r e &eU&r no JEI.'
        ''
        'Objetivo: fazer Sementes de Ferro.'
    ) }
    @{ t = 'Essência de Tértio'; item = 'mysticalagriculture:tertium_essence'; q = 8; depois = 'Essências superiores'; d = @(
        'A &eEssência de Tértio&r é o terceiro nível e libera sementes de nível 3, como ferro, cobre e redstone.'
        ''
        'Combine &eEssência de Prudênio&r com o &eCristal de Prudênio&r, que fica em &aEssência avançada&r. Aperte &eR&r no item para ver.'
        ''
        'Objetivo: 8 Essências de Tértio.'
    ) }
    @{ t = 'Essência de Imperita'; item = 'mysticalagriculture:imperium_essence'; q = 8; depois = 'Essência de Tértio'; d = @(
        'A &eEssência de Imperita&r é o quarto nível e abre caminho para sementes de nível 4 e para a &eEssência de Suprêmio&r.'
        ''
        'Ela usa &eEssência de Tértio&r e o &eCristal de Tértio&r, também de &aEssência avançada&r. Aperte &eR&r no JEI.'
        ''
        'Objetivo: 8 Essências de Imperita.'
    ) }
    @{ t = 'Terra Arada de Tértio'; item = 'mysticalagriculture:tertium_farmland'; depois = 'Terra mística'; d = @(
        'Cada nível de essência tem sua terra arada: Prudênio, Tértio, Imperita e Suprêmio.'
        ''
        'Faça a &eTerra Arada de Tértio&r usando &eEssência de Tértio&r em uma terra arada ou na mesa de trabalho. Aperte &eR&r no item.'
        ''
        'Objetivo: fazer 1 Terra Arada de Tértio.'
    ) }
    @{ t = 'Terra Arada de Suprêmio'; opcional = $true; item = 'mysticalagriculture:supremium_farmland'; depois = 'Terra Arada de Tértio'; d = @(
        'A &eTerra Arada de Suprêmio&r é o maior solo deste capítulo, acima dela só a &eTerra Arada de Insânio&r em &aEssência avançada&r.'
        ''
        'Clique com &eEssência de Suprêmio&r na terra arada ou crie direto na mesa de trabalho.'
        ''
        'Objetivo: fazer 1 Terra Arada de Suprêmio.'
    ) }
    @{ t = 'Acelerador de Suprêmio'; opcional = $true; item = 'mysticalagriculture:supremium_growth_accelerator'; depois = 'Acelerador de crescimento'; d = @(
        'Os aceleradores sobem por Prudênio, Tértio, Imperita e Suprêmio, chegando até o de Suprêmio Desperto.'
        ''
        'O &eAcelerador de Crescimento de Suprêmio&r usa &eEssência de Suprêmio&r, &eGema de Suprêmio&r e pedra, rendendo 3 por receita. Aperte &eR&r no item.'
        ''
        'Objetivo: fazer 1 Acelerador de Crescimento de Suprêmio.'
    ) }
) }
