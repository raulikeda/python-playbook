# python-playbook

Fonte do site (mkdocs) do **Playbook de Programação Python** — o mesmo
catálogo de padrões de raciocínio algorítmico do
[`python-playbook-professor`](https://github.com/raulikeda/python-playbook-professor),
só que escrito para ser lido **diretamente pelo aluno** (segunda pessoa,
sem instruções de "como ensinar isso"). Este README é para quem mantém o
material, não para quem estuda por ele.

## Relação com o `python-playbook-professor`

Os dois repositórios cobrem o mesmo conteúdo pedagógico (mesmos padrões,
mesma estrutura de cartão: gatilho → esqueleto → decisões-chave →
armadilha → variação), mas com público e voz diferentes:

| | `python-playbook-professor` | `python-playbook` (este repo) |
|---|---|---|
| Público | quem vai **ensinar** com o material | quem está **aprendendo** Python |
| Voz | terceira pessoa, meta ("o aluno costuma...", "peça para...") | segunda pessoa, direta ("você vai perceber...", "tente...") |
| Seção 11 | progressão pedagógica (como o professor desenha exercícios) | "Como praticar" (guia de autoestudo) |

Ao atualizar um padrão em um dos dois repositórios (corrigir um erro,
melhorar um exemplo), replique a mudança no outro — o conteúdo técnico
(código, armadilhas, gatilhos) deve continuar idêntico entre eles; só a
voz muda.

## Estrutura do repositório

```
mkdocs.yml          # config do site (tema, nav, extensões markdown)
docs/
  index.md          # página inicial
  01-...12-...md     # uma página por categoria/seção do playbook
requirements.txt    # versões pinadas de mkdocs e mkdocs-material
deploy.sh           # publica o site (mkdocs gh-deploy) na branch gh-pages
```

## Configurar o ambiente

```bash
pip install -r requirements.txt
```

## Rodar localmente

```bash
mkdocs serve
```

Abre em `http://localhost:8000` com live-reload a cada alteração em
`docs/` ou `mkdocs.yml`.

## Publicar

```bash
./deploy.sh
```

Builda o site e publica na branch `gh-pages` do remote `origin` via
`mkdocs gh-deploy --force` (GitHub Pages). É uma ação que afeta o
repositório remoto — rode conscientemente, não como parte de um script
automatizado sem revisão.

## Convenção de conteúdo

Todo padrão novo deve seguir o mesmo cartão usado em todas as seções 2 a
8: **gatilho linguístico**, **esqueleto genérico**, **as duas
decisões-chave** (inicialização + atualização), **cuidado** (o erro típico
do padrão) e **treine** (uma variação para o próprio aluno tentar sem
olhar a resposta). Ao adicionar uma frase-gatilho nova, replique também na
tabela de `docs/10-texto-ao-codigo.md` e no índice remissivo em
`docs/12-meta-apendices.md`.

## Adicionando uma seção nova

1. Criar `docs/NN-nome-da-secao.md` seguindo a convenção acima.
2. Adicionar a entrada correspondente em `nav:` no `mkdocs.yml`.
3. Rodar `mkdocs build --strict` antes de publicar — o modo estrito
   detecta links internos quebrados (inclusive anchors de seção com
   acento, que o slugify do mkdocs-material normaliza removendo
   acentuação e colapsando hífens repetidos — diferente do que se
   escreveria à mão).

## Disclaimer

Conteúdo gerado com a ajuda do Claude (Anthropic).

## Licença

MIT — ver [LICENSE](LICENSE).
