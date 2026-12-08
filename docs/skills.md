# Skills do projeto

Pesquisa feita em 8 de dezembro de 2026. Estrelas, licença e data vêm da API do GitHub. Instalações vêm do diretório skills.sh (`npx skills find`). Cada skill foi instalada em `.claude/skills/` e a versão exata está travada em `skills-lock.json`.

## O que entrou

| Repositório | Estrelas | Licença | Último push | Skills instaladas |
|---|---|---|---|---|
| [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) | 97.386 | Apache-2.0 | 08/12/2026 | `hyperframes`, `hyperframes-cli`, `hyperframes-registry`, `media-use` |
| [coreyhaines31/marketingskills](https://github.com/coreyhaines31/marketingskills) | 65.141 | MIT | 06/12/2026 | `ad-creative`, `ads`, `video`, `copywriting`, `marketing-psychology`, `ab-testing` |
| [browser-use/video-use](https://github.com/browser-use/video-use) | 32.039 | MIT | 08/10/2026 | `video-use` |
| [EL4CTEO/blender-skills](https://github.com/EL4CTEO/blender-skills) | 5.237 | MIT | 07/12/2026 | `blender-core`, `blender-geometry-nodes`, `blender-hardsurface-modeling`, `blender-time-of-day`, `blender-weather-fx`, `blender-simulation`, `blender-lighting-lookdev` |
| [mromidev/claude-blender-skills](https://github.com/mromidev/claude-blender-skills) | 328 | MIT | 25/10/2026 | `blender-film` |
| [iart-ai/motion-design-skills](https://github.com/iart-ai/motion-design-skills) | 311 | MIT | 08/12/2026 | `motion-art-direction`, `animation-principles`, `shot-composition`, `beat-sync-editing`, `color-motion`, `logo-animation` |
| [RobLe3/cc-blender-skill](https://github.com/RobLe3/cc-blender-skill) | 233 | MIT | 12/10/2026 | `blender-pro-workflow`, `blender-modeling`, `blender-materials`, `blender-lighting`, `blender-cameras`, `blender-animation`, `blender-rendering`, `animation-quality-gate`, `text-to-blender`, `reference-look-calibration` |

São 35 skills de 7 repositórios.

## Por que cada uma

**HyperFrames (HeyGen).** É o repositório de vídeo por código mais usado hoje: `motion-graphics` dele tem 514,9 mil instalações no skills.sh. Monta o anúncio em HTML e renderiza em MP4, com um registro de cerca de 450 blocos prontos (títulos, legendas, transições). Aqui ele recebe a sequência renderizada no Blender e põe texto, logo, legenda e som por cima. `media-use` cuida de trilha, efeito sonoro, locução e transcrição.

**Marketing Skills (Corey Haines).** `ad-creative` é a skill de anúncio mais instalada do diretório (164,8 mil), e `video` tem 112,7 mil. Servem pro ângulo, o gancho, o texto e as variações de teste. `ads` ajuda a decidir canal e estrutura de campanha.

**video-use.** Corta filmagem real pelo terminal: tira silêncio e erro de fala, trata cor e queima legenda. Entra quando o cliente mandar vídeo de obra, depoimento ou drone. A transcrição usa uma chave da ElevenLabs.

**Blender Skills (EL4CTEO).** O pacote de Blender com mais estrelas. Foi escrito pro Blender 5.3, e a máquina tem o 5.1.2, então cada chamada de API precisa ser conferida antes. Entraram as skills que o outro pacote não cobre: geometry nodes (fileira de painéis, telhado), modelagem de superfície dura, hora do dia (posição do sol), clima, simulação e acerto de luz.

**cc-blender-skill (RobLe3).** Escrito pro Blender 5.x, com 3 a 6 mil instalações por skill. É a base do trabalho no Blender: ordem de montagem da cena, modelagem, material PBR, luz, câmera, animação e render. `animation-quality-gate` gera folha de contato e reprova animação com tremor, enquadramento ruim ou silhueta instável. Os dois pacotes têm skills chamadas `blender-animation` e `blender-rendering`. Ficaram as do RobLe3, que batem com a versão instalada.

**claude-blender-skills (Mr omi).** `blender-film` é o passo a passo real de um plano cinematográfico de 10 segundos, com os scripts usados: storyboard, câmera, passe de realismo, lente, otimização de render. Serve de referência de processo.

**Motion Design Skills (iart).** Fundamentos de motion: direção de arte, princípios de animação, composição de plano, corte na batida, cor em movimento e animação de logo. Não dependem de ferramenta.

## Segurança

O instalador roda a auditoria do skills.sh em cada skill. O resultado e o que foi conferido à mão:

- `media-use` saiu com risco crítico em um dos três verificadores (passou no Gen, aviso no Socket, reprovou no Snyk). O código fala com HeyGen, Google, ElevenLabs, OpenAI, Groq, Freesound, Pixabay e Openverse, que são os serviços de mídia que ele oferece, e manda telemetria de uso pro PostHog. Pra desligar a telemetria: `npx hyperframes telemetry disable`. Chave de API fica em variável de ambiente, nunca no repositório.
- `blender-film` saiu com um alerta. O arquivo `tools/bridge.py` abre a porta 9876 em 127.0.0.1 e executa o Python que chegar nela, sem autenticação. O `CLAUDE.md` proíbe rodar esse arquivo. O controle do Blender é pelo MCP oficial.
- `blender-lighting-lookdev`, `hyperframes`, `hyperframes-cli`, `hyperframes-registry`, `ad-creative`, `ads` e `video` saíram com risco médio, por chamarem comando de terminal ou citarem serviços externos.
- As outras 26 saíram como seguras e de risco baixo.
- Uma busca por `curl | sh`, `base64 -d`, `os.system`, acesso a `~/.ssh` e chaveiro não achou nada fora dos pontos acima.

## O que ficou de fora

| Opção | Números | Motivo |
|---|---|---|
| [remotion-dev/skills](https://github.com/remotion-dev/skills) | 8.993 estrelas | Faz o mesmo papel do HyperFrames. O Remotion cobra licença de empresa com mais de 3 pessoas (remotion.dev/license), e o repositório das skills não declara licença. |
| [AgriciDaniel/claude-ads](https://github.com/AgriciDaniel/claude-ads) | 11.631 estrelas | É voltado a operar conta de anúncio em 12 plataformas. O foco aqui é produzir o criativo. Vale instalar se a equipe quiser auditar campanha por aqui. |
| mbfinotti/advertising-skills | 27 mil instalações, 5 estrelas | Os dois números não batem. Sem confiança na fonte. |
| [ahujasid/mcp-for-blender](https://github.com/ahujasid/mcp-for-blender) | 37.876 estrelas, GPL-3.0 | É o MCP da comunidade. O MCP oficial do Blender já está conectado. |
| [whaleyxbt/claude-motion](https://github.com/whaleyxbt/claude-motion) | 1.126 estrelas | Som e checagem de quadro em cima do Remotion. |
| [charlie947/motion-graphics-skills](https://github.com/charlie947/motion-graphics-skills) | 950 estrelas | Motion de lançamento de software, também em Remotion. |
| Pacotes de vídeo gerado por IA (Higgsfield, Seedance, Kling) | de 500 a 600 estrelas | O pedido é fugir da cara de IA. O MCP do Kling segue disponível pra um plano pontual, com aprovação. |

## Manutenção

Instalar as skills depois de clonar (elas já vêm no repositório, isto só confere com a trava):

```bash
npx skills@latest install
```

Atualizar pra versão mais nova de cada repositório:

```bash
npx skills@latest update -p
```

Adicionar uma skill nova ao projeto:

```bash
npx skills@latest add dono/repositorio --skill nome-da-skill -a claude-code --copy -y
```

Depois de atualizar ou adicionar, lê o que mudou antes de fazer o commit. Skill roda com a permissão toda do agente.
