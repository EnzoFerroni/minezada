@{ t = 'Create: viagem e motores'; g = 'Tecnologia'; icone = 'create_hypertube:hypertube'; sub = 'Tubos, motores, equipamentos e chocolate'; m = @(
    @{ t = 'Mais Create'; marco = $true; mod = @('hypertube'); sub = 'Comece por aqui'; d = @(
        'Este capítulo junta addons que usam as mesmas engrenagens do Create: &etubos de viagem&r, &emotores a combustível&r, &eequipamentos&r e uma &efábrica de chocolate&r.'
        ''
        'Escolha um ramo e siga por ele. Eles não dependem um do outro.'
        ''
        'Quando terminar de ler, clique em &aConcluir&r.'
    ) }
    @{ t = 'Hypertube'; depois = 'Mais Create'; marco = $true; sub = 'Create: Hypertubes'; d = @(
        'O &ehypertube&r é um tubo que leva jogadores em alta velocidade.'
        ''
        'Coloque um tubo, clique nele com o botão direito segurando outro tubo e coloque o segundo. Os dois se ligam.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 hypertube.'
    ); item = 'create_hypertube:hypertube' }
    @{ t = 'Entrada do tubo'; depois = 'Hypertube'; d = @(
        'A &eentrada&r é por onde você entra no tubo. Ela precisa girar a pelo menos &e16 RPM&r. Quanto mais rápido gira, mais rápida é a viagem.'
        ''
        'Objetivo: fazer 1 entrada de hypertube.'
    ); item = 'create_hypertube:hypertube_entrance' }
    @{ t = 'Acelerador'; depois = 'Entrada do tubo'; d = @(
        'O &eacelerador&r aumenta a velocidade de quem passa. Clique nele com o botão direito para trocar para o modo freio.'
        ''
        'Objetivo: fazer 1 acelerador de hypertube.'
    ); item = 'create_hypertube:hypertube_accelerator' }
    @{ t = 'Motor a diesel'; depois = 'Mais Create'; marco = $true; sub = 'Create: Diesel Generators'; d = @(
        'O &emotor a diesel&r queima combustível líquido e gera força de rotação para as suas máquinas.'
        ''
        'Aperte &eW&r no item para ver como ligar.'
        ''
        'Objetivo: fazer 1 motor a diesel.'
    ); item = 'createdieselgenerators:diesel_engine' }
    @{ t = 'Tampa de bacia'; depois = 'Motor a diesel'; d = @(
        'A &etampa de bacia&r fecha a bacia do Create e transforma líquidos e itens em outros líquidos, como os combustíveis feitos de plantas.'
        ''
        'Objetivo: fazer 1 tampa de bacia.'
    ); item = 'createdieselgenerators:basin_lid' }
    @{ t = 'Motor grande'; depois = 'Motor a diesel'; opcional = $true; d = @(
        'O &emotor grande&r gera mais força que o comum.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 motor a diesel grande.'
    ); item = 'createdieselgenerators:large_diesel_engine' }
    @{ t = 'Exoesqueleto'; depois = 'Mais Create'; marco = $true; sub = 'Create Stuff ''N Additions'; d = @(
        'O &eexoesqueleto de andesito&r é um peitoral com peças do Create. Ele é o primeiro dos equipamentos deste addon.'
        ''
        'Segure &eCtrl&r no item para ler o que ele faz.'
        ''
        'Objetivo: fazer 1 exoesqueleto de andesito.'
    ); item = 'create_sa:andesite_exoskeleton_chestplate' }
    @{ t = 'Tanque de combustível'; depois = 'Exoesqueleto'; d = @(
        'Vários equipamentos deste addon gastam combustível ou água. Os &etanques&r pequenos, médios e grandes guardam esse estoque.'
        ''
        'Objetivo: fazer 1 tanque de combustível pequeno.'
    ); item = 'create_sa:small_fueling_tank' }
    @{ t = 'Broca portátil'; depois = 'Tanque de combustível'; d = @(
        'A &ebroca portátil&r é uma ferramenta de mineração movida pelas peças do Create.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 broca portátil.'
    ); item = 'create_sa:portable_drill' }
    @{ t = 'Gancho'; depois = 'Exoesqueleto'; d = @(
        'O &egancho&r puxa você até um lugar. Segure &eCtrl&r no item para ler como usar.'
        ''
        'Objetivo: fazer 1 gancho.'
    ); item = 'create_sa:grapplin_whisk' }
    @{ t = 'Ímã de cobre'; depois = 'Exoesqueleto'; d = @(
        'O &eímã de cobre&r faz parte dos equipamentos do addon. Segure &eCtrl&r no item para ler o que ele faz.'
        ''
        'Objetivo: fazer 1 ímã de cobre.'
    ); item = 'create_sa:copper_magnet' }
    @{ t = 'Cacau em pó'; depois = 'Mais Create'; marco = $true; sub = 'Create Confectionery'; d = @(
        'Aqui começa a &efábrica de chocolate&r. As máquinas do Create transformam cacau em &epó&r e &emanteiga&r.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: ter 1 cacau em pó.'
    ); item = 'create_confectionery:cocoa_powder' }
    @{ t = 'Manteiga de cacau'; depois = 'Cacau em pó'; d = @(
        'A &emanteiga de cacau&r entra nos chocolates do addon.'
        ''
        'Aperte &eU&r nela, no JEI, para ver tudo o que dá para fazer.'
        ''
        'Objetivo: ter 1 manteiga de cacau.'
    ); item = 'create_confectionery:cocoa_butter' }
    @{ t = 'Barra de chocolate'; depois = 'Manteiga de cacau'; d = @(
        'Derreta, misture e molde: no fim da linha sai uma &ebarra de chocolate&r.'
        ''
        'Objetivo: fazer 1 barra de chocolate inteira.'
    ); item = 'create_confectionery:full_chocolate_bar' }
    @{ t = 'Marshmallow'; depois = 'Cacau em pó'; d = @(
        'O &emarshmallow&r pode ganhar cobertura de chocolate.'
        ''
        'Aperte &eR&r no item, no JEI, para ver a receita.'
        ''
        'Objetivo: fazer 1 marshmallow.'
    ); item = 'create_confectionery:marshmallow' }
    @{ t = 'Biscoito de gengibre'; depois = 'Cacau em pó'; opcional = $true; d = @(
        'A massa de gengibre vira &ebiscoito&r e também blocos para construir uma casa de doce.'
        ''
        'Objetivo: fazer 1 biscoito de gengibre.'
    ); item = 'create_confectionery:gingerbread' }
    @{ t = 'Cinzel mecânico'; depois = 'Mais Create'; sub = 'Rechiseled: Create'; d = @(
        'O &ecinzel mecânico&r troca o desenho dos blocos sozinho, em uma linha de produção.'
        ''
        'Objetivo: fazer 1 cinzel mecânico.'
    ); item = 'rechiseledcreate:mechanical_chisel' }
) }
