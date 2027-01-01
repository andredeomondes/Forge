<div align="center">

# Forge

**Formação de AI Engineer orientada a projetos, com um app desktop que guia
cada sessão de estudo.**

TypeScript no produto (API, regras, MCP, React) e Python no cérebro de IA
(agente, RAG, memória, evals). O **ForgeOS** abre a próxima missão, roda os
testes, registra o progresso e sincroniza tudo pelo Git.

![Linux](https://img.shields.io/badge/Linux-suportado-fcc624?logo=linux&logoColor=black)
![Windows](https://img.shields.io/badge/Windows-suportado-0078d4?logo=windows&logoColor=white)
![Tauri](https://img.shields.io/badge/Tauri-2-24c8db?logo=tauri&logoColor=white)
![React](https://img.shields.io/badge/React-19-61dafb?logo=react&logoColor=black)
![TypeScript](https://img.shields.io/badge/TypeScript-5-3178c6?logo=typescript&logoColor=white)
![Node.js](https://img.shields.io/badge/Node.js-24-3c873a?logo=nodedotjs&logoColor=white)
![Python](https://img.shields.io/badge/Python-3-3776ab?logo=python&logoColor=white)
![Testes](https://img.shields.io/badge/suíte_de_sistema-171_passando-2f9c6e)

</div>

![ForgeOS: exercício de JavaScript aberto na IDE integrada, com explorador da trilha e terminal](docs/screenshots/forgeos-ide.png)

## Sumário

- [Por que o Forge existe](#por-que-o-forge-existe)
- [Destaques](#destaques)
- [Telas](#telas)
- [Instalação](#instalação)
- [Primeiros passos](#primeiros-passos)
- [A trilha](#a-trilha)
- [Estado atual](#estado-atual)
- [Como funciona uma unidade](#como-funciona-uma-unidade)
- [Sincronização entre computadores](#sincronização-entre-computadores)
- [Arquitetura](#arquitetura)
- [Desenvolvimento](#desenvolvimento)
- [Estrutura do repositório](#estrutura-do-repositório)
- [Stack](#stack)
- [Documentação](#documentação)
- [Créditos](#créditos)

## Por que o Forge existe

Cursos ensinam tópicos soltos; o trabalho real pede projetos inteiros. O Forge
organiza a formação em torno de dois produtos que crescem junto com o estudo:
o **TicketAtlas** (API de chamados em TypeScript, interface em React e um
cérebro de IA em Python) e o **App de treino** (agente ponta a ponta em
produção). Cada unidade tem missões com testes automatizados, dicas
progressivas e reflexão, e cada avanço fica registrado como evidência.

> Concluir a trilha não transforma ninguém automaticamente em pleno.
> Senioridade também exige experiência real, responsabilidade em produção e
> colaboração. O objetivo é desenvolver competências compatíveis com um AI
> Engineer pleno, com evidência em projeto
> ([níveis por evidência](docs/curriculum/definicao-de-niveis.md)).

## Destaques

- **App desktop nativo** em Tauri 2 e Rust, com a API Node embutida. Não
  precisa instalar Node para usar.
- **Navegação por terminal**: cada tela é um diretório (`cd /trilha`,
  `cd /unidade/js-13`), com autocompletar no `Tab`, abas e explorador lateral.
- **IDE integrada** (CodeMirror) com lint, autocomplete, execução de código e
  console.
- **Testes por missão**: `test` roda `node --test` só no exercício aberto, com
  execução restrita ao workspace.
- **Trilha paralela de DSA**: programação competitiva em C++, 644 sessões em
  14 etapas, com aulas e listas da Maratona UFMG.
- **Progresso versionado**: sessões, reflexões, revisões e resumos vão para o
  Git e se mesclam entre computadores sem conflito.
- **CLI** com os mesmos recursos para quem prefere o terminal do sistema.

## Telas

| Início | Trilha |
| --- | --- |
| ![Tela inicial com os atalhos da trilha, séries de aulas e opcionais](docs/screenshots/forgeos-inicio.png) | ![Trilha com as fases da formação e o XP de cada uma](docs/screenshots/forgeos-trilha.png) |
| **Unidade** | **DSA** |
| ![Unidade 13 com a lista de missões e o status de cada teste](docs/screenshots/forgeos-unidade.png) | ![Trilha de programação competitiva em C++ com as sessões da Etapa 1](docs/screenshots/forgeos-dsa.png) |
| **Série de aulas** | **Pauta da unidade** |
| ![Série de JavaScript com as unidades concluídas marcadas](docs/screenshots/forgeos-conteudo.png) | ![Pauta da Unidade 13 com aula e roteiro de carrossel](docs/screenshots/forgeos-aula.png) |

## Instalação

### Linux

Testado no Arch Linux (Omarchy/Hyprland). Instale as dependências do sistema,
o [Node.js 24+](https://nodejs.org) e o [Rust estável](https://rustup.rs):

```bash
# Arch / Manjaro
sudo pacman -S --needed webkit2gtk-4.1 gtk3 libappindicator-gtk3 librsvg base-devel

# Debian / Ubuntu
sudo apt install libwebkit2gtk-4.1-dev libgtk-3-dev libayatana-appindicator3-dev librsvg2-dev build-essential

# Fedora
sudo dnf install webkit2gtk4.1-devel gtk3-devel libappindicator-gtk3-devel librsvg2-devel
```

Depois clone, instale as dependências e rode o instalador:

```bash
git clone https://github.com/andredeomondes/Forge.git
cd Forge
npm ci
./scripts/install-linux.sh
```

O script compila o app em modo release e instala em `~/.local`: o binário
`forgeos` em `~/.local/bin`, o ícone e a entrada no menu de aplicativos. Para
remover, rode `./scripts/install-linux.sh --uninstall`.

### Windows

Requer Node.js 24+, Rust estável, as Build Tools do Visual Studio (MSVC v143 e
Windows 11 SDK) e o WebView2.

```powershell
npm ci
npm run build:desktop
```

O instalador NSIS fica em `src-tauri/target/release/bundle/nsis/`.

### Primeira abertura

Na primeira vez, o ForgeOS pede a pasta raiz do checkout (a que tem o
`package.json`). As aulas, os exercícios e o banco `.forge/forge.db` ficam
nessa pasta. O runner de Python usa o Python do sistema; Java e SQL usam as
ferramentas locais (`mvn`, Docker).

## Primeiros passos

Tudo no ForgeOS é um caminho. Digite no terminal da parte de baixo:

| Comando | O que faz |
| --- | --- |
| `cd /trilha` | fases da formação e XP |
| `cd /unidade/js-13` | abre uma unidade e lista as missões |
| `cd <missão>` e `ide` | abre o exercício na IDE |
| `test` | roda os testes da missão aberta |
| `hint 1` | revela a primeira dica (até 3) |
| `reflect 4 <texto>` | fecha a unidade com reflexão e confiança |
| `cd /algoritmos` | sessão de DSA do dia |
| `cd /semana` | metas semanais por frente |
| `map` | mapa de todas as telas |
| `help` | ações disponíveis no diretório atual |

`Tab` completa caminhos, `Ctrl K` busca qualquer conteúdo e `?` mostra os
atalhos de teclado.

## A trilha

Fonte da verdade: [`trilha.json`](docs/curriculum/trilha.json). Ritmo de
10 h por semana em sessões de 2 h, com DSA em paralelo e 20 minutos de inglês.

| Nível | Fases |
| --- | --- |
| **LV1** JavaScript, TypeScript e ambiente | JavaScript · Ambiente e Web · TypeScript |
| **LV2** TicketAtlas · API | Node e HTTP · SQL e PostgreSQL · TicketAtlas API · NestJS e Fastify · Design e testes · Cache e mensageria · TS aplicado |
| **LV3** TicketAtlas · Interface | HTML, CSS e DOM · React com TS · Qualidade web |
| **LV4** IA no TicketAtlas | Fundamentos de IA · Python · Matemática e ML · Cérebro de IA (RAG) · Agentes, MCP e evals |
| **LV5** Production Engineering | Linux · CI/CD · Terraform · Observabilidade · Performance · DR e FinOps · App de treino · Produção |
| **LV6** Advanced Engineering (sem prazo) | Postgres avançado · Mensageria · Zero-downtime · Segurança · Capacidade · SRE · System design · Arquitetura · Liderança · Gates finais |
| **Paralela** Fundamentos de computação | C · Sockets e redes · SO e arquitetura · Algoritmos e matemática discreta |

Ementa de IA em [`ai-engineering.md`](docs/curriculum/ai-engineering.md),
projetos em [`projects/README.md`](projects/README.md) e níveis de carreira no
[ADR 0008](docs/adr/0008-niveis-por-evidencia-era-ia.md).

## Estado atual

Retrato de 2027-01-01. O estado oficial fica em [`PROGRESS.md`](PROGRESS.md)
(mentoria) e em `.forge/forge.db` (marcações do app).

| Frente | Situação |
| --- | --- |
| LV1 · JavaScript | 12 de 27 unidades concluídas; Unidade 13 (classes e protótipos) em andamento |
| LV1 · TypeScript | Próximo passo: `ts-01`, depois a primeira fatia do TicketAtlas em `ts-09` |
| DSA em C++ | Etapa 1 · Fundamentos, sessões 1 e 2 concluídas |
| LV2 em diante | Catalogados; conteúdo completo entra quando o bloco se aproxima |

## Como funciona uma unidade

```text
ler a aula → responder as perguntas iniciais → resolver as missões
→ rodar o teste de cada missão → dica 1/2/3 só se travar
→ fechar a unidade com reflexão → revisar em 2, 7 e 30 dias
```

- Tudo fica aberto: unidades, fases e projetos podem ser feitos em qualquer
  ordem.
- O gate é conquista, não bloqueio: suíte verde, reflexão de 30+ caracteres e
  confiança 3 ou mais rendem um selo (★).
- A autonomia registra a dica mais alta revelada. Não é nota.

Regras completas em [`LEARNING_CONTRACT.md`](LEARNING_CONTRACT.md).

## Sincronização entre computadores

O ForgeOS usa o próprio repositório para manter o progresso igual em todas as
máquinas:

- Ao abrir e a cada minuto, traz as mudanças do outro computador e mescla com o
  banco local.
- Ao salvar, grava `progress/forge-state.json`, faz um commit
  `sync: progresso do Forge` e envia. O código dos exercícios salvos vai junto.
- Edições simultâneas são mescladas registro a registro (o mais recente vence).
  Um merge driver no `.gitattributes` evita conflito até num `git pull` manual.
- Suas mudanças no código do Forge nunca entram no commit automático; o envio
  espera enquanto houver commits seus pendentes.

O selo no canto inferior direito mostra o estado. Para desligar, inicie com
`FORGE_SYNC=0`. O repositório é público: reflexões e notas ficam visíveis no
GitHub.

## Arquitetura

```text
ForgeOS (Tauri · Rust)
  ├── janela WebView ── React 19 + Vite (tools/forge-web/src)
  │        │ invoke (token por sessão)
  │        ▼
  └── sidecar Node 24 ── API Express (tools/forge-web/server.js)
                           ├── currículo: Markdown, missions.json, trilha.json
                           ├── runner: node --test restrito ao workspace
                           ├── SQLite local (.forge/forge.db, node:sqlite)
                           └── git-autosync → progress/forge-state.json
```

O executor não aceita caminhos vindos da interface: a unidade é localizada no
currículo e o teste precisa estar dentro do workspace. Detalhes em
[`forge-web-local.md`](docs/architecture/forge-web-local.md) e
[`src-tauri/README.md`](src-tauri/README.md).

## Desenvolvimento

```bash
npm ci
npm run forge:desktop   # app desktop com hot reload
npm run forge:web       # mesma interface no navegador, em http://127.0.0.1:4310
```

| Comando | Para quê |
| --- | --- |
| `npm test` | testes da unidade ativa |
| `npm run test:unit -- js-02` | testes de uma unidade |
| `npm run test:system` | suíte das ferramentas do Forge |
| `npm run test:dsa` | sessão de DSA |
| `npm run lint` · `typecheck` · `format` | qualidade do código |
| `npm run build:desktop` | build do app (instalador no Windows) |
| `npm run sql:up` · `sql:down` · `sql:test` | PostgreSQL em Docker |
| `npm run forge -- status` | CLI (`log`, `focus`, `test`, `hint`, `review`, `export`…) |

## Estrutura do repositório

```text
exercises/      unidades por linguagem (JavaScript, TypeScript, Node, SQL, DSA, Java)
projects/       TicketAtlas, App de treino e demais projetos da trilha
labs/           laboratórios (http, database, node-runtime, queues, security, observability)
assessments/    gates de fase, code review, debugging, system design e entrevistas
docs/           currículo (trilha.json), aulas, arquitetura e ADRs
src-tauri/      app desktop (Rust)
tools/          forge-cli, forge-core, forge-sql e forge-web
scripts/        instalador Linux e utilitários
progress/       estado sincronizado entre computadores
```

Mapa detalhado em [`docs/REPOSITORY_MAP.md`](docs/REPOSITORY_MAP.md).

## Stack

| Camada | Tecnologia |
| --- | --- |
| Desktop | Tauri 2 e Rust, com Node.js como sidecar |
| Interface | React 19, Vite 8, Tailwind CSS 4, CodeMirror 6, xterm.js |
| API | Node.js 24 (ES Modules) e Express 5 |
| Persistência | SQLite local (`node:sqlite`) e estado em JSON versionado |
| Exercícios | JavaScript, TypeScript, SQL, Python, C++ e Java |
| Testes | `node --test`, runner próprio de C++/Python e Maven |
| Qualidade | ESLint, Prettier e TypeScript |

## Documentação

| Documento | Conteúdo |
| --- | --- |
| [`PROGRESS.md`](PROGRESS.md) | estado narrativo e próxima sessão |
| [`ROADMAP.md`](ROADMAP.md) | fases completas da formação |
| [`LEARNING_CONTRACT.md`](LEARNING_CONTRACT.md) | método, mentoria e comandos (`INICIAR`, `DICA_1/2/3`, `SIMULAR_PR`…) |
| [`SKILLS_MATRIX.md`](SKILLS_MATRIX.md) | estado de cada competência |
| [`STUDY_LOG.md`](STUDY_LOG.md) | diário de sessões |
| [`docs/adr/`](docs/adr/README.md) | decisões de arquitetura e de currículo |
| [`docs/README.md`](docs/README.md) | índice da documentação |

## Créditos

- Sprites: [16x16 DungeonTileset II](https://0x72.itch.io/dungeontileset-ii), por 0x72 (CC0).
- Molduras, barras e ícones de slot: [RPGUI](https://github.com/RonenNess/RPGUI), por Ronen Ness (Zlib).
- Ícones: [Lucide](https://lucide.dev) (ISC).
- Fontes: Jersey 10 e VT323 (SIL Open Font License).

Detalhes em [`tools/forge-web/src/public/CREDITS.md`](tools/forge-web/src/public/CREDITS.md).
