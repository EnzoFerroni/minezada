@{ t = 'Espaço'; g = 'Dimensões'; icone = 'ad_astra:tier_1_rocket'; sub = 'Energia, aço, combustível e o primeiro foguete'; m = @(
    @{ t = 'Rumo ao espaço'; marco = $true; sub = 'Ad Astra'; d = @(
        'O &eAd Astra&r leva você para fora do planeta. O caminho é: &benergia&r, chapas, &eaço&r, combustível, &efoguete&r e Lua.'
        ''
        'É um capítulo longo: faça uma missão por vez. O capítulo seguinte continua até os outros planetas.'
        ''
        'O pack também tem o &eGiselle Addon&r, que acrescenta itens extras ao Ad Astra. As missões dele são opcionais e dizem "Giselle Addon" no subtítulo.'
        ''
        'Os nomes dos itens do Ad Astra aparecem em inglês no jogo. Aperte &eR&r em um item no JEI para ver a receita.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Astrodux'; depois = 'Rumo ao espaço'; opcional = $true; sub = 'Tutorial do Ad Astra'; d = @(
        'O &eAstrodux&r é o livro-guia do Ad Astra: o primeiro lançamento, a Lua, Marte e os planetas quentes.'
        ''
        'Pegue o seu como prêmio desta missão. Clique direito com o livro na mão para abrir.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'patchouli:guide_book'; livro = 'ad_astra:astrodux' }
    @{ t = 'Gerador a carvão'; depois = 'Rumo ao espaço'; marco = $true; sub = 'Energia'; d = @(
        'As máquinas do Ad Astra gastam &benergia&r. O jeito mais simples de fazer é o &egerador a carvão&r (Coal Generator).'
        ''
        'Ponha dentro dele algo que queima, como carvão ou madeira, e ele gera energia. Ponha o gerador encostado na máquina e confira a barra de energia na tela dela.'
        ''
        'Aperte &eR&r no gerador no JEI para ver a receita.'
        ''
        'Objetivo: fazer o gerador a carvão.'
    ); item = 'ad_astra:coal_generator' }
    @{ t = 'Compressor'; depois = 'Gerador a carvão'; d = @(
        'O &ecompressor&r (Compressor) transforma lingotes e blocos em &echapas&r. As chapas entram em quase tudo do foguete.'
        ''
        'Ele precisa de &benergia&r: ligue ao gerador. Aperte &eR&r no compressor no JEI para ver a receita.'
        ''
        'Objetivo: fazer o compressor.'
    ); item = 'ad_astra:compressor' }
    @{ t = 'Chapas de ferro'; depois = 'Compressor'; d = @(
        'Ponha um &elingote de ferro&r no compressor, com o gerador ligado. Sai 1 &echapa de ferro&r (Iron Plate).'
        ''
        'Um bloco de ferro dá 9 chapas de uma vez.'
        ''
        'Objetivo: 8 chapas de ferro.'
    ); item = 'ad_astra:iron_plate'; q = 8 }
    @{ t = 'Alto-forno etriônico'; depois = 'Chapas de ferro'; d = @(
        'O &ealto-forno etriônico&r (Etrionic Blast Furnace) é um alto-forno que gasta &benergia&r e tem 4 espaços. É nele que se faz o &eaço&r.'
        ''
        'A receita pede chapas de ferro, um alto-forno e redstone. Aperte &eR&r no JEI para ver.'
        ''
        'Objetivo: fazer o alto-forno etriônico.'
    ); item = 'ad_astra:etrionic_blast_furnace' }
    @{ t = 'Aço'; depois = 'Alto-forno etriônico'; d = @(
        'O alto-forno etriônico tem dois modos: &eBlasting&r (derrete, como um alto-forno) e &eAlloying&r (liga dois materiais). O modo aparece na tela da máquina.'
        ''
        'Troque para &eAlloying&r. Ponha &e1 lingote de ferro&r e &e1 carvão&r para sair 1 &elingote de aço&r. Ligue a máquina na energia.'
        ''
        'Objetivo: 8 lingotes de aço.'
    ); item = 'ad_astra:steel_ingot'; q = 8 }
    @{ t = 'Bancada da NASA'; depois = 'Aço'; marco = $true; sub = 'Onde nascem os foguetes'; d = @(
        'A &ebancada da NASA&r (NASA Workbench) é a mesa de fazer foguetes. Clique direito para abrir.'
        ''
        'Ela pede &echapas de aço&r, um bloco de aço, mesa de trabalho, tochas de redstone e hastes de ferro. Aperte &eR&r no JEI para ver a receita.'
        ''
        'Objetivo: fazer a bancada da NASA.'
    ); item = 'ad_astra:nasa_workbench' }
    @{ t = 'Petróleo'; depois = 'Aço'; d = @(
        'O &epetróleo&r jorra em &epoços de petróleo&r (oil wells) em cima do oceano. Use um balde vazio no petróleo.'
        ''
        'Ele não se renova e cada viagem gasta bastante. Junte pelo menos 6 baldes: 3 para ir e 3 para voltar.'
        ''
        'Objetivo: encher um balde de petróleo.'
    ); item = 'ad_astra:oil_bucket' }
    @{ t = 'Refinaria'; depois = 'Petróleo'; d = @(
        'A &erefinaria&r (Fuel Refinery) transforma petróleo em combustível. Ligue na energia e ponha o petróleo no espaço da esquerda.'
        ''
        'Aperte &eR&r no JEI para ver a receita.'
        ''
        'Objetivo: fazer a refinaria.'
    ); item = 'ad_astra:fuel_refinery' }
    @{ t = 'Combustível'; depois = 'Refinaria'; d = @(
        'Refine o petróleo na refinaria e pegue o combustível com um balde vazio (Fuel Bucket).'
        ''
        'Para ir e voltar da Lua, você usa 6 baldes: 3 para a ida e 3 para guardar no foguete para a volta.'
        ''
        'Objetivo: encher um balde de combustível.'
    ); item = 'ad_astra:fuel_bucket' }
    @{ t = 'Plataforma de lançamento'; depois = 'Bancada da NASA'; d = @(
        'A &eplataforma de lançamento&r (Launch Pad) é onde o foguete decola. Ponha em um lugar aberto, com espaço livre acima.'
        ''
        'Fique com uma sobrando: você vai precisar levar uma para a volta da Lua.'
        ''
        'Objetivo: fazer a plataforma de lançamento.'
    ); item = 'ad_astra:launch_pad' }
    @{ t = 'Traje espacial'; depois = 'Aço'; d = @(
        'Fora da Terra não tem ar. O &etraje espacial&r (Space Suit) dá oxigênio e protege do frio extremo do espaço.'
        ''
        'São 4 peças: capacete (Space Helmet), traje (Space Suit), calças (Space Pants) e botas (Space Boots). Aperte &eR&r no JEI para ver cada receita. O objetivo pede o traje (peitoral).'
        ''
        'Objetivo: fazer o traje espacial.'
    ); item = 'ad_astra:space_suit' }
    @{ t = 'Carregador de oxigênio'; depois = 'Traje espacial'; d = @(
        'O &ecarregador de oxigênio&r (Oxygen Loader) transforma &eágua&r em &boxigênio&r. Ponha água no tanque da esquerda e ligue na energia.'
        ''
        'Pegue o oxigênio com o traje, um tanque de gás (Gas Tank) ou um balde. Repita até encher.'
        ''
        'Objetivo: fazer o carregador de oxigênio.'
    ); item = 'ad_astra:oxygen_loader' }
    @{ t = 'Foguete nível 1'; depois = 'Plataforma de lançamento'; marco = $true; sub = 'Decolar'; d = @(
        'Na bancada da NASA monte o &efoguete nível 1&r: 1 cone, 4 aletas, 2 tanques de aço, 1 motor de aço e 6 blocos de aço. Aperte &eR&r no JEI em cada peça para ver a receita.'
        ''
        '{@pagebreak}'
        'Ponha o foguete no centro da plataforma. Abra com &eShift&r + clique direito, ponha 3 baldes de combustível na entrada e 3 dentro do inventário do foguete (para a volta). Leve também uma plataforma e comida.'
        ''
        'Entre no foguete e aperte &eEspaço&r para decolar.'
        ''
        'Objetivo: fazer o foguete nível 1.'
    ); item = 'ad_astra:tier_1_rocket' }
    @{ t = 'Lua'; depois = 'Foguete nível 1'; marco = $true; sub = 'Um pequeno passo'; d = @(
        'Chegue na &eLua&r. Lá não tem ar e faz muito frio: &cSem traje com oxigênio você morre.&r'
        ''
        'O &edesh&r, metal do próximo foguete, fica embaixo da terra.'
        ''
        'Para voltar: &eShift&r + clique direito no foguete, pegue o foguete, o combustível e a plataforma, monte tudo e aperte &eEspaço&r.'
        ''
        'Objetivo: chegar na Lua.'
    ); dim = 'ad_astra:moon' }
    @{ t = 'Rastejador estelar'; depois = 'Lua'; d = @(
        'O &erastejador estelar&r (Star Crawler) é um bicho que nasce na Lua, no bioma Lunar Wastelands.'
        ''
        'Chegue perto com cuidado e olhe para um. Ele vive sem oxigênio.'
        ''
        'Objetivo: olhar para um rastejador estelar.'
    ); olhaBicho = 'ad_astra:star_crawler' }
    @{ t = 'Vila lunar'; depois = 'Lua'; opcional = $true; d = @(
        'Os &elunarianos&r têm vilas grandes e subterrâneas na Lua, no bioma Lunar Wastelands. Eles vivem sem oxigênio e trocam itens como aldeões.'
        ''
        'Se não achar, procure em outro lugar da Lua. Esta missão é opcional.'
        ''
        'Objetivo: achar uma vila lunar.'
    ); estrutura = 'ad_astra:lunarian_village' }
    @{ t = 'Carregador de combustível'; depois = 'Foguete nível 1'; opcional = $true; sub = 'Giselle Addon'; d = @(
        'O &ecarregador de combustível&r (Fuel Loader) abastece sozinho um foguete ou um Rover que esteja perto dele. Ponha o carregador ao lado da plataforma e entregue o combustível a ele, em vez de despejar os baldes no foguete.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita e o alcance.'
        ''
        'Objetivo: fazer 1 carregador de combustível.'
    ); item = 'ad_astra_giselle_addon:fuel_loader' }
    @{ t = 'Sensor de foguete'; depois = 'Foguete nível 1'; opcional = $true; sub = 'Giselle Addon'; d = @(
        'O &esensor de foguete&r (Rocket Sensor) procura um foguete por perto e envia o estado dele como sinal de &bredstone&r, por meio de um comparador. Dá para acender uma luz quando o foguete estiver pronto, por exemplo.'
        ''
        'Abra a tela dele para trocar o tipo de sinal. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 sensor de foguete.'
    ); item = 'ad_astra_giselle_addon:rocket_sensor' }
    @{ t = 'Bancada da NASA automatizada'; depois = 'Bancada da NASA'; opcional = $true; sub = 'Giselle Addon'; d = @(
        'A &ebancada da NASA automatizada&r (Automation NASA Workbench) é uma versão da bancada que monta as peças de foguete sozinha, sem você abrir a mesa a cada uma.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 bancada da NASA automatizada.'
    ); item = 'ad_astra_giselle_addon:automation_nasa_workbench' }
    @{ t = 'Cilindro de oxigênio'; depois = 'Carregador de oxigênio'; opcional = $true; sub = 'Giselle Addon'; d = @(
        'O &ecilindro de oxigênio&r (Oxygen Can) guarda oxigênio no inventário. Ele é o item que o encantamento &eRespiração Espacial&r pede para você respirar nos mundos do Ad Astra.'
        ''
        'Há versões melhores, como o cilindro de netherita. Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 cilindro de oxigênio.'
    ); item = 'ad_astra_giselle_addon:oxygen_can' }
) }
