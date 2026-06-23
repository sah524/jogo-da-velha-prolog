# 🎮 Trabalho Final: Agente Inteligente para o Jogo da Velha

## 📚 Informações Gerais

- **Disciplina:** Inteligência Artificial I
- **Professor:** William Malvezzi
- **Instituição:** Universidade Católica de Brasília (UCB)
- **Curso:** Análise e Desenvolvimento de Sistemas
- **Linguagem:** SWI-Prolog
- **Arquivo Principal:** `jogo_da_velha.pl`

---

## 👥 Integrantes do Grupo

- Ana Clara
- Andressa Maria
- Gabrielle Maia
- Lia Costa
- Marina Monalisa
- Sarah Silva
- Taís Barbosa

---

## 🎥 Apresentação do Projeto

A defesa do trabalho foi realizada por meio de uma apresentação gravada, conforme as diretrizes da disciplina.

🔗 **Vídeo da Apresentação:**  
[INSIRA_AQUI_O_LINK_DO_VÍDEO]

---

## 📌 Sobre o Projeto

Este projeto implementa um **agente inteligente para o Jogo da Velha**, desenvolvido em Prolog utilizando conceitos fundamentais da Inteligência Artificial.

O sistema é baseado em uma **Base de Conhecimento** composta por fatos e regras lógicas que permitem:

- Representar estados do jogo;
- Validar jogadas;
- Detectar vitórias;
- Simular partidas completas;
- Explorar o espaço de estados do problema.

Além disso, o projeto compara duas estratégias clássicas de busca não informada:

### 🔍 Busca em Profundidade (DFS)

A Busca em Profundidade (*Depth-First Search*) explora um caminho até seu limite antes de retroceder (*backtracking*) para investigar alternativas.

### 🔍 Busca em Largura (BFS)

A Busca em Largura (*Breadth-First Search*) percorre os estados nível por nível, garantindo encontrar o caminho mais curto para uma solução quando ela existe.

---

## 🛠️ Pré-requisitos

Para executar o projeto é necessário ter o **SWI-Prolog** instalado.

### Download

🌐 https://www.swi-prolog.org/

---

## 🚀 Como Executar

### 1. Abra o terminal

Navegue até a pasta onde está localizado o arquivo:

```bash
jogo_da_velha.pl
```

### 2. Carregue o projeto

```bash
swipl jogo_da_velha.pl
```

---

## 🧪 Testes e Consultas

### Verificar se uma posição está ocupada

```prolog
ocupada(5, [1-x, 5-o]).
```

**Resultado esperado:**

```prolog
true.
```

---

### Verificar condição de vitória

```prolog
vence(x, [1-x, 2-x, 3-x, 4-o, 5-o]).
```

**Resultado esperado:**

```prolog
true.
```

---

### Executar busca em profundidade (DFS)

```prolog
estado_inicial(Ini),
dfs(Ini, Caminho),
desenhar_partida(Caminho).
```

A DFS explora caminhos profundos até encontrar um estado final. Pressione `;` para visualizar soluções alternativas através do backtracking.

---

### Executar busca em largura (BFS)

```prolog
estado_inicial(Ini),
bfs(Ini, Caminho),
desenhar_partida(Caminho).
```

A BFS percorre os estados por níveis e encontra a solução com o menor número de jogadas.

---

## 🧠 Conceitos de Inteligência Artificial Aplicados

- Representação do conhecimento
- Programação lógica
- Sistema baseado em regras
- Inferência por unificação
- Backtracking
- Busca em Espaço de Estados
- Busca em Profundidade (DFS)
- Busca em Largura (BFS)

---

## ✅ Objetivo Acadêmico

O projeto foi desenvolvido como trabalho final da disciplina de **Inteligência Artificial I**, com o objetivo de aplicar conceitos de representação do conhecimento e algoritmos de busca utilizando a linguagem Prolog.

---
