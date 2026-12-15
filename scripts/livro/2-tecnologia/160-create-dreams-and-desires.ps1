@{ t = 'Create: Dreams and Desires'; g = 'Tecnologia'; icone = 'dndesires:freezing_sail'; sub = 'Velas, máquinas e milk-shakes'; m = @(
    @{ t = 'Velas especiais'; marco = $true; sub = 'Dreams and Desires'; d = @(
        'As &evelas catalisadoras&r dão processos novos ao vento do &eventilador revestido&r: congelar, lixar, ferver e mais.'
        ''
        'Coloque a vela na frente do ventilador para que o ar passe por ela e atinja os itens. Aperte &eR&r na vela para ver a receita.'
        ''
        'Objetivo: fazer a vela de congelar.'
    ); item = 'dndesires:freezing_sail'; p = 'create:white_sail'; n = 2 }
    @{ t = 'Vela de lixar'; depois = 'Velas especiais'; d = @(
        'A &evela de lixar&r faz o vento do ventilador lixar os itens que passam por ele.'
        ''
        'Objetivo: fazer a vela de lixar.'
    ); item = 'dndesires:sanding_sail' }
    @{ t = 'Vela de ferver'; depois = 'Vela de lixar'; opcional = $true; d = @(
        'A &evela de ferver&r faz o vento ferver o que passa por ele.'
        ''
        'Objetivo: fazer a vela de ferver.'
    ); item = 'dndesires:seething_sail' }
    @{ t = 'Prensa hidráulica'; depois = 'Velas especiais'; marco = $true; sub = 'Máquinas mais fortes'; d = @(
        'A &eprensa hidráulica&r e o &eventilador industrial&r são versões mais fortes das máquinas do Create.'
        ''
        'Objetivo: fazer a prensa hidráulica.'
    ); item = 'dndesires:hydraulic_press'; p = 'create:copper_casing'; n = 1 }
    @{ t = 'Ventilador industrial'; depois = 'Prensa hidráulica'; opcional = $true; d = @(
        'O &eventilador industrial&r sopra mais forte que o ventilador comum.'
        ''
        'Objetivo: fazer o ventilador industrial.'
    ); item = 'dndesires:industrial_fan' }
    @{ t = 'Motor Stirling'; depois = 'Velas especiais'; marco = $true; sub = 'Força e ferramentas'; d = @(
        'O &emotor Stirling&r gira com calor. É uma fonte de força pequena e simples.'
        ''
        'Objetivo: fazer o motor Stirling.'
    ); item = 'dndesires:stirling_engine'; p = 'create:iron_sheet'; n = 4 }
    @{ t = 'Furadeira de mão'; depois = 'Motor Stirling'; d = @(
        'A &efuradeira de mão&r quebra blocos rápido usando a força do Create.'
        ''
        'Objetivo: fazer a furadeira de mão.'
    ); item = 'dndesires:handheld_drill' }
    @{ t = 'Serra de mão'; depois = 'Furadeira de mão'; opcional = $true; d = @(
        'A &eserra de mão&r corta madeira rápido, no mesmo estilo da furadeira.'
        ''
        'Objetivo: fazer a serra de mão.'
    ); item = 'dndesires:handheld_saw' }
    @{ t = 'Milk-shake'; depois = 'Velas especiais'; marco = $true; sub = 'Comida'; d = @(
        'O Dreams and Desires tem &emilk-shakes&r. Misture no misturador e encha com o bico.'
        ''
        'Objetivo: fazer um milk-shake de baunilha.'
    ); item = 'dndesires:vanilla_milkshake'; p = 'minecraft:milk_bucket'; n = 1 }
) }
