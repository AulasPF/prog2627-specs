---
title: Sprint 08
parent: Testes
published: true
---

# Testes do Sprint 08

## Descarregar os testes

O script [`obter-testes.sh`](https://aulaspf.github.io/prog2627-specs/testes/sprint-08/obter-testes.sh) descarrega todos os ficheiros de teste deste sprint para a pasta `testes/sprint-08`, e o script `testar.sh` para a pasta `testes`. Na pasta onde está o código do programa, execute:

```text
curl -O https://aulaspf.github.io/prog2627-specs/testes/sprint-08/obter-testes.sh
bash obter-testes.sh
```

O script é só uma lista de comandos `curl`, um por ficheiro. Abra-o num editor para ver o que faz.

## O ficheiro `sensores.csv`

O programa lê o ficheiro `sensores.csv` da pasta em que é executado. Copie para essa pasta o ficheiro com os sensores atuais:

```text
cp testes/sprint-08/sensores.csv sensores.csv
```

Também o pode descarregar sozinho:

```text
curl -O https://aulaspf.github.io/prog2627-specs/testes/sprint-08/sensores.csv
```

Os dois comandos substituem o `sensores.csv` que já exista na pasta.

Os resultados indicados nesta página assumem um limite máximo de **20 leituras**.

## Passo 1 — Configuração dos sensores (`v8-1`)

### Testes de sprints anteriores

Com o `sensores.csv` atual, os testes do Sprint 07 devem dar os resultados indicados na página desse sprint para os requisitos adicionais:

```text
./testes/testar.sh testes/sprint-07
```

### Testes das leituras

As leituras são lidas do teclado, por isso cada teste é usado por redirecionamento:

```text
./programa < testes/sprint-08/passo-1/teste-01.txt
```

| Ficheiro | Objetivo | Resultado esperado |
| -------- | -------- | ------------------ |
| `teste-01.txt` | O exemplo do enunciado. | 2 leituras válidas, 1 "Sensor desconhecido", 1 "Valor fora da gama" e 1 "Linha inválida". |
| `teste-02.txt` | O sensor é verificado antes do resto da linha: os mesmos erros com um sensor desconhecido e com um sensor conhecido. | 4 "Sensor desconhecido", 3 "Linha inválida" e 1 leitura válida. |
| `teste-03.txt` | Regra de contagem: "Valor fora da gama" conta para o limite; "Sensor desconhecido" e "Linha inválida" não contam. | Termina após 20 leituras contadas: 14 válidas (7 de `TEMP1` e 7 de `TEMP3`) e 6 fora da gama. Aparecem também 7 "Sensor desconhecido" e 7 "Linha inválida". |

Os ficheiros `teste-04.txt` e `teste-05.txt` são usados com outras configurações, como se indica a seguir.

### Testes da configuração

A pasta `config` tem outros ficheiros de configuração. Para os usar, copie cada um para `sensores.csv` e execute o programa. Por exemplo:

```text
cp testes/sprint-08/config/sensores-01.csv sensores.csv
./programa < testes/sprint-08/passo-1/teste-01.txt
```

| Configuração | Leituras | Objetivo | Resultado esperado |
| ------------ | -------- | -------- | ------------------ |
| `sensores-01.csv` | `teste-01.txt` | Cabeçalho incorreto: duas colunas trocadas. | Mensagem de erro em `stderr`. O programa termina sem ler dados. |
| `sensores-02.csv` | `teste-01.txt` | Ficheiro só com o cabeçalho, sem sensores. | Aviso em `stderr`. O programa termina sem ler dados. |
| `sensores-03.csv` | `teste-01.txt` | Duas linhas mal formatadas: um campo em falta (`TEMP2`) e um ganho que não é um número (`TEMP4`). | Aviso em `stderr` sobre as linhas descartadas. `TEMP2` fica desconhecido: 1 leitura válida (`TEMP1`) e 4 "Sensor desconhecido". |
| `sensores-04.csv` | `teste-04.txt` | Valores com casas decimais. | 1 leitura válida: 107.07 °C. |
| `sensores-05.csv` | `teste-05.txt` | 12 sensores, de `S01` a `S12`. Só os primeiros 10 são considerados. | 2 leituras válidas (`S01` e `S10`, ambas 97.75 °C) e 2 "Sensor desconhecido" (`S11` e `S12`). |

Teste também o caso em que o ficheiro não existe:

```text
rm sensores.csv
./programa < testes/sprint-08/passo-1/teste-01.txt
```

Deve aparecer um aviso em `stderr` e o programa deve terminar sem ler dados.

Para ver só o que é escrito em `stderr`, redirecione a saída normal (`stdout`) para `/dev/null`:

```text
./programa < testes/sprint-08/passo-1/teste-01.txt > /dev/null
```

No fim, reponha a configuração atual:

```text
cp testes/sprint-08/sensores.csv sensores.csv
```

## Passo 2 — Leitura dos dados (`v8-2`)

Os dados estão nos ficheiros `dados-NN.csv`. Cada `teste-NN.txt` contém o nome que seria escrito pelo utilizador quando o programa pede o nome do ficheiro. Por isso, os testes correm-se da mesma forma que nos sprints anteriores:

```text
./testes/testar.sh testes/sprint-08/passo-2
```

Execute sempre o programa a partir da pasta do código, porque os nomes dos ficheiros de dados são relativos a essa pasta.

| Teste | Dados | Objetivo | Resultado esperado |
| ----- | ----- | -------- | ------------------ |
| `teste-01.txt` | `dados-01.csv` | O exemplo do enunciado. | 4 leituras válidas, 1 "Sensor desconhecido", 1 "Valor fora da gama" e 1 "Linha inválida". |
| `teste-02.txt` | `dados-02.csv` | Ficheiro sem `FIM`: a leitura termina quando o ficheiro chega ao fim. | 3 leituras válidas, uma por sensor. A última leitura não aparece repetida. |
| `teste-03.txt` | `dados-03.csv` | Ficheiro só com o cabeçalho e `FIM`. | Nenhuma leitura registada. |
| `teste-04.txt` | `dados-04.csv` | Há linhas depois de `FIM`, que não devem ser tratadas. | 1 leitura válida. |
| `teste-05.txt` | `dados-05.csv` | Regra de contagem: as leituras do `teste-03.txt` do passo 1, em CSV. | 14 leituras válidas, 6 "Valor fora da gama", 7 "Sensor desconhecido" e 7 "Linha inválida". |
| `teste-06.txt` | `dados-06.csv` | Ordem de verificação: as leituras do `teste-02.txt` do passo 1, em CSV. | 4 "Sensor desconhecido", 3 "Linha inválida" e 1 leitura válida. |
| `teste-07.txt` | `dados-07.csv` | Cabeçalho incorreto: duas colunas trocadas. | Mensagem de erro em `stderr`. O programa termina sem tratar leituras. |
| `teste-08.txt` | `dados-01.csv` | Os dois primeiros nomes indicados são de ficheiros que não existem. | O programa assinala 2 vezes que o ficheiro não existe e, à terceira, trata `dados-01.csv`. |

## Requisitos adicionais — linha de comando (`v8-3`)

Os testes do passo 2 continuam válidos, porque o programa pede o nome quando este não é indicado na linha de comando. Teste também as seguintes situações:

| Comando | Resultado esperado |
| ------- | ------------------ |
| `./programa testes/sprint-08/passo-2/dados-01.csv` | Trata `dados-01.csv`, sem pedir o nome. |
| `./programa nao-existe.csv` | Pede o nome do ficheiro. |
| `./programa testes/sprint-08/passo-2/dados-01.csv outro.csv` | Trata `dados-01.csv` e ignora o segundo argumento. |
