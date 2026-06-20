# Pokédex — Trabalho Final Mobile
Aplicativo Flutter desenvolvido como atividade final da disciplina de Desenvolvimento Mobile.
O app consome a **PokéAPI** (`https://pokeapi.co/docs/v2`).

---
# Nomes:
>Lucas Wessendorf de Araujo - 23351656-2
>
>Eduardo Alan dos Santos - 23074991-2
>
>Felipe Augusto Graniska - 23106537-2
>
>Victor Gabriel Alves Carneiro - 23069450-2

---

## Funcionalidades

- **Home** - carrossel rotativo com os Pokemons iniciais e quatro listas horizontais temáticas.
- **Explorar por Tipo** - grade paginada com todos os Pokemon, filtro por tipo (Fogo, Água, etc.) e busca por nome
- **Detalhe** - três abas (Sobre / Status / Golpes) e botão para favoritar
- **Favoritos** - lista salva localmente, persistida entre sessões, com ordenação por nome ou número

## Passo a passo para rodar

### 1. Abra o terminal dentro da pasta do projeto

```bash
cd caminho/para/pokedex
```

### 2. Instale as dependências

```bash
flutter pub get
```

### 3. Verifique os dispositivos disponíveis

```bash
flutter devices
```

### 4. Rode o app

```bash
flutter run
```

Se tiver mais de um dispositivo conectado, o Flutter pergunta qual usar. Para escolher diretamente:

```bash
# Exemplo com emulador Android
flutter run -d emulator-5554

# Exemplo no Chrome
flutter run -d chrome
```

---

## Como rodar os testes

### Testes de unidade e widget

```bash
flutter test test/unit_test.dart
flutter test test/widget_test.dart
```

Ou todos de uma vez:

```bash
flutter test
```

Saída esperada:

```
00:03 +8: All tests passed!
```

### Teste de integração

O teste de integração precisa de um dispositivo ou emulador em execução:

```bash
flutter test integration_test/app_test.dart
```

> O teste abre o app real, navega entre as telas e valida os títulos e ícones.  
> Ele aguarda a rede carregar os dados, então pode levar cerca de 30 segundos.

--- 
