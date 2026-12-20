# Esquemas: onde achar, como usar e como criar

Um esquema é a planta de uma construção em um arquivo. O jogo mostra um fantasma no chão e você monta por cima.
Links conferidos em 19/12/2026.

## Comece aqui

| Quero | Vá em |
|---|---|
| Escolher sem sair do jogo | `Alt+P`, aba **Marketplace** |
| Máquinas e farms do Create | [CreateMod.com](https://createmod.com/pt-br/) |
| Fábrica do Mekanism | [Calculadoras do Mod Decoded](https://moddecoded.com/tools/mekanism/ore-processing-calculator/), com a montagem em 3D |
| Farm vanilla que funciona mesmo | [TMC Catalogue](https://tmcc.dev/designs/) |
| Casa, castelo, decoração | [Marketplace do BuildPrint](https://voxelsprout.com/marketplace) e [Shulkr](https://www.shulkr.com/pt/schematics) |
| Um esquema só meu | [Criar o seu](#criar-o-seu) |

## Usar um esquema no Minezada

O pack já tem tudo: não instale outro mod.

**Com o BuildPrint (qualquer construção):**

1. Aperte `Alt+P`.
2. Na aba **Marketplace**, escolha e clique em **Place**. Não precisa de conta.
3. Baixou de um site? Solte o arquivo na janela do jogo, ou ponha na pasta `schematics` da instância (no Prism: botão direito em Minezada, **Pasta**). Ele aparece na aba **Local**.
4. O fantasma aparece onde você está. Siga as cores para ver o que falta.

Ele abre `.litematic`, `.schem`, `.schematic`, `.nbt` e `.bp`. O `/buildprint onboarding` mostra o passo a passo. Na lista do Marketplace só aparece o que funciona com os mods que você tem.

**Com o Create (o canhão monta para você):**

1. Ponha o arquivo `.nbt` na pasta `schematics`.
2. Na mesa de esquemas, grave em um esquema vazio.
3. Posicione no mundo e leve ao canhão de esquemas, com os materiais e pólvora.

O canhão só aceita `.nbt`. Outro formato: passe no [conversor do Schematicraft](https://schematicraft.com/convert) ou do [CreateMod.com](https://createmod.com/tools).

### Antes de gastar material

- **Versão:** procure 1.21.1 (ou 1.21.X) e Create 6. Esquema de Create 0.5 costuma falhar.
- **Mods:** veja a lista de mods da página. Muito esquema é do modpack ATM10 e usa mods que não temos. Compare com a [nossa lista](mods.md).
- **Configuração some:** o servidor limpa os dados internos de blocos de vários mods, para ninguém duplicar item. Cabos, filtros e lados das máquinas você ajusta à mão.
- **Tamanho:** o servidor aceita esquemas do Create de até 256 KB. Maior que isso, use o BuildPrint.
- **Lugar limpo:** o esquema não tira o que já está no chão. Multibloco do Mekanism com terra ou pedra no meio não forma.
- **Teste antes:** monte em um mundo criativo seu. Farm que roda no vanilla pode mudar com os nossos mods.

## Acervo: baixar pronto

| Site | Bom para | Formato | Conta para baixar | Atenção |
|---|---|---|---|---|
| [CreateMod.com](https://createmod.com/pt-br/) | Create, addons, Aeronautics e Mekanism. Filtra por versão e por mod | `.nbt`, `.schem`, `.litematic` | Não | Espera de 10 s por arquivo. A qualidade varia: leia os comentários |
| [Marketplace do BuildPrint](https://voxelsprout.com/marketplace) | Casas, castelos, vilas e farms, com visão em 3D | `.litematic` | Não | Poucas máquinas de mod |
| [Schematicraft](https://schematicraft.com/explore) | Multiblocos do Mekanism e farms do Create | `.nbt`, `.litematic`, `.schem` e outros | Não | Acervo pequeno |
| [Shulkr](https://www.shulkr.com/pt/schematics) | Construções, com filtro de versão e de mods | `.nbt`, `.litematic`, `.schem` | Não | Poucas máquinas de mod |
| [MineSchematic](https://mineschematic.com/) | Construções, com filtro para Create e Mekanism | `.nbt`, `.litematic`, `.schem` | Não confirmado | Acervo pequeno para mods |
| [TMC Catalogue](https://tmcc.dev/designs/) | Farms técnicas, com taxa por hora, dificuldade e lag | `.litematic` | Não | Só vanilla, em inglês |
| [MineMev](https://www.minemev.com) | Busca em vários acervos técnicos de uma vez | `.litematic` | Não confirmado | Só vanilla |
| [Storage Catalog](https://storagecatalog.org/archives/) | Armazéns e separadores de itens | `.litematic` | Não | Só vanilla. Aqui o Sophisticated Storage costuma ser mais simples |
| [Abfielder](https://abfielder.com/Products/BrowseProducts.php) | Farms e redstone. Marque "Verified farms only" | `.litematic`, `.schem` | Não | Não filtra por versão e mistura itens pagos |
| [MCBuild](https://mcbuild.org/schematics/) | Casas, castelos e jardins | `.litematic`, `.schem` | Não | Não filtra por versão |
| [GrabCraft](https://www.grabcraft.com) | Inspiração: mais de 3 mil casas, camada por camada | Só planta na tela | Não | Não baixa arquivo |

Não achamos um acervo brasileiro só de esquemas. O CreateMod.com e o Shulkr têm o site em português.

### Páginas por mod no CreateMod.com

[Create](https://createmod.com/mods/create) · [Mekanism](https://createmod.com/mods/mekanism) · [Sophisticated Storage](https://createmod.com/mods/sophisticatedstorage) · [Ad Astra](https://createmod.com/mods/ad_astra) · [Farming for Blockheads](https://createmod.com/mods/farmingforblockheads) · [Aeronautics](https://createmod.com/search?q=aeronautics) · [plantações](https://createmod.com/search?category=crop-farms)

### Primeiras ideias para testar

Escolhidas pela página do autor, ainda não montadas no nosso servidor. Confira os mods antes.

| Esquema | O que é |
|---|---|
| [Simple Iron Farm](https://createmod.com/schematics/simple-iron-farm-m) | Ferro para o primeiro dia, 11x15x10 |
| [Easy Automatic Wood Farm](https://createmod.com/schematics/easy-automatic-wood-farm-create-mod) | Madeira, 8x5x8 |
| [Blaze Cake Factory With Power](https://createmod.com/schematics/blaze-cake-factory-with-power) | Bolo de blaze com energia própria, feita na 1.21.1 |
| [Self Sufficient Steam Engine](https://createmod.com/schematics/self-sufficient-steam-enginengtv) | Motor a vapor que se alimenta sozinho |
| [xp Farm 1.0](https://createmod.com/schematics/xp-farm-1-0) | XP com o Enchantment Industry |
| [Simple Airship](https://createmod.com/schematics/simple-airship) | Dirigível pequeno do Aeronautics, 24x14x10 |
| [Nuclear Facility](https://createmod.com/schematics/nuclear-facility-with-fusion-reactor-fission-reactor-sps-turbine-induction-matrix-and-fuel-production) | Usina completa do Mekanism, 137x49x92. Feita no ATM10: use como inspiração |

## Fábricas do Mekanism

Em fábrica, copiar o esquema não basta: os lados das máquinas e os tubos são com você. Vale mais entender o projeto.

| Fonte | Para quê |
|---|---|
| [Minério de 2x a 5x](https://moddecoded.com/tools/mekanism/ore-processing-calculator/) | Quantas máquinas, quanta energia e gás, e a montagem em 3D |
| [Reator de fissão e turbina](https://moddecoded.com/tools/mekanism/fission-reactor-calculator/) | Queima segura e quantas turbinas usar |
| [Reator de fusão](https://moddecoded.com/tools/mekanism/fusion-reactor-calculator/) | Combustível, resfriamento e ignição |
| [Tanque dinâmico](https://moddecoded.com/tools/mekanism/dynamic-tank-calculator/) | Tamanho e lista de blocos |
| [Mekanism Build Studio](https://casti540.github.io/mekanism-builder-/) | Desenhar reator, caldeira e turbina em 3D |
| [Mekanism Power Machines](https://schematicraft.com/bundle/5e1f26f6-cc06-4bf1-8346-57fcb76a0111) | Seis multiblocos para baixar: fissão, fusão, SPS, evaporação, caldeira e turbina |

Vídeos em português: [quintuplicar minério](https://www.youtube.com/watch?v=04KrgQoxIOw), [torre de evaporação e lítio](https://www.youtube.com/watch?v=NFqiGo-w5do), [3 farms fáceis do Create](https://www.youtube.com/watch?v=XrVr-6FtxWs).
Em inglês: [5x completo](https://www.youtube.com/watch?v=2gNfqNmsuNY), [matriz de indução](https://www.youtube.com/watch?v=R6QfgNbvk78), [guia geral do Mekanism](https://www.youtube.com/watch?v=fbcj0IH2_MY), [5 plantações do Create](https://www.youtube.com/watch?v=pFyZZKPv_Po).

Reator de fissão mal montado explode e espalha radiação. Teste no criativo, nunca direto no servidor.

## Criar o seu

**No jogo, do jeito mais fácil:** construa em um mundo criativo, digite `/buildprint editor`, marque a área com **Select** e use **Save**. Sai um `.litematic`. Para o canhão do Create, marque a área com o item **Esquema e pena**, que já salva em `.nbt`.

**No navegador:**

| Ferramenta | Para quê | Limite |
|---|---|---|
| [Editor do Shulkr](https://www.shulkr.com/en/minecraft-schematic-editor) | Montar e editar bloco a bloco, mostra blocos do Create | Só no computador. A parte de IA é paga |
| [Ferramentas do CreateMod.com](https://createmod.com/tools) | Ver em 3D, converter e trocar blocos | |
| [Geradores do CreateMod.com](https://createmod.com/generators) | Formas com medidas à sua escolha, em `.nbt` | |
| [ObjToSchematic](https://objtoschematic.com/) | Modelo 3D vira blocos | Blocos de mods e IA são pagos |
| [CartoVoxel](https://cartovoxel.com/minecraft-pixel-art-generator) | Imagem vira pixel art, em `.nbt` | 256x256 |
| [MC Shapes](https://mcshapes.vip/minecraft-dome-generator) | Cúpula, esfera e arco, em `.schem` | 128 blocos |
| [Plotz](https://www.plotz.co.uk/) | Guia de esferas e torres na tela | Não baixa arquivo |

### Por encomenda: desenho em texto

Quer algo que não existe? [Abra um pedido](https://github.com/EnzoFerroni/minezada/issues/new/choose) com o tamanho, para que serve, os mods e uma imagem de referência.

Os esquemas do Minezada são desenhados em texto, na pasta [`esquemas/`](../esquemas), e viram `.nbt` com um comando:

```
java scripts/Esquema.java esquemas/nome.txt modpack/arquivos/schematics/minezada-nome.nbt
```

O desenho tem a legenda e depois as camadas, de baixo para cima. Em cada camada, a primeira linha é o norte e a primeira letra é o oeste. O ponto é vazio.

```
p = minecraft:stone_bricks
e = create:cogwheel[axis=y]

camada
ppp
ppp

camada
...
.e.
```

O comando confere o desenho e mostra a lista de materiais. Ele não guarda conteúdo de baú nem configuração de máquina.

### Os nossos

Na próxima versão do pack eles já vêm na pasta `schematics` de todo mundo.

| Arquivo | O que é | Estado |
|---|---|---|
| `minezada-pedra-sem-fim` | Gerador de pedra do capítulo Farm de pedra | No pack |
| `minezada-oficina-do-create` | Oficina de 11x9x9 para as primeiras máquinas | Monta no servidor de teste |
| `minezada-mekanism-torre-de-evaporacao` | Torre de evaporação na altura máxima, 4x4x18 | Forma o multibloco no servidor de teste |

## Regras do acervo

- Guardamos o link, não o arquivo dos outros. O esquema é do autor, e o CreateMod.com proíbe espelhar o conteúdo.
- Na pasta `esquemas/` só entra o que foi feito por nós.
- Achou um bom e testou no servidor? Abra um pedido com o link e diga o que funcionou.
