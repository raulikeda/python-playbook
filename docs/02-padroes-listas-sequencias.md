# 2. Padrões sobre listas/sequências (o núcleo do playbook)

Esta é a seção que você vai consultar com mais frequência. Cada padrão
segue o mesmo cartão: **gatilho linguístico** (o que "acende a luz" no
enunciado), **esqueleto genérico** (a estrutura com buracos), **as duas
decisões-chave** (inicialização + atualização), **armadilha comum** e
**variação** (pra você treinar sozinho).

## Acumulador numérico (soma, produto, média, contagem total)

!!! note "Gatilho linguístico"
    "soma de...", "total de...", "produto de...", "média de..."

```python
acumulador = 0  # ou 1 para produto
for x in lista:
    acumulador = acumulador + x  # ou * x para produto
```

- **Inicialização**: `0` para soma/contagem, `1` para produto (o elemento
  neutro de cada operação).
- **Atualização**: combine o elemento atual com o acumulador via a
  operação (`+`, `*`).
- **Cuidado**: inicializar produto com `0` zera tudo — o elemento neutro
  da multiplicação é `1`, não `0`. Para média, não esqueça de dividir pelo
  `len(lista)` — e trate a lista vazia (divisão por zero) antes de dividir.
- **Treine**: "some só os números pares", "calcule o produto dos três
  primeiros elementos", "conte quantos elementos existem" (um acumulador
  que soma `1` a cada passo, independente do valor).

## Máximo/mínimo manual (com variações: posição, segundo maior, critério)

!!! note "Gatilho linguístico"
    "o maior...", "o menor...", "o valor máximo/mínimo...", "qual elemento tem mais..."

```python
maior = lista[0]
for x in lista:
    if x > maior:
        maior = x
```

- **Inicialização**: o primeiro elemento da lista (nunca `0` — veja o
  cuidado abaixo) — ou, se a lista puder vir vazia, trate esse caso à
  parte.
- **Atualização**: compare o elemento atual com o recorde; se superar,
  substitui.
- **Cuidado**: inicializar com `0` funciona por acaso quando todos os
  valores são positivos, mas falha silenciosamente com listas de
  negativos — sem gerar erro nenhum, só uma resposta errada.
- **Variações pra treinar**:
    - **Posição do máximo**: guarde também um índice `posicao_maior = 0` e
      atualize-o junto (é o próximo padrão desta lista).
    - **Segundo maior**: mantenha duas variáveis (`maior` e
      `segundo_maior`) e atualize as duas com cuidado na ordem certa.
    - **Máximo com critério**: em vez de comparar `x` diretamente, compare
      uma função de `x` (ex.: o nome mais longo, `len(nome) > len(maior)`).

## Contador condicional ("quantos elementos satisfazem X")

!!! note "Gatilho linguístico"
    "quantos...", "conte quantos...", "quantos alunos/números/palavras..."

```python
contador = 0
for x in lista:
    if condicao(x):
        contador = contador + 1
```

- **Inicialização**: `0`.
- **Atualização**: soma `1` **somente** quando a condição é satisfeita —
  não a cada iteração.
- **Cuidado**: se você colocar `contador += 1` fora do `if`, acaba
  contando todo mundo. Se usar `contador = 1` em vez de `+= 1`, perde a
  contagem anterior a cada passo.
- **Treine**: "quantos são pares", "quantos estão acima da média" (você
  vai precisar calcular a média antes — veja
  [decomposição de problemas](01-fundamentos-raciocinio.md#decomponha-problemas-compostos-em-subproblemas-conhecidos)).

## Flag/sentinela — existência ("existe algum...")

!!! note "Gatilho linguístico"
    "existe algum...", "há algum...", "pelo menos um..."

```python
encontrou = False
for x in lista:
    if condicao(x):
        encontrou = True
        break  # opcional, mas eficiente
```

- **Inicialização**: `False` — sua suposição de partida é "não existe".
- **Atualização**: vira `True` assim que **um** elemento satisfaz a
  condição; depois disso, o valor não deve mais mudar.
- **Cuidado**: se você reatribuir a flag a cada iteração
  (`encontrou = condicao(x)`), o resultado passa a depender só do
  **último** elemento, não de "algum" elemento — é o erro mais comum
  desse padrão.
- **Treine**: "existe algum número negativo?", "algum aluno tirou 10?".
  Use o `break` para parar assim que a resposta já é conhecida — não tem
  motivo pra continuar procurando.

## Flag/sentinela — universalidade ("todos satisfazem...")

!!! note "Gatilho linguístico"
    "todos os...", "todo elemento...", "nenhum..."

```python
todos_satisfazem = True
for x in lista:
    if not condicao(x):
        todos_satisfazem = False
        break
```

- **Inicialização**: `True` — sua suposição de partida é "sim, todos".
- **Atualização**: vira `False` assim que **um** elemento **não**
  satisfaz a condição.
- **Cuidado**: é fácil inverter a lógica e testar `condicao(x)` em vez de
  `not condicao(x)` — esse padrão é o espelho do de existência, e é comum
  confundir os dois no começo.
- **Treine**: "todos os números são positivos?", "nenhum aluno ficou
  abaixo de 5?" — reformule como negação e veja que dá no mesmo.

## Busca linear (primeiro elemento/posição que satisfaz condição)

!!! note "Gatilho linguístico"
    "o primeiro que...", "a posição do primeiro...", "encontre o elemento que..."

```python
resultado = None  # ou -1 se procurando índice
for i in range(len(lista)):
    if condicao(lista[i]):
        resultado = lista[i]  # ou i, se quiser a posição
        break
```

- **Inicialização**: um valor-sentinela que sinalize "não encontrado
  ainda" (`None`, `-1`, dependendo do contexto).
- **Atualização**: assim que encontra, guarde o valor/posição e **pare**
  — buscar o primeiro implica parar no primeiro.
- **Cuidado**: se você esquecer o `break`, o loop continua percorrendo e,
  dependendo da lógica, acaba sobrescrevendo com uma ocorrência posterior.
- **Treine**: peça a posição em vez do valor, ou vice-versa — é o mesmo
  esqueleto, só muda o que você guarda.

## Busca do último elemento que satisfaz condição

!!! note "Gatilho linguístico"
    "o último que...", "a posição do último..."

```python
resultado = None
for i in range(len(lista)):
    if condicao(lista[i]):
        resultado = lista[i]  # sem break!
```

- **Inicialização**: igual à busca do primeiro.
- **Atualização**: a diferença crucial é **não ter `break`** — o loop
  continua e cada nova ocorrência sobrescreve a anterior, garantindo que
  ao final sobra a última.
- **Cuidado**: é fácil copiar o padrão de "busca do primeiro" e deixar o
  `break` sem querer — se o resultado sempre bate com a primeira
  ocorrência em vez da última, é isso.
- **Treine**: percorra a lista de trás para frente
  (`reversed(lista)` ou `range(len(lista)-1, -1, -1)`) e use `break` —
  mesma resposta, esqueleto diferente. Existe mais de um caminho correto.

## Filtro (nova lista com subconjunto)

!!! note "Gatilho linguístico"
    "os elementos que...", "uma lista só com...", "remova os que não..."

```python
resultado = []
for x in lista:
    if condicao(x):
        resultado.append(x)
```

- **Inicialização**: lista vazia `[]`.
- **Atualização**: adicione o elemento **original** (sem transformar) à
  nova lista, só quando a condição é satisfeita.
- **Cuidado**: nunca modifique a lista original enquanto itera sobre ela
  (`lista.remove(x)` dentro do `for x in lista`) — isso pula elementos
  por causa de reindexação. Sempre construa uma lista nova.
- **Treine**: "mantenha só os pares", "remova as strings vazias". Compare
  com o padrão de mapeamento abaixo — são parecidos, mas não são a mesma
  coisa.

## Mapeamento/transformação (nova lista = função aplicada a cada elemento)

!!! note "Gatilho linguístico"
    "dobre cada...", "converta cada... para...", "uma lista com o quadrado de..."

```python
resultado = []
for x in lista:
    resultado.append(transformar(x))
```

- **Inicialização**: lista vazia `[]`.
- **Atualização**: adicione o resultado de uma **transformação** de `x`
  (não `x` em si) — toda posição da lista original gera uma posição na
  nova, sem exceção (ao contrário do filtro).
- **Cuidado**: é fácil confundir com filtro e colocar um `if` que não
  deveria estar lá, encolhendo a lista quando o esperado é preservar o
  tamanho.
- **Treine**: combine filtro + mapeamento ("dobre os valores pares") —
  perceba que um pode ficar dentro do `if` do outro.

## Comparação de vizinhos (sequência crescente? repetidos consecutivos?)

!!! note "Gatilho linguístico"
    "em ordem crescente", "dois elementos iguais seguidos", "a diferença entre elemento e o anterior"

```python
esta_ordenado = True
for i in range(1, len(lista)):
    if lista[i] < lista[i - 1]:
        esta_ordenado = False
        break
```

- **Inicialização**: depende do padrão combinado — aqui, uma flag
  booleana `True`, como no padrão de universalidade.
- **Atualização**: a particularidade deste padrão é o **índice começando
  em `1`**, comparando `lista[i]` com `lista[i - 1]` — o vizinho anterior.
- **Cuidado**: se você começar o `range` em `0`, vai acabar acessando
  `lista[-1]` sem perceber — isso compara o primeiro elemento com o
  **último** da lista (indexação negativa "por acidente"), não com nada.
- **Treine**: "existem dois elementos iguais consecutivos?" (troque a
  condição para `==`), "qual a maior diferença entre elementos
  consecutivos?" (combine com o acumulador de máximo sobre
  `lista[i] - lista[i-1]`).

## Acumulador emparelhado (índice + valor, ou duas métricas simultâneas)

!!! note "Gatilho linguístico"
    "em que posição está o maior...", "guarde o valor e onde ele está..."

```python
maior = lista[0]
posicao = 0
for i in range(len(lista)):
    if lista[i] > maior:
        maior = lista[i]
        posicao = i
```

- **Inicialização**: **duas** variáveis de estado inicializadas juntas e
  de forma consistente (o valor e sua posição/índice correspondente).
- **Atualização**: sempre que uma é atualizada, a outra também é —
  atualizar uma sem a outra é a fonte do erro mais comum aqui.
- **Cuidado**: é fácil atualizar `maior` mas esquecer de atualizar
  `posicao` no mesmo `if` — elas ficam dessincronizadas e a resposta fica
  errada só pra posição.
- **Treine**: guarde duas métricas independentes ao mesmo tempo (soma
  **e** contagem, por exemplo, para calcular a média sem duas passadas).

## Particionamento (separar em duas ou mais listas por critério)

!!! note "Gatilho linguístico"
    "separe em pares e ímpares", "divida em aprovados e reprovados"

```python
grupo_a = []
grupo_b = []
for x in lista:
    if condicao(x):
        grupo_a.append(x)
    else:
        grupo_b.append(x)
```

- **Inicialização**: uma lista vazia para **cada** grupo de destino.
- **Atualização**: um `if`/`else` (não dois `if`s separados) garante que
  todo elemento vá para exatamente um grupo.
- **Cuidado**: dá pra usar dois filtros independentes em duas passadas
  pela lista, mas é o dobro do trabalho — e esconde que é o mesmo padrão
  de decisão, só que com dois destinos.
- **Treine**: particionamento em três ou mais grupos (`if`/`elif`/`elif`/`else`).

## Contagem de ocorrências / frequência

!!! note "Gatilho linguístico"
    "quantas vezes cada... aparece", "a frequência de cada..."

```python
# sem dicionário: contar um valor específico
contador = 0
for x in lista:
    if x == alvo:
        contador += 1

# com dicionário: contar todos os valores de uma vez
frequencia = {}
for x in lista:
    if x in frequencia:
        frequencia[x] += 1
    else:
        frequencia[x] = 1
```

- **Inicialização**: `0` para um alvo específico; `{}` (dicionário vazio)
  para todas as frequências simultâneas.
- **Atualização**: no caso do dicionário, você precisa de um `if`/`else`
  (ou `.get(x, 0) + 1`) pra diferenciar "primeira vez que vejo este
  valor" de "já vi antes".
- **Cuidado**: `frequencia[x] += 1` direto, sem checar se `x` já é uma
  chave, dá `KeyError` na primeira ocorrência de cada valor.
- **Treine**: veja o tratamento completo com dicionários na
  [seção 7](07-padroes-dicionarios.md).

## Remoção de duplicatas manual

!!! note "Gatilho linguístico"
    "sem repetir", "só valores únicos", "elimine as duplicatas"

```python
sem_duplicatas = []
for x in lista:
    if x not in sem_duplicatas:
        sem_duplicatas.append(x)
```

- **Inicialização**: lista vazia — é ao mesmo tempo o resultado e o
  "histórico do que já foi visto".
- **Atualização**: só adicione `x` se ele ainda **não** está na lista de
  resultado.
- **Cuidado**: usar `x not in lista_original` (a lista de entrada) em vez
  de checar contra o resultado parcial não elimina nada — todo elemento
  está, por definição, na lista original.
- **Treine**: pense no custo desse algoritmo (`in` numa lista é lento
  para listas grandes) e compare depois com uma versão usando um `set`
  como registro de "já vistos".

## Inversão/reorganização manual (sem slicing mágico)

!!! note "Gatilho linguístico"
    "inverta a lista", "de trás para frente", sem usar `lista[::-1]`

```python
invertida = []
for i in range(len(lista) - 1, -1, -1):
    invertida.append(lista[i])
```

- **Inicialização**: lista vazia de destino.
- **Atualização**: percorra os **índices** de trás para frente e vá
  anexando na nova lista.
- **Cuidado**: é fácil errar os limites do `range` — esquecer o `-1`
  final faz o loop parar em `0` e nunca incluir o índice `0`.
- **Treine**: reorganize por outro critério (ex.: mova todos os pares
  para o início, mantendo a ordem relativa) — "reorganizar" é mais amplo
  que "inverter".

## Padrões com múltiplas listas paralelas (zip manual)

!!! note "Gatilho linguístico"
    "para cada nome e sua nota correspondente...", duas listas com mesmo tamanho, posições correspondentes

```python
for i in range(len(nomes)):
    print(nomes[i], notas[i])
```

- **Inicialização**: nenhuma variável de estado extra — o padrão em si é
  o **índice compartilhado**.
- **Atualização**: `i` avança uma vez, mas indexa em **duas ou mais**
  listas simultaneamente — a garantia (dada pelo enunciado) é que as
  listas têm o mesmo tamanho e estão alinhadas por posição.
- **Cuidado**: se você usar `for nome in nomes`, perde acesso ao índice —
  e sem índice não dá pra indexar a lista paralela correspondente.
- **Treine**: combine com acumulador ("some as notas de quem tem mais de
  18 anos", cruzando duas listas). Depois de entender por que precisa do
  índice, vale conhecer `zip()` como versão mais direta do mesmo padrão.

## Padrões de janela deslizante simples

!!! note "Gatilho linguístico"
    "comparado ao anterior", "a soma de cada três elementos seguidos"

```python
maior_soma = lista[0] + lista[1] + lista[2]
for i in range(len(lista) - 2):
    soma_atual = lista[i] + lista[i + 1] + lista[i + 2]
    if soma_atual > maior_soma:
        maior_soma = soma_atual
```

- **Inicialização**: a "janela" inicial (primeiros `k` elementos)
  calculada antes do loop.
- **Atualização**: em cada passo, a janela desliza uma posição — o limite
  do `range` precisa considerar o tamanho da janela (`len(lista) - k + 1`
  posições possíveis) pra não estourar o índice.
- **Cuidado**: iterar até `len(lista)` sem descontar o tamanho da janela
  causa `IndexError` perto do fim da lista.
- **Treine**: é o mesmo esqueleto da [comparação de
  vizinhos](#comparacao-de-vizinhos-sequencia-crescente-repetidos-consecutivos)
  com janela de tamanho 2 — perceber essa conexão ajuda a ver janela
  deslizante como generalização, não como padrão novo.
