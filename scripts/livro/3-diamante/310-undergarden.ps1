@{ t = 'Undergarden'; g = 'Era do Diamante'; era = 3; icone = 'undergarden:catalyst'; sub = 'Uma dimensão escura embaixo de tudo'; m = @(
    @{ t = 'O Undergarden'; marco = $true; depois = ''; sub = 'Uma dimensão nova'; d = @(
        'O &eUndergarden&r é uma dimensão &eescura&r, embaixo de tudo, com cavernas, florestas de cogumelos e monstros chamados &eApodrecidos&r.'
        ''
        'Lá existem metais próprios, armas novas e chefes. Leve armadura de ferro ou melhor, comida e muitas tochas.'
        ''
        'Clique em &aConcluir&r.'
    ) }
    @{ t = 'Catalisador'; item = 'undergarden:catalyst'; depois = 'O Undergarden'; d = @(
        '{image:undergarden:textures/item/catalyst.png width:32 height:32 align:center}'
        ''
        'O &eCatalisador&r é a chave do portal para o Undergarden. A receita pede &e4 lingotes de cobre&r, &e4 pedras&r e &e1 pérola do Fim&r.'
        ''
        'Aperte &eR&r no item no JEI para ver o desenho na bancada.'
        ''
        'Objetivo: fazer o Catalisador.'
    ) }
    @{ t = 'Entrar no Undergarden'; dim = 'undergarden:undergarden'; depois = 'Catalisador'; d = @(
        'Monte uma moldura como a do portal do Nether usando &etijolos de pedra&r ou de ardósia. Segure o &eCatalisador&r e clique com o &ebotão direito&r na moldura.'
        ''
        'Se não acender, confira os blocos. Como lá é sempre escuro, deixe &etochas&r pelo caminho para achar a volta.'
        ''
        'Objetivo: entrar no Undergarden.'
    ); p = 'minecraft:torch'; n = 16 }
    @{ t = 'Troca com Pedrudos'; id = 'Undergarden > Negociar com Stoneborn'; opcional = $true; conquista = 'undergarden:undergarden/stoneborn_trade'; depois = 'Entrar no Undergarden'; d = @(
        'Os &ePedrudos&r (Stoneborn) fazem trocas no Undergarden. Clique com o &ebotão direito&r em um deles para ver o que ele quer e fazer uma troca.'
        ''
        'Objetivo: fazer uma troca com um Pedrudo.'
    ) }
    @{ t = 'O Estilingue'; id = 'Undergarden > Estilingue'; opcional = $true; item = 'undergarden:slingshot'; depois = 'Entrar no Undergarden'; d = @(
        'O &eEstilingue&r causa dano de longe. A receita pede um &eGalho Retorcido&r (de &eTábuas de Onduleira&r) e gravetos; aperte &eR&r no JEI para ver.'
        ''
        'Segure o &ebotão direito&r e solte para atirar. O &eSeixo de Rocha das Profundezas&r é a munição mais fácil, feito na serra de pedra.'
        ''
        'Objetivo: fazer o Estilingue.'
    ) }
    @{ t = 'Lingotes de Obstrúmio'; id = 'Undergarden > Cloggrum'; marco = $true; item = 'undergarden:cloggrum_ingot'; q = 4; depois = 'Entrar no Undergarden'; sub = 'Metais do Undergarden'; d = @(
        '{image:undergarden:textures/item/cloggrum_ingot.png width:32 height:32 align:center}'
        ''
        'A &eRocha das Profundezas&r guarda minérios novos. Cave com sua melhor picareta para achar o &eObstrúmio&r, o primeiro metal do Undergarden.'
        ''
        'Leve o minério ou o &eObstrúmio Bruto&r ao forno ou alto-forno. Com ele você faz ferramentas, armadura e escudo.'
        ''
        'Objetivo: 4 lingotes de obstrúmio.'
    ) }
    @{ t = 'Armadura de Obstrúmio'; id = 'Undergarden > Armadura de cloggrum'; conquista = 'undergarden:undergarden/cloggrum_armor'; depois = 'Lingotes de Obstrúmio'; d = @(
        'Com os lingotes de &eObstrúmio&r, faça &ecapacete, peitoral, calças e botas&r para se proteger melhor na dimensão.'
        ''
        'Aperte &eR&r em cada peça no JEI para conferir as receitas e vista o conjunto completo.'
        ''
        'Objetivo: vestir a armadura de obstrúmio completa.'
    ) }
    @{ t = 'Aço Gélido'; id = 'Undergarden > Froststeel'; opcional = $true; item = 'undergarden:froststeel_ingot'; depois = 'Armadura de Obstrúmio'; d = @(
        'O &eAço Gélido&r vem de um minério encontrado na &ePedra dos Calafrios&r. Use uma picareta de ferro ou melhor para minerar.'
        ''
        'Depois, derreta o minério bruto no forno ou no alto-forno, assim como você fez com o obstrúmio.'
        ''
        'Objetivo: 1 Lingote de Aço Gélido.'
    ) }
    @{ t = 'Aglomerado Utárico'; id = 'Undergarden > Utherium'; item = 'undergarden:utheric_cluster'; depois = 'Lingotes de Obstrúmio'; d = @(
        'Derreta o minério de &eutherium&r no forno ou junte 9 &eFragmentos Utáricos&r na bancada para fazer um &eAglomerado Utárico&r.'
        ''
        '&cCuidado:&r o lugar tem a &eInfecção Utárica&r, uma doença perigosa. A conquista &aUm Antídoto Necessário&r pede para achar uma cura.'
        ''
        'Objetivo: 1 Aglomerado Utárico.'
    ) }
    @{ t = 'Tocha de Fragmento'; id = 'Undergarden > Tocha de fragmento'; opcional = $true; item = 'undergarden:shard_torch'; depois = 'Aglomerado Utárico'; d = @(
        'A &eTocha de Fragmento&r usa um &eFragmento Utárico&r e um graveto. Além de iluminar, ela causa dano aos &eApodrecidos&r.'
        ''
        'Aperte &eR&r no item no JEI para ver a receita na bancada.'
        ''
        'Objetivo: fazer uma Tocha de Fragmento.'
    ) }
    @{ t = 'Guardião Esquecido'; id = 'Undergarden > Guardião esquecido'; marco = $true; forma = 'diamond'; mata = 'undergarden:forgotten_guardian'; depois = 'Armadura de Obstrúmio'; sub = 'Chefe'; d = @(
        'Encontre as &eCatacumbas&r, corredores antigos com baús onde vivem os &eEsquecidos&r. &cLeve armadura boa:&r eles batem forte.'
        ''
        'O chefe &eGuardião Esquecido&r protege o local. Leve poções, ataque com o &eEstilingue&r de longe e colete as 4 a 16 &ePepitas Esquecidas&r que ele solta.'
        ''
        'Objetivo: derrotar um Guardião Esquecido.'
    ) }
    @{ t = 'Picareta Esquecida'; id = 'Undergarden > Picareta esquecida'; item = 'undergarden:forgotten_pickaxe'; depois = 'Guardião Esquecido'; d = @(
        'Pegue o &eMolde de Ferraria&r nos baús das catacumbas e junte 9 &ePepitas Esquecidas&r na bancada para criar o &eLingote Esquecido&r.'
        ''
        'Na &emesa de ferraria&r, combine o molde, uma &ePicareta de Obstrúmio&r e o lingote. Só a &ePicareta Esquecida&r quebra a Pavorrocha.'
        ''
        'Objetivo: fazer uma Picareta Esquecida.'
    ) }
    @{ t = 'As Profundezas'; id = 'Undergarden > As profundezas'; marco = $true; bioma = 'undergarden:depths'; depois = 'Picareta Esquecida'; sub = 'O fundo do mundo'; d = @(
        'No fundo do Undergarden existe uma barreira de &ePavorrocha&r que só ferramentas esquecidas conseguem quebrar.'
        ''
        'Abra passagem para entrar nas &eProfundezas&r, onde a Pavorrocha esconde minérios que não existem em outro lugar.'
        ''
        'Objetivo: entrar nas Profundezas.'
    ) }
    @{ t = 'Acampamento dos Cidadãos'; id = 'Undergarden > Acampamento dos Denizens'; opcional = $true; estrutura = 'undergarden:denizen_camp'; depois = 'As Profundezas'; d = @(
        'Os &eCidadãos&r (Denizens) são o povo do Undergarden e montam acampamentos pela dimensão.'
        ''
        '&cNão quebre a fogueira:&r se você destruir o fogo do acampamento, os &eCidadãos&r ao redor ficam irritados.'
        ''
        'Objetivo: achar um acampamento de Cidadãos.'
    ) }
    @{ t = 'Minério de Rogdório'; id = 'Undergarden > Rogdorium'; item = 'undergarden:rogdorium'; depois = 'As Profundezas'; d = @(
        'Nas Profundezas, procure o &eMinério de Rogdório em Pavorrocha&r usando a &ePicareta Esquecida&r e derreta o minério no forno.'
        ''
        'O &eRogdório&r serve tanto para montar o infusor quanto como combustível para ele funcionar.'
        ''
        'Objetivo: 1 Rogdório.'
    ) }
    @{ t = 'O Infusor'; id = 'Undergarden > Infusor'; marco = $true; item = 'undergarden:infuser'; depois = 'Minério de Rogdório'; sub = 'Purificar e infundir'; d = @(
        '{image:undergarden:textures/block/infuser_inactive.png width:48 height:48 align:center}'
        ''
        'O &eInfusor&r transforma itens usando &eRogdório&r como combustível. Para construir um, use 5 &ePavorrocha&r, 1 &eAglomerado Utárico&r e 1 &eRogdório&r.'
        ''
        'Aperte &eU&r no infusor no JEI para ver tudo o que ele faz.'
        ''
        'Objetivo: fazer o Infusor.'
    ) }
    @{ t = 'Cristal de Utário'; id = 'Undergarden > Cristal de utherium'; item = 'undergarden:utherium_crystal'; depois = 'O Infusor'; d = @(
        'Com o &eInfusor&r pronto, coloque o &eAglomerado Utárico&r dentro e ponha o &eRogdório&r no espaço de combustível.'
        ''
        'O processo transforma o aglomerado em &eCristal de Utário&r.'
        ''
        'Objetivo: 1 Cristal de Utário.'
    ) }
) }
