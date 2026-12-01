Quero preparar o sprint 08. O tema do sprint é uso de ficheiros. Para isso, os alunos vão usar ficheiros para:
1. ler as configurações dos sensores
2. ler os dados a serem tratados. 

A apresentação dos trabalhos a fazer deve ser em dois passos: 


- primeiro, ler a configuração dos sensores, que passa a ser obtida de um ficheiro CSV e não escrita no código. 
- depois, obter os dados (que antes eram introduzidos pelo teclado) a partir de um ficheiro. O programa deve pedir o nome do ficheiro. 

## Leitura da configuração dos sensores. 

A leitura é feita de um ficheiro com nome fixo: `sensores.csv`. Deve ser criado um exemplo deste ficheiro com os dados que foram sugeridos nos sprints anteriores. 

Os dados dos sensores são: 
`Nome,ganho,desvio,tMin,tMax`
Esta linha é o cabeçalho do ficheiro e deve ser verificado. Se o cabeçalho não estiver correcto, escreve uma mensagem de erro em `stderr` e o programa termina.

O formato do csv é: 
- separador de campo: `,` (vírgula)
- separador decimal: `.` (ponto) 

O número máximo de sensores é 10; dados para além do 10.º sensor são ignorados. 

Se o ficheiro `sensores.csv` não existir, o programa termina com aviso. Igual, se existir mas não tiver dados. Linhas mal formatadas são ignoradas (descartadas), e avisa. Estes avisos são uma linha única, escrita para `stderr`. 

- Mantêm-se as situações (avisos e erros) dos sprints anteriores: 
  - `Valor fora da gama` se a conversão para temperatura resultar num valor inferior a tMin ou superior a tMax desse sensor;
  - `Sensor desconhecido` se o sensor não constar da lista de sensores; 
  - `Linha inválida` se a linha não tiver a estrutura correcta (`<char[]> <int> <int>`)
- `Valor fora da gama` conta para a contagem de leituras; os restantes não contam para contagem de leituras. 

A verificação de sensor desconhecido é feita antes da validação da linha. Por exemplo: `TEMP9 abc 500` dará `Sensor desconhecido` se não existir um sensor `TEMP9` e dará `Linha inválida` se existir esse sensor. 

Numa primeira fase, o programa lê a configuração dos sensores a partir do ficheiro e de seguida lê os valores do teclado. Ou seja, as funcionalidades são iguais ao sprint 07, excepto que:
- as configurações do sensor são lidas de ficheiro e não "hard-coded";
- a regra de contagem de leituras é agora explícita; 
- a gama por sensor é obrigatória. 
  
O programa que executa estas funcionalidades (ler sensores de ficheiro e ler dados do teclado) deve ser guardado no git com a tag `v8-1`.

## Leitura dos dados

- Os dados passam a ser lidos de ficheiro. 
- Formato passa a ser CSV. Colunas mantêm-se SENSOR,INSTANTE,VALOR. 
- O nome do ficheiro é pedido ao utilizador 
  - Se o ficheiro não existir, programa deve assinalar e voltar a pedir
- Ficheiro csv tem cabeçalho. O cabeçalho é `sensor,instante,valor` e deve ser verificado. Se não estiver correcto, é escrita uma mensagem de erro em `stderr` e o programa termina. 
- Fim da leitura ocorre quando encontrar uma linha com FIM ou quando o ficheiro terminar
- A cada leitura válida é escrita uma mensagem: 
```
[SENSOR]: TEMP (t=INSTANTE)
```

Por exemplo, a seguinte linha de dados: 
~~~
TEMP2,1,433
~~~
deve gerar a seguinte saída
```
[TEMP2]: 90.82 (t=1)
```

- Só há introdução de valores por ficheiro; deixa de ser introduzido pelo teclado. 
- Para efeitos de teste, mantém-se o limite de 20 leituras
- Mantêm-se os avisos, a ordem de verificação e a regra de contagem de `v8-1`, mas a estrutura da linha passa a ser `<char[]>,<int>,<int>`.
- No final, mantém-se o relatório do Sprint 07 (lista de leituras e estatísticas por sensor).


O programa que implementa estas funcionalidades (lê configuração dos sensores de ficheiro e lê dados de outro ficheiro) deve ser guardado com a tag `v8-2`


## Trabalho extra

Este sprint tem como trabalho extra receber na linha de comandos o nome do ficheiro com os dados. (A ser feito apenas quando a base, descrita acima, estiver concluída)

- Se não for dado o nome do ficheiro na linha de comando, o programa reverte para o comportamento anterior (pede o nome ao utilizador); 
- Se o ficheiro dado na linha de comando não existir, reverte para o comportamento anterior;
- Argumentos a mais são ignorados

O programa que implementa estas funcionalidades (lê configuração dos sensores de ficheiro e lê dados de outro ficheiro, que é passado pela linha de comando) deve ser guardado com a tag `v8-3`
