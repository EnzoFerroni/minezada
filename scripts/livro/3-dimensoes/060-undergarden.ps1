@{ t = 'Undergarden'; g = 'Dimensões'; icone = 'undergarden:catalyst'; sub = 'Um mundo escuro embaixo de tudo'; m = @(
    @{ t = 'O Undergarden'; marco = $true; sub = 'Uma dimensão nova'; d = @(
        'O &eUndergarden&r é uma dimensão &eescura&r, embaixo de tudo, com cavernas, florestas de cogumelos e monstros chamados &eApodrecidos&r.'
        ''
        'Ele tem metais próprios, armas novas e chefes. Leve armadura de ferro ou melhor, comida e muitas tochas.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Catalisador'; depois = 'O Undergarden'; d = @(
        '{image:undergarden:textures/item/catalyst.png width:32 height:32 align:center}'
        'O &eCatalisador&r é a chave do portal. Ele leva &e4 lingotes de cobre&r, &e4 pedras&r e &e1 pérola do Fim&r.'
        ''
        'Aperte &eR&r no item no JEI para ver o desenho na bancada.'
        ''
        'Objetivo: fazer o Catalisador.'
    ); item = 'undergarden:catalyst' }
    @{ t = 'Entrar no Undergarden'; depois = 'Catalisador'; d = @(
        'Monte uma moldura no formato do portal do Nether com &etijolos de pedra&r (ou tijolos de ardósia, entre outros). Segure o Catalisador e clique com o &ebotão direito&r na moldura.'
        ''
        'Se o portal não acender, confira se a moldura está completa e só com blocos permitidos.'
        ''
        'Lá é escuro o tempo todo. Ponha &etochas&r por onde passar para achar a volta.'
        ''
        'Objetivo: entrar no Undergarden.'
    ); dim = 'undergarden:undergarden'; p = 'minecraft:torch'; n = 16 }
    @{ t = 'Cuidado com os podres'; depois = 'Entrar no Undergarden'; d = @(
        'Os &eApodrecidos&r são os monstros do Undergarden. O &ePodrito&r é o mais fraco deles.'
        ''
        'Olhe para um Podrito de longe. Depois decida se enfrenta ou foge.'
        ''
        'Objetivo: olhar para um Podrito.'
    ); olhaBicho = 'undergarden:rotling' }
    @{ t = 'Estilingue'; depois = 'Entrar no Undergarden'; d = @(
        'O &eEstilingue&r atira &eseixos&r e outras munições que você acha por lá. Ele faz o dano de longe.'
        ''
        'A receita pede um &eGalho Retorcido&r (feito com &eTábuas de Onduleira&r) e gravetos. Aperte &eR&r no estilingue no JEI.'
        ''
        'Objetivo: fazer o Estilingue.'
    ); item = 'undergarden:slingshot' }
    @{ t = 'Primeiro tiro'; depois = 'Estilingue'; d = @(
        'Segure o &ebotão direito&r para esticar o estilingue e solte para atirar. O &eSeixo de Rocha das Profundezas&r é a munição mais fácil: você faz ele na serra de pedra com &eRocha das Profundezas&r.'
        ''
        'Objetivo: atirar um seixo em algo.'
    ); conquista = 'undergarden:undergarden/shoot_slingshot' }
    @{ t = 'Minério'; depois = 'Entrar no Undergarden'; d = @(
        'A pedra do Undergarden se chama &eRocha das Profundezas&r e guarda minérios que não existem lá em cima. Cave com a sua melhor picareta.'
        ''
        'Objetivo: pegar qualquer minério do Undergarden.'
    ); conquista = 'undergarden:undergarden/mine_ore' }
    @{ t = 'Cloggrum'; depois = 'Minério'; marco = $true; sub = 'Metais do Undergarden'; d = @(
        '{image:undergarden:textures/item/cloggrum_ingot.png width:32 height:32 align:center}'
        'O &eObstrúmio&r é o primeiro metal do Undergarden. Leve o minério ou o &eObstrúmio Bruto&r ao forno ou ao alto-forno.'
        ''
        'Com ele você faz ferramentas, armadura e um escudo.'
        ''
        'Objetivo: 4 lingotes de obstrúmio.'
    ); item = 'undergarden:cloggrum_ingot'; q = 4 }
    @{ t = 'Armadura de cloggrum'; depois = 'Cloggrum'; d = @(
        'Faça &ecapacete, peitoral, calças e botas&r de obstrúmio. Aperte &eR&r em cada peça no JEI.'
        ''
        'Objetivo: vestir a armadura de obstrúmio completa.'
    ); conquista = 'undergarden:undergarden/cloggrum_armor' }
    @{ t = 'Froststeel'; depois = 'Armadura de cloggrum'; d = @(
        'O &eAço Gélido&r vem de um minério que fica na &ePedra dos Calafrios&r. Cave com picareta de ferro ou melhor e derreta o bruto como o obstrúmio.'
        ''
        'Objetivo: 1 Lingote de Aço Gélido.'
    ); item = 'undergarden:froststeel_ingot' }
    @{ t = 'Utherium'; depois = 'Cloggrum'; d = @(
        'Derreta o minério de &eutherium&r no forno para ganhar um &eAglomerado Utárico&r. Você também faz um juntando 9 &eFragmentos Utáricos&r na bancada.'
        ''
        '&cCuidado:&r o Undergarden tem a &eInfecção Utárica&r, uma doença perigosa. A conquista &aUm Antídoto Necessário&r pede para achar um jeito de curar.'
        ''
        'Objetivo: 1 Aglomerado Utárico.'
    ); item = 'undergarden:utheric_cluster' }
    @{ t = 'Tocha de fragmento'; depois = 'Utherium'; opcional = $true; d = @(
        'A &eTocha de Fragmento&r leva um &eFragmento Utárico&r e um graveto. Ela dá luz e causa dano aos Apodrecidos.'
        ''
        'Aperte &eR&r no item no JEI.'
        ''
        'Objetivo: fazer uma Tocha de Fragmento.'
    ); item = 'undergarden:shard_torch' }
    @{ t = 'Catacumbas'; depois = 'Cloggrum'; d = @(
        'As &eCatacumbas&r são corredores antigos com baús de tesouro. Dentro vivem os &eEsquecidos&r.'
        ''
        '&cLeve armadura boa:&r eles batem forte.'
        ''
        'Objetivo: achar as Catacumbas.'
    ); estrutura = 'undergarden:catacombs' }
    @{ t = 'Molde de ferreiro'; depois = 'Catacumbas'; d = @(
        'Nos baús das catacumbas dá para achar o &eMolde de Ferraria&r. Ele é usado na &emesa de ferraria&r para melhorar ferramentas de obstrúmio com um Lingote Esquecido.'
        ''
        'Objetivo: pegar o Molde de Ferraria.'
    ); item = 'undergarden:forgotten_upgrade_smithing_template' }
    @{ t = 'Guardião esquecido'; depois = 'Molde de ferreiro'; marco = $true; forma = 'diamond'; sub = 'Chefe'; d = @(
        'O &eGuardião Esquecido&r protege as catacumbas. É um chefe perigoso: leve armadura, poções e use o estilingue de longe.'
        ''
        'Se você matar ele, ele solta de 4 a 16 &ePepitas Esquecidas&r.'
        ''
        'Objetivo: derrotar um Guardião Esquecido.'
    ); mata = 'undergarden:forgotten_guardian' }
    @{ t = 'Lingote esquecido'; depois = 'Guardião esquecido'; d = @(
        'Junte 9 &ePepitas Esquecidas&r na bancada para fazer o &eLingote Esquecido&r.'
        ''
        'Objetivo: fazer 1 Lingote Esquecido.'
    ); item = 'undergarden:forgotten_ingot' }
    @{ t = 'Picareta esquecida'; depois = 'Lingote esquecido'; d = @(
        'Na &emesa de ferraria&r, ponha o molde, uma &ePicareta de Obstrúmio&r e o &eLingote Esquecido&r. A &ePicareta Esquecida&r quebra a Pavorrocha, que as outras picaretas não quebram.'
        ''
        'Objetivo: fazer uma Picareta Esquecida.'
    ); item = 'undergarden:forgotten_pickaxe' }
    @{ t = 'As profundezas'; depois = 'Lingote esquecido'; marco = $true; sub = 'O fundo do mundo'; d = @(
        'No fundo do Undergarden há uma barreira de &ePavorrocha&r. Só ferramentas esquecidas quebram ela. Quebre e entre nas &eProfundezas&r.'
        ''
        'Lá embaixo a Pavorrocha esconde minérios que você não acha em outro lugar.'
        ''
        'Objetivo: entrar nas Profundezas.'
    ); bioma = 'undergarden:depths' }
    @{ t = 'Rogdorium'; depois = 'As profundezas'; d = @(
        'O &eRogdório&r vem do &eMinério de Rogdório em Pavorrocha&r. Derreta o minério no forno. Ele é usado para fazer o infusor e como combustível dele.'
        ''
        'Objetivo: 1 Rogdório.'
    ); item = 'undergarden:rogdorium' }
    @{ t = 'Infusor'; depois = 'Rogdorium'; marco = $true; sub = 'Purificar e infundir'; d = @(
        '{image:undergarden:textures/block/infuser_inactive.png width:48 height:48 align:center}'
        'O &eInfusor&r transforma itens usando &eRogdório&r como combustível. Ele leva 5 &ePavorrocha&r, 1 &eAglomerado Utárico&r e 1 &eRogdório&r para ser feito.'
        ''
        'Veja o que ele faz apertando &eU&r no JEI.'
        ''
        'Objetivo: fazer o Infusor.'
    ); item = 'undergarden:infuser' }
    @{ t = 'Cristal de utherium'; depois = 'Infusor'; d = @(
        'Ponha o &eAglomerado Utárico&r no infusor e o &eRogdório&r no espaço de combustível. O resultado é o &eCristal de Utário&r.'
        ''
        'Objetivo: 1 Cristal de Utário.'
    ); item = 'undergarden:utherium_crystal' }
    @{ t = 'Acampamento dos Denizens'; depois = 'As profundezas'; opcional = $true; d = @(
        'Os &eCidadãos&r (Denizens) são o povo do Undergarden. Procure um acampamento deles.'
        ''
        '&cNão quebre a fogueira:&r os Cidadãos ao redor ficam irritados.'
        ''
        'Objetivo: achar um acampamento de Cidadãos.'
    ); estrutura = 'undergarden:denizen_camp' }
    @{ t = 'Feijões'; depois = 'Entrar no Undergarden'; opcional = $true; forma = 'heart'; d = @(
        'O &eFeijão Subterrâneo&r cresce em &earbustos&r. Procure um para colher.'
        ''
        'Objetivo: achar um arbusto de feijões subterrâneos.'
    ); conquista = 'undergarden:undergarden/underbeans' }
    @{ t = 'Abóbora roxa'; depois = 'Feijões'; opcional = $true; d = @(
        'O &eJerimum Deprimido&r é a abóbora do Undergarden. Plante a semente como a de abóbora e espere o talo crescer.'
        ''
        'Objetivo: plantar uma semente de jerimum deprimido.'
    ); conquista = 'undergarden:undergarden/plant_gloomgourd' }
    @{ t = 'Negociar com Stoneborn'; depois = 'Entrar no Undergarden'; opcional = $true; d = @(
        'Os &ePedrudos&r (Stoneborn) fazem trocas. Clique com o botão direito em um deles para ver o que ele quer.'
        ''
        'Objetivo: fazer uma troca com um Pedrudo.'
    ); conquista = 'undergarden:undergarden/stoneborn_trade' }
) }
