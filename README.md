# Teslah Criativos

Produção e arquivo dos anúncios em vídeo do cliente de energia solar. O 3D é feito no Blender, a montagem no HyperFrames, e o trabalho é conduzido pelo Claude Code com as skills que estão em `.claude/skills/`.

## Preparar a máquina

1. Git LFS, uma vez por máquina:

```bash
git lfs install
```

2. Clonar, com o GitHub CLI já logado (`gh auth login`):

```bash
gh repo clone guilhermedevfernandes-cmd/teslah-criativos
```

3. Programas:
   - Blender 5.1 ou mais novo, com GPU pro Cycles.
   - ffmpeg (`brew install ffmpeg`).
   - Node 22 ou mais novo, pro HyperFrames.
   - Claude Code (terminal ou aplicativo).
4. MCP do Blender: instalar a extensão oficial do Blender no Claude, abrir o Blender e ligar o add-on MCP. Sem isso o Claude não enxerga a cena.
5. Abrir esta pasta no Claude Code. As skills e as regras (`CLAUDE.md`) carregam sozinhas.

## Pastas

```
briefing/        dados do cliente, oferta, público, campanha
marca/           logo, cores, fontes, fotos e vídeos reais do cliente
referencias/     anúncios de referência
biblioteca/      assets 3D de uso comum (modelos, HDRI, texturas, materiais) e licenças
audio-banco/     trilhas e efeitos de uso comum
criativos/       uma pasta por anúncio
  _modelo/       molde copiado a cada criativo novo
ferramentas/     scripts do projeto
docs/            pesquisa e registro das skills
.claude/skills/  as 35 skills do projeto
```

Dentro de cada criativo:

```
roteiro.md   gancho, cenas, texto, dados e aprovações
blender/     cenas .blend
motion/      composição do HyperFrames
audio/       trilha, efeitos e locução deste anúncio
renders/     quadros renderizados (fora do git)
entrega/     arquivos finais, um por formato
```

## Fazer um criativo

Criar a pasta:

```bash
ferramentas/novo-criativo.sh telhado-ao-amanhecer
```

Depois, no Claude Code, pedir o anúncio. Exemplo: "roteiro de 15 segundos pro criativo telhado-ao-amanhecer, ângulo conta de luz". O Claude lê o briefing, escreve o roteiro, espera a aprovação e só então abre o Blender. As etapas e a skill de cada uma estão no `CLAUDE.md`.

Antes do primeiro criativo, preencher `briefing/cliente.md` e `marca/marca.md` e colocar logo e fontes em `marca/`.

## Trabalhar em equipe

- O repositório é público. Contrato, preço negociado e dado de cliente final ficam fora daqui.
- Uma pessoa por `.blend` de cada vez. Arquivo do Blender não aceita merge. Avisa no grupo antes de abrir e faz push ao terminar.
- Versão no nome do arquivo (`cena_v01.blend`, `cena_v02.blend`) em vez de sobrescrever.
- `renders/` não vai pro git. O arquivo final em `entrega/` vai, por LFS.
- O LFS tem cota de armazenamento e de banda no plano do GitHub. Se o repositório crescer muito, os finais antigos podem ir pra um drive e sair daqui.
- Asset de terceiro só entra com a licença anotada em `biblioteca/LICENCAS.md`.
- Chave de API (ElevenLabs, HeyGen e outras) fica em variável de ambiente ou em `.env`, que está no `.gitignore`.

## Skills

A lista, a origem, os números e a auditoria de segurança estão em [docs/skills.md](docs/skills.md). As skills seguem sob a licença dos repositórios de origem, com o texto em [docs/licencas](docs/licencas/README.md).
