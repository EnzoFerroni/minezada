@{ t = 'Casa e móveis'; g = 'Era da Madeira'; era = 1; icone = 'minecraft:red_bed'; sub = 'Varinhas de construção e móveis para sua casa'; m = @(
    @{ t = 'Decorando a casa'; id = 'Decorar 1: móveis e interior > Casa com cara de casa'; marco = $true; mod = @('bubblellaneous'); depois = ''; sub = 'Comece por aqui'; d = @(
        'O pack traz &eblocos de decoração&r feitos na &emesa de trabalho&r ou no &ecortador de pedras&r. No JEI, busque &e@macaw&r, &e@handcrafted&r ou &e@beautify&r e aperte &eR&r para ver receitas.'
        ''
        'No &eBubblellaneous&r, jogue um &efrasco de vidro&r (&eQ&r) sobre a &emesa de trabalho&r para criar o &eBubble Bench&r e clique com o botão direito.'
        ''
        'Clique em &aConcluir&r.'
    ); p = 'minecraft:oak_planks'; n = 16 }
    @{ t = 'Varinha de construção'; id = 'Construir > Varinha de construção'; marco = $true; item = 'constructionstick:wooden_stick'; depois = ''; sub = 'Construction Sticks'; d = @(
        'A &evarinha de construção&r coloca vários blocos de uma vez com o botão direito, usando blocos do inventário ou da outra mão.'
        ''
        'Faça a de madeira com &e3 gravetos&r em diagonal na &emesa de trabalho&r (aperte &eR&r para ver). As teclas ficam em &eControles&r, em &eConstruction Sticks&r.'
        ''
        'Objetivo: 1 varinha de madeira.'
    ); p = 'minecraft:iron_ingot'; n = 2 }
    @{ t = 'Varinhas melhores'; id = 'Construir > Varinha de diamante'; opcional = $true; item = 'constructionstick:diamond_stick'; depois = 'Varinha de construção'; sub = 'Mais blocos de uma vez'; d = @(
        'Materiais melhores colocam mais blocos e duram mais: madeira, cobre, ferro, diamante e netherita.'
        ''
        'Troque um graveto da ponta, em diagonal, por &e1 barra de ferro&r ou &e1 diamante&r (aperte &eR&r para ver). A tecla &eAlternar restrição&r muda o travamento de direção.'
        ''
        'Objetivo: 1 varinha de diamante.'
    ) }
    @{ t = 'Melhorias da varinha'; id = 'Construir > Melhorias da varinha'; opcional = $true; item = 'constructionstick:template_angel'; depois = 'Varinhas melhores'; sub = 'Mesa de ferraria'; d = @(
        'Junte um molde à varinha e ao item pedido na &emesa de ferraria&r (aperte &eR&r no molde para ver).'
        ''
        'O &emolde de anjo&r (&e4 vidros&r, &e2 barras de ouro&r e &e1 pena&r) deixa colocar blocos no ar. Troque melhorias com &eAlternar melhoria&r em &eControles&r.'
        ''
        'Objetivo: 1 molde de melhoria de anjo.'
    ) }
    @{ t = 'Móveis'; id = 'Decorar 1: móveis e interior > Móveis'; marco = $true; item = 'mcwfurnitures:oak_wardrobe'; depois = 'Decorando a casa'; sub = 'Macaw''s Furniture'; d = @(
        'O &eMacaw''s Furniture&r traz móveis que também guardam itens, como guarda-roupas e gaveteiros.'
        ''
        'Faça a &ePorta de Armário&r na &emesa de trabalho&r com &e7 gravetos&r, &e1 baú&r e &e1 pepita de ferro&r. Depois, cerque a porta com &e8 troncos de carvalho&r para render 4.'
        ''
        'Objetivo: 1 guarda-roupa de carvalho.'
    ); p = 'minecraft:oak_planks'; n = 16 }
    @{ t = 'Mesa'; id = 'Decorar 1: móveis e interior > Mesa'; item = 'mcwfurnitures:oak_table'; depois = 'Móveis'; d = @(
        'A &eMesa de Carvalho&r fica apoiada sobre uma cerca e usa uma &eMesa de Centro de Carvalho&r na receita.'
        ''
        'Na &emesa de trabalho&r, coloque &e1 tronco de carvalho&r sobre &e1 cerca de carvalho&r para fazer a mesa de centro, e depois ponha ela sobre mais &e1 cerca de carvalho&r.'
        ''
        'Objetivo: 1 mesa.'
    ) }
    @{ t = 'Balcão'; id = 'Decorar 1: móveis e interior > Balcão'; item = 'mcwfurnitures:oak_counter'; q = 4; depois = 'Móveis'; d = @(
        'O &eBalcão de Carvalho&r ajuda a montar a sua cozinha com peças simples de madeira.'
        ''
        'Na &emesa de trabalho&r, coloque &e1 laje de carvalho&r em cima de &e1 tronco de carvalho&r. Cada receita rende 1 unidade.'
        ''
        'Objetivo: 4 balcões.'
    ) }
    @{ t = 'Feito à mão'; id = 'Decorar 1: móveis e interior > Feito à mão'; marco = $true; item = 'handcrafted:oak_couch'; depois = 'Decorando a casa'; sub = 'Handcrafted'; d = @(
        'O &eHandcrafted&r tem móveis com &ealmofada&r, louças e enfeites. Clique com o botão direito usando uma almofada para mudar a aparência do móvel.'
        ''
        'Faça 16 almofadas com &e6 lãs&r da mesma cor e &e3 penas&r. Monte o &eSofá de Carvalho&r com &elã&r, &ealmofada&r e &elã&r sobre &e3 tábuas de carvalho&r (rende 2).'
        ''
        'Objetivo: 1 sofá de carvalho.'
    ); p = 'minecraft:white_wool'; n = 4 }
    @{ t = 'Troféu'; id = 'Decorar 1: móveis e interior > Troféu'; opcional = $true; item = 'handcrafted:fox_trophy'; depois = 'Feito à mão'; d = @(
        'O &eTroféu de Raposa&r é um enfeite simples que fica pendurado na parede da casa.'
        ''
        'Na &emesa de trabalho&r, cerque &e1 baga doce&r com &e8 tábuas&r de qualquer madeira. Cada receita rende 1 troféu.'
        ''
        'Objetivo: 1 troféu de raposa.'
    ) }
    @{ t = 'Prateleira'; id = 'Decorar 1: móveis e interior > Prateleira'; item = 'handcrafted:oak_shelf'; depois = 'Feito à mão'; d = @(
        'A &ePrateleira de Carvalho&r vai presa na parede e serve para apoiar seus enfeites.'
        ''
        'Na &emesa de trabalho&r, junte &e6 lajes de carvalho&r, &e2 tábuas de carvalho&r e &e1 baú&r (rende 2). Veja o desenho com &eR&r no JEI.'
        ''
        'Objetivo: 1 prateleira.'
    ) }
    @{ t = 'Cama chique'; id = 'Decorar 1: móveis e interior > Cama chique'; item = 'handcrafted:oak_fancy_bed'; depois = 'Feito à mão'; d = @(
        'A &eCama Detalhada de Carvalho&r permite trocar a roupa de cama clicando nela com um &elençol&r.'
        ''
        'Faça 8 lençóis com &e3 lãs&r. Depois junte &e1 almofada&r, &e1 lençol&r, &e2 lãs&r e &e4 tábuas de carvalho&r na &emesa de trabalho&r (veja com &eR&r).'
        ''
        'Objetivo: 1 cama chique.'
    ) }
    @{ t = 'Coifa'; id = 'Decorar 1: móveis e interior > Coifa'; item = 'handcrafted:kitchen_hood'; depois = 'Feito à mão'; d = @(
        'A &eCoifa&r ajuda a completar o visual da cozinha com peças metálicas.'
        ''
        'Primeiro faça o &eDuto da Coifa&r usando &egrades de ferro&r. Depois junte esse duto com mais &egrades de ferro&r para montar a peça (aperte &eR&r para ver).'
        ''
        'Objetivo: 1 coifa.'
    ) }
    @{ t = 'Móveis que funcionam'; id = 'Construir > Móveis que funcionam'; marco = $true; item = 'refurbished_furniture:light_fridge'; depois = 'Decorando a casa'; sub = 'Furniture Refurbished'; d = @(
        'O &eFurniture Refurbished&r tem aparelhos funcionais feitos na &ebancada&r do mod (&epedra de corte&r, &ebloco de redstone&r, &etábuas&r e &ebarra de ferro&r; veja com &eR&r).'
        ''
        'A geladeira usa &e9 barras de ferro&r, &e3 de cobre&r e &e4 de redstone&r. Se mostrar &eRequer energia&r, use o gerador do mod.'
        ''
        'Objetivo: 1 geladeira.'
    ); p = 'minecraft:iron_ingot'; n = 4 }
    @{ t = 'Correio'; id = 'Construir > Correio'; opcional = $true; item = 'refurbished_furniture:oak_mail_box'; depois = 'Móveis que funcionam'; sub = 'Furniture Refurbished'; d = @(
        'Faça a caixa de correio com &e8 tábuas&r na &ebancada&r do mod, coloque no chão, abra e dê um nome a ela.'
        ''
        'Para mandar itens, use a &ecaixa postal&r (Post Box): escolha a caixa de destino ou um jogador com &e@&r, coloque os itens e envie.'
        ''
        'Objetivo: 1 caixa de correio.'
    ) }
) }
