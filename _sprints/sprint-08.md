---
title: Sprint-08
published: true
---

# Sprint 8

## Contexto

Até agora, as características dos sensores estão escritas no código e as leituras são introduzidas pelo teclado. Neste sprint, ambas passam a ser lidas de ficheiros.

O trabalho base é feito em dois passos, que devem ser concluídos por esta ordem:

1. ler a configuração dos sensores de um ficheiro, mantendo a leitura dos dados pelo teclado;
2. ler também os dados de um ficheiro.

Como trabalho extra, o nome do ficheiro de dados pode ser indicado na linha de comando.

Cada versão do programa deve ser guardada no git com a respetiva tag:

| Tag    | Configuração dos sensores | Dados |
| ------ | ------------------------- | ----- |
| `v8-1` | Lida de `sensores.csv`    | Introduzidos pelo teclado |
| `v8-2` | Lida de `sensores.csv`    | Lidos de um ficheiro, cujo nome é pedido ao utilizador |
| `v8-3` (extra) | Lida de `sensores.csv` | Lidos de um ficheiro, cujo nome é indicado na linha de comando |

## Requisitos

### Requisitos base

#### Passo 1 — Configuração dos sensores

O programa deve cumprir as especificações do Sprint 7, com as seguintes diferenças:

- a configuração dos sensores é lida de um ficheiro, deixando de estar escrita no código;
- a regra de contagem de leituras passa a ser explícita (requisito 8);
- a gama de funcionamento de cada sensor, que era um requisito adicional, passa a ser obrigatória.

**Leitura da configuração:**

1. A configuração é lida de um ficheiro CSV com o nome fixo `sensores.csv`. O separador de campos é `,` (vírgula) e o separador decimal é `.` (ponto).
2. A primeira linha do ficheiro é o cabeçalho `Nome,ganho,desvio,tMin,tMax`, que deve ser verificado. Se não estiver correto, o programa escreve uma mensagem de erro em `stderr` e termina.
3. Se o ficheiro não existir ou não tiver dados, o programa escreve um aviso em `stderr` e termina.
4. As linhas mal formatadas são descartadas, com um aviso em `stderr`.
5. Os avisos dos requisitos 3 e 4 ocupam uma única linha.
6. O número máximo de sensores é 10. Os dados para além do 10.º sensor são ignorados.

Com os sensores atuais, o ficheiro `sensores.csv` é o seguinte:

```text
Nome,ganho,desvio,tMin,tMax
TEMP1,260,-20,-10,190
TEMP2,250,-15,0,150
TEMP3,240,-10,-10,100
```

Este ficheiro pode ser descarregado aqui: [sensores.csv]({% link testes/sprint-08/sensores.csv %}).

**Tratamento das leituras:**

{:start="7"}
7. Mantêm-se as mensagens dos sprints anteriores:
   1. "Sensor desconhecido", se o sensor não constar da lista de sensores;
   2. "Linha inválida", se a linha não tiver a estrutura correta (`<char[]> <int> <int>`);
   3. "Valor fora da gama", se a temperatura for inferior a `tMin` ou superior a `tMax` desse sensor.
8. As leituras válidas e as que resultam em "Valor fora da gama" contam para o limite de leituras. As linhas que resultam em "Sensor desconhecido" ou "Linha inválida" não contam.
9. A verificação do sensor é feita antes da validação da linha. Por exemplo, `TEMP9 abc 500` resulta em "Sensor desconhecido" se não existir um sensor `TEMP9`, e em "Linha inválida" se existir.

O programa que cumpre estes requisitos deve ser guardado no git com a tag `v8-1`.

#### Passo 2 — Leitura dos dados

**Nota:** Este passo só deve ser iniciado após a conclusão com sucesso do passo 1.

1. Os dados são lidos de um ficheiro, deixando de ser introduzidos pelo teclado. O programa pede ao utilizador o nome do ficheiro. Se o ficheiro não existir, assinala esse facto e volta a pedir o nome.
2. O ficheiro de dados está em formato CSV. A primeira linha é o cabeçalho `sensor,instante,valor`, que deve ser verificado. Se não estiver correto, o programa escreve uma mensagem de erro em `stderr` e termina.
3. A leitura termina quando é encontrada uma linha com `FIM`, quando o ficheiro chega ao fim ou quando se atinge o limite de leituras. Para efeitos de teste, o limite mantém-se em 20 leituras.
4. Por cada leitura válida é escrita uma mensagem com o sensor, a temperatura e o instante, no formato `[SENSOR]: TEMP (t=INSTANTE)`. Por exemplo, a linha `TEMP2,1,433` produz:

   ```text
   [TEMP2]: 90.82 (t=1)
   ```

5. Mantêm-se as mensagens, a ordem de verificação e a regra de contagem do passo 1, mas a estrutura da linha passa a ser `<char[]>,<int>,<int>`.
6. No final, mantém-se o relatório do Sprint 7 (lista de leituras registadas e estatísticas por sensor).

O programa que cumpre estes requisitos deve ser guardado no git com a tag `v8-2`.

### Requisitos adicionais

**Nota:** Estes requisitos só devem ser implementados após a conclusão com sucesso dos requisitos base.

1. O nome do ficheiro de dados pode ser indicado na linha de comando.
2. Se o nome não for indicado na linha de comando, ou se o ficheiro indicado não existir, o programa reverte para o comportamento do passo 2 e pede o nome ao utilizador.
3. Os argumentos a mais são ignorados.

O programa que cumpre estes requisitos deve ser guardado no git com a tag `v8-3`.

## Exemplo

Nos exemplos seguintes, usa-se o ficheiro `sensores.csv` apresentado acima.

### Passo 1 — leituras pelo teclado

```text
TEMP1 1 234
39.47
TEMP9 abc 500
Sensor desconhecido
TEMP2 1 433
90.82
TEMP2 2 700
Valor fora da gama
TEMP2 abc 500
Linha inválida
FIM

Leituras registadas (sensor instante: valor -> temperatura):
TEMP1 1: 234 ->  39.47
TEMP2 1: 433 ->  90.82

Sensor TEMP1
Número de valores lidos: 1
Temperatura mínima:     39.47
Temperatura máxima:     39.47
Temperatura média:      39.47
Desvio-padrão:           0.00

Sensor TEMP2
Número de valores lidos: 1
Temperatura mínima:     90.82
Temperatura máxima:     90.82
Temperatura média:      90.82
Desvio-padrão:           0.00
```

### Passo 2 — leituras de um ficheiro

Ficheiro `dados.csv`:

```text
sensor,instante,valor
TEMP1,1,234
TEMP2,1,433
TEMP9,abc,500
TEMP1,2,238
TEMP2,2,700
TEMP2,abc,500
TEMP3,1,450
FIM
```

Execução, em que o ficheiro `leituras.csv` não existe:

```text
Nome do ficheiro de dados: leituras.csv
Ficheiro não encontrado
Nome do ficheiro de dados: dados.csv
[TEMP1]: 39.47 (t=1)
[TEMP2]: 90.82 (t=1)
Sensor desconhecido
[TEMP1]: 40.49 (t=2)
Valor fora da gama
Linha inválida
[TEMP3]: 95.57 (t=1)

Leituras registadas (sensor instante: valor -> temperatura):
TEMP1 1: 234 ->  39.47
TEMP2 1: 433 ->  90.82
TEMP1 2: 238 ->  40.49
TEMP3 1: 450 ->  95.57

Sensor TEMP1
Número de valores lidos: 2
Temperatura mínima:     39.47
Temperatura máxima:     40.49
Temperatura média:      39.98
Desvio-padrão:           0.51

Sensor TEMP2
Número de valores lidos: 1
Temperatura mínima:     90.82
Temperatura máxima:     90.82
Temperatura média:      90.82
Desvio-padrão:           0.00

Sensor TEMP3
Número de valores lidos: 1
Temperatura mínima:     95.57
Temperatura máxima:     95.57
Temperatura média:      95.57
Desvio-padrão:           0.00
```

### Requisitos adicionais — nome na linha de comando

Assumindo que o programa executável se chama `sensores`, o comando seguinte processa o ficheiro `dados.csv` sem pedir o nome ao utilizador:

```text
./sensores dados.csv
```
