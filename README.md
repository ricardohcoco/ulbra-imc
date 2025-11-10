# Calculadora de IMC

Este projeto é a segunda atividade prática avaliativa da disciplina de Desenvolvimento de Sistemas Móveis, com o objetivo de criar uma calculadora de Índice de Massa Corporal (IMC).

## Objetivo

Desenvolver uma aplicação Flutter que calcula o Índice de Massa Corporal (IMC) de uma pessoa. A aplicação utiliza **Stateful Widgets** para gerenciar o estado da tela, permitindo que os valores dos campos de entrada e o resultado do cálculo sejam atualizados dinamicamente.

## Funcionalidades

- Seleção de gênero (Masculino/Feminino)
- Entrada de peso (kg) e altura (cm)
- Cálculo automático do IMC
- Exibição da categoria do IMC (Abaixo do peso, Normal, Sobrepeso, Obesidade)
- Tela informativa com categorias de IMC
- Validação de entrada e prevenção de erros
- Pré-visualização do IMC em tempo real

## Tecnologias Utilizadas

- **Flutter** - Framework de desenvolvimento
- **Dart** - Linguagem de programação
- **Stateful Widgets** - Gerenciamento de estado dinâmico

## Como Executar o Projeto

### Pré-requisitos

- Flutter SDK instalado (versão 3.0.0 ou superior)
- Android Studio ou VS Code com extensões do Flutter
- Emulador Android/iOS ou dispositivo físico conectado

### Passos para Execução

1. **Clone ou navegue até o diretório do projeto:**
   ```bash
   cd tec-moveis-1
   ```

2. **Instale as dependências:**
   ```bash
   flutter pub get
   ```

3. **Verifique se há dispositivos disponíveis:**
   ```bash
   flutter devices
   ```

4. **Execute a aplicação:**
   ```bash
   flutter run
   ```
   
   Ou execute em um dispositivo específico:
   ```bash
   flutter run -d <device_id>
   ```

### Executando no Android Studio

1. Abra o projeto no Android Studio
2. Certifique-se de que um emulador está rodando ou um dispositivo está conectado
3. Clique no botão "Run" (▶️) ou pressione `Shift + F10` (Windows/Linux) / `Ctrl + R` (Mac)

### Executando no VS Code

1. Abra o projeto no VS Code
2. Pressione `F5` ou use o menu `Run` → `Start Debugging`
3. Selecione o dispositivo desejado

## Estrutura do Projeto

```
lib/
├── main.dart                    # Ponto de entrada da aplicação
├── screens/
│   ├── bmi_input_screen.dart   # Tela de entrada de dados (StatefulWidget)
│   ├── bmi_result_screen.dart  # Tela de resultado do cálculo
│   └── bmi_info_screen.dart    # Tela de informações sobre categorias
├── utils/
│   └── bmi_calculator.dart     # Lógica de cálculo do IMC
└── theme/
    └── app_theme.dart          # Tema e estilos da aplicação
```

## Fórmula do IMC

```
IMC = peso (kg) / (altura (m)²)
```

A altura é convertida automaticamente de centímetros para metros no cálculo.

## Categorias de IMC

- **Menos de 18,5**: Abaixo do peso
- **18,5 a 24,9**: Normal
- **25 a 29,9**: Sobrepeso
- **30 ou mais**: Obesidade

## Características Técnicas

- **Stateful Widgets**: Utilizado na tela principal (`bmi_input_screen.dart`) para gerenciar o estado dos campos de entrada (peso, altura, gênero) e atualizar a interface dinamicamente
- **Validação de Entrada**: Prevenção de erros como divisão por zero e valores inválidos
- **Atualização Dinâmica**: Os valores são atualizados em tempo real conforme o usuário interage com a aplicação

## Autor

Gustavo Ramon dos Reis
