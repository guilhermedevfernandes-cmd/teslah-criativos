# Criativos de energia solar

Esta pasta produz e guarda os anúncios em vídeo do cliente de energia solar. O 3D sai do Blender. A montagem (texto na tela, legenda, trilha, corte) sai do HyperFrames. O arquivo final de cada anúncio fica em `criativos/<pasta>/entrega/`.

A régua é anúncio com cara de produtora. Nada genérico e nada com cara de IA.

## Antes de começar um criativo

1. Lê `briefing/cliente.md`. Campo vazio vira pergunta pro usuário. Número de economia, preço, prazo, garantia, potência e depoimento só entram se estiverem no briefing com a fonte.
2. Lê `marca/marca.md` e usa o logo, as cores e as fontes de `marca/`. Se a pasta estiver vazia, pede os arquivos antes de desenhar qualquer tela.
3. Cria a pasta do criativo com `ferramentas/novo-criativo.sh nome-do-criativo` e preenche o `roteiro.md` dela.
4. Mostra o roteiro e espera o ok antes de abrir o Blender.

## Etapas e a skill de cada uma

| Etapa | O que sai | Skills |
|---|---|---|
| Ângulo e roteiro | `roteiro.md` com gancho, cenas, texto e chamada | `ad-creative`, `copywriting`, `marketing-psychology`, `video`, `ads` |
| Direção | paleta, ritmo, linguagem de câmera, lista de planos | `motion-art-direction`, `shot-composition`, `color-motion` |
| Cena 3D | `.blend` em `blender/` | `blender-pro-workflow` primeiro, depois `blender-modeling`, `blender-hardsurface-modeling`, `blender-geometry-nodes`, `blender-materials` |
| Luz e clima | sol, céu, hora do dia | `blender-lighting`, `blender-lighting-lookdev`, `blender-time-of-day`, `blender-weather-fx` |
| Câmera e animação | movimento com motivo | `blender-cameras`, `blender-animation`, `blender-simulation`, `animation-principles`, `blender-film` |
| Checagem do 3D | folha de contato dos quadros | `animation-quality-gate`, `reference-look-calibration` |
| Render | sequência em `renders/` | `blender-rendering` |
| Montagem | composição em `motion/` | `hyperframes`, `hyperframes-cli`, `hyperframes-registry`, `logo-animation`, `beat-sync-editing` |
| Som | trilha, efeito, locução em `audio/` | `media-use` |
| Filmagem real do cliente | corte, cor, legenda | `video-use` |
| Variações pra teste | versões do mesmo anúncio | `ab-testing`, `ad-creative` |

A origem e os números de cada skill estão em `docs/skills.md`.

## Blender

- O Blender desta máquina é o 5.1.2. Controla a cena pelo MCP oficial do Blender (`mcp__blender__*`), com o Blender aberto e o add-on ligado.
- As skills `blender-core`, `blender-geometry-nodes`, `blender-hardsurface-modeling`, `blender-time-of-day`, `blender-weather-fx`, `blender-simulation` e `blender-lighting-lookdev` foram escritas pro Blender 5.3. Antes de usar um operador ou propriedade que elas citam, confere na documentação do MCP (`search_api_docs`) se existe no 5.1.
- A skill `blender-film` traz `tools/bridge.py`, que abre a porta 9876 e executa qualquer código Python que chegar nela. Não roda esse arquivo. O MCP oficial faz o mesmo trabalho.
- Trabalha em cópia. Antes de uma mudança grande, salva o `.blend` com a versão seguinte no nome (`cena_v02.blend`).
- Não apaga nem altera objeto que já existe na cena sem o usuário confirmar.

## O que tira a cara de IA

No 3D:
- Escala real em metros. Um módulo fotovoltaico residencial tem perto de 1,1 m por 2,3 m. A medida exata vem da ficha técnica do modelo que o cliente instala.
- Painel modelado com o que ele tem de verdade: moldura de alumínio, vidro com reflexo, células, barramentos, trilho de fixação e cabo. Placa azul lisa não passa.
- Material com imperfeição: poeira, marca de água, variação de rugosidade. Superfície perfeita denuncia.
- Luz com motivo. O sol tem hora e direção, e a sombra do telhado bate com ele. HDRI de céu real, sem luz chapada.
- Câmera que um operador conseguiria fazer: grua, drone, trilho, mão. Distância focal escolhida, profundidade de campo e motion blur ligados.
- Cor em AgX ou Filmic, com tratamento no fim. Nada estourado.

Na montagem:
- Uma ideia por anúncio. O gancho aparece nos 3 primeiros segundos.
- Texto na tela curto, na fonte da marca, dentro da área segura do formato.
- Corte no tempo da trilha. Efeito sonoro em cada movimento que tem peso.
- Transição com motivo. Sem zoom girando, sem glitch de enfeite, sem partícula solta.
- Sem banco de imagem genérico, sem pessoa gerada por IA, sem locução robótica.

Vídeo gerado por IA (Kling e parecidos) só com pedido do usuário, pra um plano específico, e avisando no roteiro qual plano é.

## Revisão antes de entregar

Nenhum vídeo sai no primeiro render.

1. Render de teste em baixa resolução e folha de contato com `animation-quality-gate`. Olha os quadros um a um.
2. Checagem do HyperFrames (`hyperframes-cli`) antes do render final da montagem.
3. Assiste o arquivo final inteiro com som. Confere texto, logo, área segura, duração e volume.
4. Só depois avisa o usuário, com o caminho do arquivo.

## Formatos de entrega

| Uso | Proporção | Tamanho | Observação |
|---|---|---|---|
| Reels, Stories, TikTok, Shorts | 9:16 | 1080 x 1920 | formato principal |
| Feed Meta | 4:5 | 1080 x 1350 | |
| Feed quadrado | 1:1 | 1080 x 1080 | |
| YouTube | 16:9 | 1920 x 1080 | |

MP4 em H.264 com áudio AAC, 30 quadros por segundo. No 9:16, texto e logo ficam fora de 14% do topo, 35% da base e 6% de cada lado, que é onde a interface do Reels cobre o vídeo. A especificação atual está no guia de anúncios da Meta: https://www.facebook.com/business/ads-guide. A câmera do Blender é enquadrada pensando no 9:16 e no 16:9 desde o animatic, pra não cortar o assunto na adaptação.

Nome do arquivo: `<criativo>_<proporcao>_<duracao>_v<versao>.mp4`. Exemplo: `telhado-ao-amanhecer_9x16_15s_v01.mp4`.

## Repositório

- O repositório é público. Tudo que entra aqui (briefing, marca, fotos do cliente, roteiro, render final) fica visível pra qualquer pessoa. Antes de salvar dado sensível do cliente (contrato, preço negociado, dado de cliente final), pergunta ao usuário.
- `.blend`, vídeo, áudio, EXR e HDR vão por Git LFS (regras no `.gitattributes`).
- `criativos/*/renders/` fica fora do git. Os quadros saem de novo do `.blend`.
- Asset de terceiro (modelo, HDRI, textura, trilha, efeito) entra em `biblioteca/` ou `audio-banco/` com a licença e a origem anotadas em `biblioteca/LICENCAS.md`. Sem licença anotada, não entra em anúncio.
- Commit e push só quando o usuário pedir.
- Texto pro usuário e copy de anúncio em português do Brasil, seguindo a regra de escrita sem cara de IA.
