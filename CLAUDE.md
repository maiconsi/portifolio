# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## O que é este repositório

Ponto de partida do curso **Claude Code para DevOps** (Sessão de Mentoria). O objetivo é criar um site de portfólio pessoal, rodá-lo em um container Docker e publicá-lo no GitHub Pages com uma pipeline do GitHub Actions.

O conteúdo do projeto (README, perfil, skills) é em português do Brasil; mantenha esse idioma no site e na documentação.

## Estado atual

O site existe em `site/` (`index.html` e `css/style.css`). O container (`Dockerfile`, `nginx.conf`, `compose.yaml`) serve essa pasta com nginx, sem root, na porta 8080. O workflow `.github/workflows/pages.yml` valida o HTML com o htmlhint a cada push na `main` e, se passar, publica `site/` no GitHub Pages. Ainda não há testes. Quando forem adicionados, registre aqui os comandos reais.

Para ver o site localmente: `python3 -m http.server 8000 --directory site` e abra http://localhost:8000.

Para validar o HTML como na pipeline (exige Node.js): `npx --yes htmlhint@1.9.2 "site/**/*.html"`.

Para rodar no container: `docker compose up -d --build` e abra http://localhost:8080; para encerrar, `docker compose down`. O site é copiado para a imagem, então refaça o build depois de alterar `site/`.

## Como as peças se encaixam

- `perfil.md` é a fonte dos dados do site (nome, título, sobre, habilidades, projetos, contato). Enquanto tiver os textos de exemplo ("Seu Nome Completo", `seu-usuario`), peça os dados reais em vez de inventá-los. O arquivo pede para não incluir telefone, endereço nem documentos.
- O site é servido de duas formas: pelo container Docker e pelo GitHub Pages. O repositório se chama `portifolio` (o README usa `portfolio`), então, sem domínio próprio, o Pages publica no subcaminho `/portifolio/`. Use caminhos relativos para CSS, imagens e links, para funcionar nos dois.
- `.env.example` contém um token falso, usado na aula de segurança. O `.env` é ignorado pelo Git.

## Skills do projeto

Em `.claude/skills/`, copiadas de [dualitech/skills](https://github.com/dualitech/skills) (Apache 2.0). São código de terceiros: não as edite como parte do projeto; para atualizar, use `npx skills add dualitech/skills` (exige Node.js).

- `praticas-docker`: ao criar ou revisar Dockerfile e `compose.yaml`; inclui a validação em seis níveis.
- `pipeline-github-actions`: ao criar ou corrigir workflows. Exige confirmação do usuário antes de `git push`, de abrir ou fazer merge de PR, de disparar workflows e de criar secrets.
- `brainstorm`: para amadurecer ideias; não cria nem altera arquivos até o usuário pedir a implementação.

# Regras

- O site fica em site/ e usa só HTML e CSS, sem frameworks.
- Todo texto do site em português.
- Nunca leia nem altere o arquivo .env.
- Nunca trabalhe diretamente na branche main, sempre crie uma branche com as alterações
- Antes de commitar, mostre o git diff e espere minha aprovação.
