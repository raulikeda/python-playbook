# 8. Padrões com matrizes/listas de listas (se aplicável)

Matrizes são "listas de listas" — todo padrão daqui é, na essência, um
padrão da [seção 2](02-padroes-listas-sequencias.md) aplicado duas vezes:
uma vez para as linhas, outra para os elementos dentro de cada linha.

## Percurso linha/coluna

!!! note "Gatilho linguístico"
    "para cada linha da matriz...", "percorra todos os elementos"

```python
for linha in matriz:
    for elemento in linha:
        processar(elemento)

# ou, quando o índice importa:
for i in range(len(matriz)):
    for j in range(len(matriz[i])):
        processar(matriz[i][j])
```

- **Inicialização**: nenhuma variável de estado extra — o padrão em si é
  o **loop duplo aninhado**.
- **Atualização**: o loop de fora avança uma linha por vez; para cada
  linha, o loop de dentro avança um elemento por vez. Use a versão com
  índices (`i`, `j`) quando a posição importar (ex.: comparar
  `matriz[i][j]` com `matriz[j][i]`); use a versão direta (`for linha in
  matriz`) quando só o valor importar.
- **Cuidado**: não confunda `len(matriz)` (número de linhas) com
  `len(matriz[0])` (número de colunas da primeira linha) — em matrizes
  não-quadradas ou "irregulares" (linhas de tamanhos diferentes), assumir
  que todas as linhas têm o mesmo tamanho pode causar `IndexError`.
- **Treine**: percorra só a diagonal principal
  (`for i in range(len(matriz)): matriz[i][i]`) — "percurso" não precisa
  ser sempre a matriz inteira.

## Acumulador 2D

!!! note "Gatilho linguístico"
    "some todos os elementos da matriz", "qual o maior valor da matriz inteira"

```python
soma_total = 0
for linha in matriz:
    for x in linha:
        soma_total = soma_total + x
```

- **Inicialização**: igual ao [acumulador
  numérico](02-padroes-listas-sequencias.md#acumulador-numerico-soma-produto-media-contagem-total)
  da seção 2 — a única mudança é que agora o acumulador vive **fora dos
  dois loops** (fora do de linhas e fora do de colunas), não só fora de
  um.
- **Atualização**: acontece no loop mais interno, um elemento de cada
  vez — o loop externo não atualiza nada diretamente, só organiza por
  qual linha passar.
- **Cuidado**: reinicializar o acumulador dentro do loop externo
  (`soma_total = 0` a cada linha) por engano faz o resultado final
  refletir só a última linha em vez da matriz inteira.
- **Treine**: "soma por linha" (um resultado por linha — o acumulador
  reinicia a cada linha **de propósito**, e cada resultado vai para uma
  lista) vs. "soma da matriz inteira" (um único acumulador global) — bom
  par de exercícios para perceber quando reinicializar é certo ou
  errado.

## Transposição manual

!!! note "Gatilho linguístico"
    "troque linhas por colunas", sem usar bibliotecas

```python
linhas = len(matriz)
colunas = len(matriz[0])
transposta = []
for j in range(colunas):
    nova_linha = []
    for i in range(linhas):
        nova_linha.append(matriz[i][j])
    transposta.append(nova_linha)
```

- **Inicialização**: lista vazia para a matriz resultado; para cada nova
  linha da transposta, uma lista vazia temporária.
- **Atualização**: a "inversão" central deste padrão é que o loop
  externo percorre **colunas** (`j`) da matriz original para construir
  **linhas** da nova matriz, enquanto o loop interno percorre linhas
  (`i`) da original.
- **Cuidado**: trocar `matriz[i][j]` por `matriz[j][i]` sem também
  trocar a ordem dos loops não implementa a transposição — o índice
  sozinho não basta se a estrutura de construção não acompanhar.
- **Treine**: verifique se a matriz é quadrada
  (`len(matriz) == len(matriz[0])`) antes de transpor "no lugar" — mostra
  quando uma restrição do enunciado (seção 1) afeta se um atalho é
  seguro.

## Busca em matriz

!!! note "Gatilho linguístico"
    "encontre a posição (linha, coluna) de um valor na matriz"

```python
posicao = None
for i in range(len(matriz)):
    for j in range(len(matriz[i])):
        if matriz[i][j] == alvo:
            posicao = (i, j)
            break
    if posicao is not None:
        break
```

- **Inicialização**: `None` (ou outro sentinela), mesma lógica da
  [busca linear](02-padroes-listas-sequencias.md#busca-linear-primeiro-elementoposicao-que-satisfaz-condicao)
  — só que agora a posição é um **par** `(linha, coluna)`.
- **Atualização**: assim que encontra, guarde a posição como tupla.
- **Cuidado**: colocar `break` só no loop interno para de procurar na
  linha atual, mas o loop externo continua para a próxima linha e pode
  sobrescrever o resultado. Você precisa de um segundo `break` (ou uma
  flag) para interromper **os dois** loops.
- **Treine**: pense em por que sair de dois loops aninhados não é tão
  direto quanto sair de um só — é uma boa razão para extrair a busca
  para dentro de uma **função** ([seção 5](05-padroes-funcoes-decomposicao.md#retorno-antecipado-vs-acumulacao-ate-o-fim)),
  onde um `return` resolve o problema dos dois `break`s de uma vez.
