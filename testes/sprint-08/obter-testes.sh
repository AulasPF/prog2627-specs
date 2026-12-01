#!/bin/bash
#
# Descarrega os ficheiros de teste do Sprint 08 para a pasta testes/sprint-08
# e o script testar.sh para a pasta testes.

mkdir -p testes/sprint-08/config
mkdir -p testes/sprint-08/passo-1
mkdir -p testes/sprint-08/passo-2

curl -o testes/testar.sh https://aulaspf.github.io/prog2627-specs/testes/testar.sh
chmod +x testes/testar.sh

curl -o testes/sprint-08/sensores.csv https://aulaspf.github.io/prog2627-specs/testes/sprint-08/sensores.csv

curl -o testes/sprint-08/config/sensores-01.csv https://aulaspf.github.io/prog2627-specs/testes/sprint-08/config/sensores-01.csv
curl -o testes/sprint-08/config/sensores-02.csv https://aulaspf.github.io/prog2627-specs/testes/sprint-08/config/sensores-02.csv
curl -o testes/sprint-08/config/sensores-03.csv https://aulaspf.github.io/prog2627-specs/testes/sprint-08/config/sensores-03.csv
curl -o testes/sprint-08/config/sensores-04.csv https://aulaspf.github.io/prog2627-specs/testes/sprint-08/config/sensores-04.csv
curl -o testes/sprint-08/config/sensores-05.csv https://aulaspf.github.io/prog2627-specs/testes/sprint-08/config/sensores-05.csv

curl -o testes/sprint-08/passo-1/teste-01.txt https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-1/teste-01.txt
curl -o testes/sprint-08/passo-1/teste-02.txt https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-1/teste-02.txt
curl -o testes/sprint-08/passo-1/teste-03.txt https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-1/teste-03.txt
curl -o testes/sprint-08/passo-1/teste-04.txt https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-1/teste-04.txt
curl -o testes/sprint-08/passo-1/teste-05.txt https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-1/teste-05.txt

curl -o testes/sprint-08/passo-2/dados-01.csv https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-2/dados-01.csv
curl -o testes/sprint-08/passo-2/dados-02.csv https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-2/dados-02.csv
curl -o testes/sprint-08/passo-2/dados-03.csv https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-2/dados-03.csv
curl -o testes/sprint-08/passo-2/dados-04.csv https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-2/dados-04.csv
curl -o testes/sprint-08/passo-2/dados-05.csv https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-2/dados-05.csv
curl -o testes/sprint-08/passo-2/dados-06.csv https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-2/dados-06.csv
curl -o testes/sprint-08/passo-2/dados-07.csv https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-2/dados-07.csv
curl -o testes/sprint-08/passo-2/teste-01.txt https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-2/teste-01.txt
curl -o testes/sprint-08/passo-2/teste-02.txt https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-2/teste-02.txt
curl -o testes/sprint-08/passo-2/teste-03.txt https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-2/teste-03.txt
curl -o testes/sprint-08/passo-2/teste-04.txt https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-2/teste-04.txt
curl -o testes/sprint-08/passo-2/teste-05.txt https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-2/teste-05.txt
curl -o testes/sprint-08/passo-2/teste-06.txt https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-2/teste-06.txt
curl -o testes/sprint-08/passo-2/teste-07.txt https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-2/teste-07.txt
curl -o testes/sprint-08/passo-2/teste-08.txt https://aulaspf.github.io/prog2627-specs/testes/sprint-08/passo-2/teste-08.txt
