@{ t = 'Cozinha e fazenda 4: queijo, Nether e bebidas'; g = 'Começo'; icone = 'brewinandchewin:keg'; sub = 'Fermentar, curar queijo e cozinhar no Nether'; m = @(
    @{ t = 'Cozinha avançada'; marco = $true; mod = @('cf:1132546'); sub = 'Comece por aqui'; d = @(
        'Faça antes &aCozinha e fazenda 1&r. Aqui entram bebidas, queijos e pratos do Nether.'
        ''
        'As receitas do &eCroptopia&r e do &eFarmer''s Delight&r agora funcionam nas panelas um do outro.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ); p = 'minecraft:milk_bucket'; n = 1 }
    @{ t = 'Barril de fermentação'; depois = 'Cozinha avançada'; marco = $true; sub = 'Brewin'' And Chewin'''; d = @(
        'O &ebarril&r fermenta ingredientes e faz bebidas, queijos e conservas. Algumas receitas pedem frio ou calor.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 barril.'
    ); item = 'brewinandchewin:keg'; p = 'minecraft:milk_bucket'; n = 1 }
    @{ t = 'Caneca'; depois = 'Barril de fermentação'; d = @(
        'A &ecaneca&r recebe a bebida pronta do barril.'
        ''
        'Objetivo: fazer 1 caneca.'
    ); item = 'brewinandchewin:tankard' }
    @{ t = 'Queijo'; depois = 'Barril de fermentação'; d = @(
        'O barril faz uma roda de queijo &everde&r. Coloque no chão e espere &ecurar&r.'
        ''
        'Objetivo: ter 1 roda de queijo Flaxen curada.'
    ); item = 'brewinandchewin:flaxen_cheese_wheel' }
    @{ t = 'Pizza'; depois = 'Queijo'; d = @(
        'Com queijo dá para fazer &epizza&r. Ela vai no chão e cada amigo pega uma fatia.'
        ''
        'Objetivo: fazer 1 pizza.'
    ); item = 'brewinandchewin:pizza' }
    @{ t = 'Carne seca'; depois = 'Barril de fermentação'; opcional = $true; d = @(
        'A &ecarne seca&r é um lanche de viagem feito no barril.'
        ''
        'Objetivo: fazer 1 carne seca.'
    ); item = 'brewinandchewin:jerky' }
    @{ t = 'Lombo de hoglin'; depois = 'Cozinha avançada'; marco = $true; sub = 'My Nether''s Delight'; d = @(
        'O hoglin dá um &elombo&r próprio para cozinhar.'
        ''
        'Objetivo: ter 1 lombo de hoglin.'
    ); item = 'mynethersdelight:hoglin_loin'; p = 'minecraft:crimson_fungus'; n = 4 }
    @{ t = 'Pimenta-bala'; depois = 'Lombo de hoglin'; d = @(
        'A &epimenta-bala&r vem de uma planta do Nether. Aperte &eU&r nela, no JEI, para ver os pratos.'
        ''
        'Objetivo: ter 1 pimenta-bala.'
    ); item = 'mynethersdelight:bullet_pepper' }
    @{ t = 'Forma de queijo'; depois = 'Cozinha avançada'; marco = $true; sub = 'Let''s Do Meadow'; d = @(
        'A &eforma de queijo&r do Meadow transforma leite em rodas de queijo de vários tipos.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 forma de queijo.'
    ); item = 'meadow:cheese_form'; p = 'minecraft:milk_bucket'; n = 1 }
    @{ t = 'Fondue'; depois = 'Forma de queijo'; d = @(
        'A &epanela de fondue&r serve o queijo derretido.'
        ''
        'Objetivo: fazer 1 panela de fondue.'
    ); item = 'meadow:fondue_pot' }
    @{ t = 'Pratos de bichos'; depois = 'Cozinha avançada'; mod = @('alexs-mobs-continued-delight'); sub = 'Alex''s Mobs'; d = @(
        'Os bichos do &eAlex''s Mobs&r agora entram em pratos do Farmer''s Delight. Procure por &e@amcdelight&r no JEI.'
        ''
        'Objetivo: cozinhar um deles e clicar em &aConcluir&r.'
    ) }
) }
