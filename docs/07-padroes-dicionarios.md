# 7. Padrões com dicionários/estruturas (se aplicável ao seu curso)

Dicionários entram em cena quando o padrão precisa de **múltiplas chaves
simultâneas** — a diferença central em relação à seção 2 é que, em vez de
uma única variável de estado, o estado é uma coleção de pares
chave→valor.

## Contagem/frequência com dicionário

!!! note "Gatilho linguístico"
    "quantas vezes cada... aparece", "a frequência de cada..."

```python
frequencia = {}
for x in lista:
    if x in frequencia:
        frequencia[x] = frequencia[x] + 1
    else:
        frequencia[x] = 1
```

- **Inicialização**: dicionário vazio `{}`.
- **Atualização**: as **duas decisões-chave** de sempre, mas aplicadas
  por chave: "vi essa chave pela primeira vez → inicializo com 1" / "já
  vi essa chave → incremento". É por isso que o `if`/`else` (ou
  `.get(x, 0) + 1`) é obrigatório aqui, diferente de um acumulador único.
- **Cuidado**: `frequencia[x] += 1` sem o `if` anterior causa
  `KeyError` na primeira ocorrência de cada chave nova.
- **Treine**: use `frequencia.get(x, 0) + 1` como forma mais curta da
  mesma lógica — mas só depois que você já entende **por que** o
  `if`/`else` é necessário, pra não pular a etapa conceitual.

## Agrupamento (agrupar elementos por chave)

!!! note "Gatilho linguístico"
    "agrupe os alunos por turma", "separe as palavras por tamanho"

```python
grupos = {}
for item in lista:
    chave = calcular_chave(item)
    if chave in grupos:
        grupos[chave].append(item)
    else:
        grupos[chave] = [item]
```

- **Inicialização**: dicionário vazio `{}` — cada chave nova recebe uma
  **lista nova** com um único elemento.
- **Atualização**: se a chave já existe, `append` no valor (que é uma
  lista); se não existe, crie a chave com uma lista contendo só o item
  atual.
- **Cuidado**: `grupos[chave] = item` (sem colchetes) faz a chave guardar
  um único valor em vez de uma lista, quebrando o `.append()` da próxima
  vez que a mesma chave aparecer.
- **Treine**: é o [particionamento](02-padroes-listas-sequencias.md#particionamento-separar-em-duas-ou-mais-listas-por-criterio)
  generalizado — em vez de duas listas fixas (`grupo_a`/`grupo_b`), o
  número de grupos é descoberto dinamicamente pelas chaves que aparecem.

## Inversão de dicionário

!!! note "Gatilho linguístico"
    "dado o dicionário nome→matrícula, construa matrícula→nome"

```python
invertido = {}
for chave in original:
    valor = original[chave]
    invertido[valor] = chave
```

- **Inicialização**: dicionário vazio de destino.
- **Atualização**: para cada par `chave: valor` do original, crie o par
  espelhado `valor: chave` no novo dicionário.
- **Cuidado**: isso só funciona sem perda de informação se os
  **valores** do dicionário original forem únicos. Se dois nomes
  compartilham a mesma matrícula (o valor se repete), a inversão perde
  uma das entradas silenciosamente.
- **Treine**: se os valores **não** forem únicos, inverta para
  `valor: [lista de chaves]` (combinando com o padrão de
  [agrupamento](#agrupamento-agrupar-elementos-por-chave) acima) em vez
  de sobrescrever.

## Dicionário como "memória"/cache simples

!!! note "Gatilho linguístico"
    "evite recalcular um resultado já visto", "guarde o que já foi processado"

```python
cache = {}
def calcular(x):
    if x in cache:
        return cache[x]
    resultado = operacao_cara(x)
    cache[x] = resultado
    return resultado
```

- **Inicialização**: dicionário vazio, criado **fora** da função (ou
  passado por parâmetro), para persistir entre chamadas.
- **Atualização**: antes de calcular, cheque se a entrada já foi vista;
  se sim, devolva o valor guardado sem recalcular; se não, calcule,
  guarde no dicionário e só então devolva.
- **Cuidado**: criar o dicionário `cache = {}` **dentro** da função
  reseta o cache a cada chamada, perdendo o propósito inteiro do padrão.
- **Treine**: essa é a mesma ideia usada por trás de otimizações de
  recursão (memoização) — se você já viu recursão
  ([seção 6](06-padroes-recursao.md)), compare `fibonacci` com e sem
  cache para ver a diferença de desempenho.
