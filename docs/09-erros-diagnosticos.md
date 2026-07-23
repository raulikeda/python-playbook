# 9. Erros e diagnósticos

Esta seção não ensina padrões novos — é um catálogo de referência para
quando algo dá errado no seu código. A ideia é treinar você a ir do
**sintoma** que você está vendo até a **causa** provável, em vez de
reescrever tudo do zero a cada erro.

## Catálogo de erros conceituais comuns por padrão

| Padrão | Erro típico | Por quê acontece |
|---|---|---|
| Máximo/mínimo manual | Inicializar com `0` em vez do primeiro elemento | Funciona por acaso com listas só de positivos; falha com negativos |
| Contador condicional | Incrementar fora do `if` | Conta todos os elementos, não só os que satisfazem a condição |
| Produto acumulado | Inicializar com `0` em vez de `1` | `0` é o elemento neutro da soma, não da multiplicação — zera tudo |
| Flag de existência | Reatribuir a flag a cada iteração (`flag = condicao(x)`) | O resultado passa a depender só do último elemento, não de "algum" |
| Busca do primeiro | Esquecer o `break` | Loop continua e pode sobrescrever o resultado com uma ocorrência posterior |
| Filtro | Modificar a lista original durante a iteração (`.remove()`) | Reindexação faz o loop pular elementos |
| Comparação de vizinhos | Começar o `range` em `0` em vez de `1` | Acaba comparando o primeiro elemento com o último (índice `-1`) sem perceber |
| Dicionário de frequência | `dic[chave] += 1` sem checar existência antes | `KeyError` na primeira ocorrência de cada chave nova |
| Recursão | Caso base ausente ou inalcançável | `RecursionError` — a recursão nunca converge para o caso trivial |
| Loop `while` sentinela | Ler o valor só uma vez, antes do loop | Loop infinito: a condição nunca muda porque o valor nunca é atualizado |
| Mutação durante iteração | Alterar tamanho da coleção (`append`/`remove`) dentro de um `for` sobre ela mesma | Comportamento imprevisível — a coleção que o `for` está percorrendo muda "debaixo dos pés" do loop |

Se você caiu em algum desses, releia o cartão completo do padrão
correspondente nas seções [2](02-padroes-listas-sequencias.md),
[3](03-padroes-strings.md) e [7](07-padroes-dicionarios.md).

## Como debugar "na mão" — traçar tabela de estado

Antes de sair colocando `print()`s aleatórios, monte a mesma tabela de
execução da
[seção 1](01-fundamentos-raciocinio.md#trace-a-execucao-na-mao-antes-de-codar),
só que agora **preenchendo com os valores reais** que o seu código
produz, e comparando com o que você esperava:

| iteração | variável | valor esperado | valor real | bateu? |
|---|---|---|---|---|
| 1 | `acumulador` | 5 | 5 | ✅ |
| 2 | `acumulador` | 8 | 0 | ❌ — aqui está o bug |

Assim que uma linha não bate, o erro está **naquela** atualização — não
precisa reler o programa inteiro, só a linha de código que atualiza
aquela variável específica.

## Sintomas → causa provável

| Sintoma | Checklist de causas prováveis |
|---|---|
| Loop infinito | (1) você esqueceu de atualizar a variável de controle? (2) a atualização não caminha na direção da condição de parada? (3) você leu o valor novo só uma vez, fora do loop? |
| Resultado sempre `0`/`False`/vazio | (1) inicialização em variável errada, sobrescrita antes do loop terminar? (2) condição do `if` nunca é satisfeita (erro de comparação, ex.: `=` em vez de `==`)? |
| `IndexError` | (1) `range` com limite errado (off-by-one)? (2) índice negativo inesperado? (3) você assumiu que todas as linhas de uma matriz têm o mesmo tamanho? |
| `KeyError` | (1) você acessou uma chave de dicionário sem checar `in` antes? (2) span de chaves incompleto após uma atualização parcial? |
| Resultado quase certo, "off by one" | (1) `range(len(x))` vs `range(len(x) - 1)`? (2) `<` vs `<=` na condição de parada? (3) você confundiu índice com contagem (posição 0 vs "primeiro elemento")? |
| Funciona no exemplo do enunciado, falha em outro caso | (1) o exemplo testado tinha uma característica especial (só positivos, lista não-vazia, sem duplicatas) que escondia o bug? Volte às restrições da [seção 1](01-fundamentos-raciocinio.md#leia-o-enunciado-em-tres-perguntas) |

## Erros de "índice vs valor"

Um dos erros mais comuns: usar o **índice** onde o enunciado pede o
**valor**, ou vice-versa.

```python
# pede "o maior valor", devolve a posição por engano
maior = 0
for i in range(len(lista)):
    if lista[i] > lista[maior]:
        maior = i
print(maior)      # bug: imprime a posição, não o valor
print(lista[maior])  # correto
```

- **Como identificar**: releia o enunciado e sublinhe se a pergunta é
  "qual é o maior valor" (resposta = um valor da lista) ou "em que
  posição está o maior valor" (resposta = um índice). É o
  [mesmo padrão base](02-padroes-listas-sequencias.md#acumulador-emparelhado-indice-valor-ou-duas-metricas-simultaneas),
  mas a variável que você retorna no final é diferente.
- **Cuidado**: guardar o índice durante o loop (útil quando você quer
  reaproveitar a posição depois) e esquecer de fazer `lista[indice]` na
  hora de exibir/retornar o valor correspondente é um deslize comum.
