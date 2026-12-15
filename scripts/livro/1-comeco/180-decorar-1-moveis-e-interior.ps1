@{ t = 'Decorar 1: móveis e interior'; g = 'Começo'; icone = 'mcwfurnitures:oak_wardrobe'; sub = 'Móveis, peças feitas à mão e luminárias'; m = @(
    @{ t = 'Casa com cara de casa'; marco = $true; mod = @('bubblellaneous'); sub = 'Comece por aqui'; d = @(
        'O pack tem &emuitos blocos de decoração&r: móveis, telhados, janelas, portas, pontes, cercas e enfeites.'
        ''
        'Quase tudo sai da &emesa de trabalho&r com madeira, pedra e vidro. Peças de pedra saem do &ecortador de pedras&r.'
        ''
        'No JEI, digite &e@macaw&r, &e@handcrafted&r ou &e@beautify&r para ver cada mod. Aperte &eR&r em um item para ver a receita.'
        ''
        'O &eBubblellaneous&r é diferente: os blocos dele não aparecem no JEI. Jogue uma &efrasco de vidro&r (tecla Q) em cima de uma &emesa de trabalho&r para virar o &eBubble Bench&r. Clique com o botão direito nele para escolher o que fazer (comida, móveis e outros). Se faltar material, o jogo avisa no chat.'
        ''
        'Escolha um ramo deste capítulo e comece. Não precisa fazer tudo.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:oak_planks'; n = 16 }
    @{ t = 'Móveis'; marco = $true; depois = 'Casa com cara de casa'; sub = 'Macaw''s Furniture'; d = @(
        'O &eMacaw''s Furniture&r tem guarda-roupas, gaveteiros, mesas, cadeiras e balcões. Guarda-roupas e gaveteiros guardam itens.'
        ''
        'Primeiro faça a &ePorta de Armário&r na &emesa de trabalho&r: &e7 gravetos&r, &e1 baú&r e &e1 pepita de ferro&r.'
        ''
        'Depois ponha a porta no meio e &e8 troncos de carvalho&r em volta. Rende 4 &eGuarda-Roupas de Carvalho&r.'
        ''
        'Objetivo: 1 guarda-roupa de carvalho.'
    ); item = 'mcwfurnitures:oak_wardrobe'; p = 'minecraft:oak_planks'; n = 16 }
    @{ t = 'Gaveta'; depois = 'Móveis'; d = @(
        'O &eGaveteiro de Carvalho&r guarda itens e serve de criado-mudo.'
        ''
        'Faça antes a &eGaveta de Armário&r na &emesa de trabalho&r: &e4 gravetos&r, &e1 baú&r e &e1 pepita de ferro&r.'
        ''
        'Depois ponha a gaveta no meio e &e8 troncos de carvalho&r em volta. Rende 4.'
        ''
        'Objetivo: 1 gaveta.'
    ); item = 'mcwfurnitures:oak_drawer' }
    @{ t = 'Mesa'; depois = 'Móveis'; d = @(
        'A &eMesa de Carvalho&r fica em cima de uma cerca. Faça antes a &eMesa de Centro de Carvalho&r.'
        ''
        'Na &emesa de trabalho&r: &e1 tronco de carvalho&r em cima de &e1 cerca de carvalho&r faz a mesa de centro.'
        ''
        'Depois ponha a mesa de centro em cima de &e1 cerca de carvalho&r. Pronto, uma mesa.'
        ''
        'Objetivo: 1 mesa.'
    ); item = 'mcwfurnitures:oak_table' }
    @{ t = 'Cadeira'; depois = 'Mesa'; d = @(
        'A &eCadeira de Carvalho&r combina com a mesa.'
        ''
        'Na &emesa de trabalho&r: &e2 troncos de carvalho&r, &e1 laje de carvalho&r e &e2 cercas de carvalho&r. Rende 1. Confira o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 4 cadeiras.'
    ); item = 'mcwfurnitures:oak_chair'; q = 4 }
    @{ t = 'Estante'; depois = 'Móveis'; d = @(
        'A &eEstante de Carvalho&r é uma estante de livros para a sala.'
        ''
        'Na &emesa de trabalho&r: &e6 troncos de carvalho&r em cima e embaixo e &e3 livros&r no meio. Rende 4.'
        ''
        'Objetivo: 1 estante.'
    ); item = 'mcwfurnitures:oak_bookshelf' }
    @{ t = 'Escrivaninha'; depois = 'Móveis'; opcional = $true; d = @(
        'A &eEscrivaninha de Carvalho&r é boa para o escritório.'
        ''
        'Na &emesa de trabalho&r: &e3 troncos de carvalho&r em linha e &e2 cercas de carvalho&r embaixo, nas pontas. Rende 2.'
        ''
        'Objetivo: 1 escrivaninha.'
    ); item = 'mcwfurnitures:oak_desk' }
    @{ t = 'Balcão'; depois = 'Móveis'; d = @(
        'O &eBalcão de Carvalho&r monta a cozinha.'
        ''
        'Na &emesa de trabalho&r: &e1 laje de carvalho&r em cima de &e1 tronco de carvalho&r. Rende 1.'
        ''
        'Objetivo: 4 balcões.'
    ); item = 'mcwfurnitures:oak_counter'; q = 4 }
    @{ t = 'Balcão com gavetas'; depois = 'Balcão'; opcional = $true; d = @(
        'O &eBalcão com Gavetas de Carvalho&r também guarda itens, como o gaveteiro.'
        ''
        'Na &emesa de trabalho&r: &e1 laje de carvalho&r em cima de &e1 Gaveteiro de Carvalho&r.'
        ''
        'Objetivo: 1 balcão com gavetas.'
    ); item = 'mcwfurnitures:oak_drawer_counter' }
    @{ t = 'Mesinha de centro'; depois = 'Mesa'; opcional = $true; d = @(
        'A &eMesa de Centro de Carvalho&r é uma mesa baixa para a sala.'
        ''
        'Na &emesa de trabalho&r: &e1 tronco de carvalho&r em cima de &e1 cerca de carvalho&r.'
        ''
        'Objetivo: 1 mesinha de centro.'
    ); item = 'mcwfurnitures:oak_coffee_table' }
    @{ t = 'Feito à mão'; marco = $true; depois = 'Casa com cara de casa'; sub = 'Handcrafted'; d = @(
        'O &eHandcrafted&r tem móveis com almofada, louças, troféus e enfeites. Clique com o botão direito em um bloco com uma &ealmofada&r na mão para mudar a aparência dele.'
        ''
        'Faça as &ealmofadas&r na &emesa de trabalho&r: &e6 lãs&r da mesma cor e &e3 penas&r. Rende 16.'
        ''
        'Depois, o &eSofá de Carvalho&r: &elã, almofada, lã&r em cima e &e3 tábuas de carvalho&r embaixo. Rende 2.'
        ''
        'Objetivo: 1 sofá de carvalho.'
    ); item = 'handcrafted:oak_couch'; p = 'minecraft:white_wool'; n = 4 }
    @{ t = 'Cama chique'; depois = 'Feito à mão'; d = @(
        'A &eCama Detalhada de Carvalho&r usa almofada e lençol. Clique nela com um lençol para trocar a roupa de cama.'
        ''
        'Faça o &elençol&r com &e3 lãs&r (sem forma, rende 8). Na &emesa de trabalho&r: &e1 almofada&r, &e1 lençol&r, &e2 lãs&r e &e4 tábuas de carvalho&r. Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 1 cama chique.'
    ); item = 'handcrafted:oak_fancy_bed' }
    @{ t = 'Criado-mudo'; depois = 'Feito à mão'; d = @(
        'O &eCriado-Mudo de Carvalho&r vai ao lado da cama.'
        ''
        'Na &emesa de trabalho&r: &e5 tábuas de carvalho&r e &e1 baú&r no meio de baixo. Rende 2.'
        ''
        'Objetivo: 1 criado-mudo.'
    ); item = 'handcrafted:oak_nightstand' }
    @{ t = 'Banco de jantar'; depois = 'Feito à mão'; d = @(
        'O &eBanco de Jantar de Carvalho&r combina com a mesa.'
        ''
        'Na &emesa de trabalho&r: &e3 lajes de carvalho&r em cima e &e2 tábuas de carvalho&r embaixo, nas pontas. Rende 2.'
        ''
        'Objetivo: 1 banco de jantar.'
    ); item = 'handcrafted:oak_dining_bench' }
    @{ t = 'Prateleira'; depois = 'Feito à mão'; d = @(
        'A &ePrateleira de Carvalho&r vai na parede e leva enfeites.'
        ''
        'Na &emesa de trabalho&r: &e6 lajes de carvalho&r, &e2 tábuas de carvalho&r e &e1 baú&r. Rende 2. Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 1 prateleira.'
    ); item = 'handcrafted:oak_shelf' }
    @{ t = 'Coifa'; depois = 'Feito à mão'; d = @(
        'A &eCoifa&r completa a cozinha.'
        ''
        'Primeiro faça o &eDuto da Coifa&r usando grades de ferro, e depois junte o duto com mais grades de ferro para fazer a &eCoifa&r.'
        ''
        'Aperte &eR&r nos itens para ver as receitas.'
        ''
        'Objetivo: 1 coifa.'
    ); item = 'handcrafted:kitchen_hood' }
    @{ t = 'Acabamento de pilar'; depois = 'Feito à mão'; opcional = $true; d = @(
        'A &eMoldura de Pilar de Carvalho&r enfeita as colunas.'
        ''
        'Na &emesa de trabalho&r: &e3 tábuas de carvalho&r em coluna. Rende 4.'
        ''
        'Objetivo: 1 acabamento de pilar.'
    ); item = 'handcrafted:oak_pillar_trim' }
    @{ t = 'Vaso dourado'; depois = 'Feito à mão'; opcional = $true; d = @(
        'O &eVaso Largo de Ouro&r é um vaso de enfeite.'
        ''
        'Faça o &eVaso Largo de Terracota&r na &emesa de trabalho&r: &e5 terracotas&r em V. Rende 3.'
        ''
        'Depois junte &e1 bloco de ouro&r e o vaso (sem forma).'
        ''
        'Objetivo: 1 vaso dourado.'
    ); item = 'handcrafted:golden_wide_pot' }
    @{ t = 'Troféu'; depois = 'Feito à mão'; opcional = $true; d = @(
        'O &eTroféu de Raposa&r fica pendurado na parede.'
        ''
        'Na &emesa de trabalho&r: &e8 tábuas&r (qualquer madeira) em volta de &e1 baga doce&r. Rende 1.'
        ''
        'Objetivo: 1 troféu de raposa.'
    ); item = 'handcrafted:fox_trophy' }
    @{ t = 'Luminária'; depois = 'Casa com cara de casa'; sub = 'Beautify'; d = @(
        'O &eBeautify&r tem enfeites para a casa: luminárias, vasos, molduras e livros.'
        ''
        'Para a &eLâmpada de Essência de Glowstone&r, junte &e1 pó de pedra-luminosa&r e &e1 frasco de vidro&r na &emesa de trabalho&r (sem forma).'
        ''
        'Objetivo: 1 luminária de pote.'
    ); item = 'beautify:lamp_jar' }
    @{ t = 'Vaso pendurado'; depois = 'Luminária'; d = @(
        'O &eVaso Pendurado&r fica preso ao teto por uma corda.'
        ''
        'Faça a &ecorda&r na &emesa de trabalho&r: &e3 linhas&r em coluna. Depois ponha a corda em cima de &e1 vaso de flor&r.'
        ''
        'Objetivo: 1 vaso pendurado.'
    ); item = 'beautify:hanging_pot' }
    @{ t = 'Quadro'; depois = 'Luminária'; d = @(
        'A &eMoldura de Carvalho&r é o quadro de parede.'
        ''
        'Na &emesa de trabalho&r: &e2 lajes de carvalho&r, &e1 lã branca&r e &e1 graveto&r. Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 1 moldura de quadro.'
    ); item = 'beautify:oak_picture_frame' }
    @{ t = 'Pilha de livros'; depois = 'Luminária'; opcional = $true; d = @(
        'A &ePilha de Livros&r enfeita estantes e mesas.'
        ''
        'Na &emesa de trabalho&r, junte &e3 livros&r (sem forma).'
        ''
        'Objetivo: 1 pilha de livros.'
    ); item = 'beautify:bookstack' }
    @{ t = 'Treliça'; depois = 'Luminária'; opcional = $true; d = @(
        'A &eTreliça de Carvalho&r é uma grade de madeira de enfeite.'
        ''
        'Na &emesa de trabalho&r: &e4 gravetos&r nos cantos e &e1 tronco de carvalho&r no meio. Rende 4.'
        ''
        'Objetivo: 1 treliça.'
    ); item = 'beautify:oak_trellis' }
) }
