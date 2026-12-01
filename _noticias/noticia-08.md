---
title: Leitura de dados a partir de ficheiros
published: true
date: 2026-12-02
---

# Informação

Data: {{ page.date | date: "%d/%m/%Y" }}

O sistema de monitorização está a ser usado pelas equipas da AeroSense, que nos fizeram chegar as dificuldades que sentem no dia a dia.

A principal queixa é o **tempo perdido a introduzir os dados à mão**. Os operadores têm de escrever as leituras no teclado, uma a uma. É um trabalho demorado e repetitivo, e um engano pode obrigar a recomeçar tudo desde o início.

Além disso, muitas vezes os operadores **não têm o programa acessível** no local onde recolhem as leituras. Acabam por anotá-las para as introduzir mais tarde, quando voltam a ter acesso ao programa, o que duplica o trabalho.

A AeroSense conseguiu entretanto arranjar **novos sensores que escrevem os valores diretamente para ficheiro**. As leituras ficam assim guardadas e podem ser tratadas mais tarde, sem que ninguém tenha de as voltar a escrever.

Também as características dos sensores devem deixar de estar escritas no programa: instalar um sensor ou corrigir uma calibração não deve obrigar a alterar o código.

Por isso, o trabalho vai ser feito em duas fases.

**1. Configuração dos sensores em ficheiro.** As fichas técnicas dos sensores passam a ser lidas do ficheiro `sensores.csv`. Com os sensores atualmente instalados, o conteúdo do ficheiro é o seguinte:

```text
Nome,ganho,desvio,tMin,tMax
TEMP1,260,-20,-10,190
TEMP2,250,-15,0,150
TEMP3,240,-10,-10,100
```

Nesta fase, as leituras continuam a ser introduzidas pelo teclado.

**2. Leituras em ficheiro.** Depois de concluída a primeira fase, as leituras passam a ser obtidas de um ficheiro escrito pelos novos sensores, cujo nome é indicado pelo operador. Por exemplo:

```text
sensor,instante,valor
TEMP1,1,234
TEMP2,1,433
TEMP3,1,450
```

Concluídas estas duas fases, os operadores gostariam ainda de poder indicar o nome do ficheiro de dados logo no arranque do programa.
