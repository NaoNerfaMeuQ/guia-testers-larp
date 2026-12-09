# 04 - Configurar o jogo (receitas fáceis)

**Regra de ouro:** mude **uma coisa por vez** e anote. Se algo piorar, você sabe o que desfazer. Se pedir ajuda, essa informação é valiosa.

## Onde ficam as configurações

| O que | Onde | Quando vale |
|---|---|---|
| Opções de partida | arquivo **`options.ini`** (na pasta principal) | na **próxima vez** que você abrir o jogo |
| Gráficos | **menu F10** dentro do jogo | geralmente na hora |
| Teclas | **`controls.ini`** | na próxima abertura |
| Ver FPS e memória | tecla **F9** | em tempo real |

> **Como editar um arquivo `.ini`:** clique com o botão direito → **Abrir com** → **Bloco de Notas**. Linhas que começam com `;` são **comentários** (explicações), e o jogo as ignora. Salve com **Ctrl + S** e feche o jogo antes de editar.

## Receita 1: minha placa tem pouca memória (4 a 8 GB)

Abra o `options.ini` e procure `graphics_mode`:

| Memória da placa | Escreva |
|---|---|
| 4 GB | `graphics_mode = lowest` |
| **6 a 8 GB** | `graphics_mode = low` |
| 10 GB ou mais | `graphics_mode = default` |

- Isso está **disponível no LarpCity Neo**. Ele ajusta sozinho várias coisas para placas pequenas (como saída em 1920x1080 e limite de 30 quadros).
- O modo **nunca apaga** o que você escolheu no F10 ou no `settings.ini`.
- **Atenção:** no `lowest`, dois valores de ray tracing ainda **não foram testados no jogo**. Se a imagem ficar estranha, volte para `low`.

## Receita 2: a memória de vídeo está enchendo (texturas piscando)

No `options.ini`, mude a linha `stream_budget`:

```
stream_budget = 2000
```

- Esse número é em **MB**. Quanto **menor**, menos memória o jogo usa, mas o detalhe das texturas cai.
- **Muito baixo** faz as texturas carregarem e sumirem. Se piorar, **suba** o número.
- Deixe `default` se não tiver problema.
- Para ver o uso da memória, aperte **F9** no jogo e olhe a linha **VRAM**.

## Receita 3: quero mais FPS estável

No `options.ini`:

```
frame_rate = 30
```

- Valores aceitos: `30`, `40`, `60`. O padrão do jogo é **30**.
- Um **30 estável** costuma ser melhor que um 40 irregular.

## Receita 4: a primeira abertura fica sem memória (Neo)

No `options.ini`:

```
preload_threads = auto
```

Isso usa **menos memória** durante a compilação, e vale para PCs com 32 GB de RAM ou menos.

## Receita 5: recursos de imagem (F10)

No menu **F10**, você encontra:

- **Upscaler** (DLSS ou FSR): desenha o jogo em resolução menor e "amplia" com inteligência, para dar mais FPS.
- **Geração de quadros**: cria quadros extras. **Use 2x.** Em 3x e 4x, alguns relataram travamentos do driver NVIDIA (Neo).
- **Reflex**: reduz o atraso dos controles (NVIDIA).

> Em placas **sem DLSS** (GTX e RX), use **FSR**.
> No Neo, o F10 é uma versão **simples**: algumas opções podem faltar.

## Receita 6: sombras com ray tracing "fantasmas"

Se as sombras ficarem borradas ou quadradas, ponha as sombras de ray tracing em **Baixo** no F10 (no Neo, isso é uma dica do README: Alto e Ultra podem dar erro visual).

## Como desfazer tudo

Cada arquivo `.ini` tem os valores padrão nos comentários. Para voltar ao padrão, **apague o arquivo `settings.ini`** em `data\7952987A\` (o jogo cria um novo) ou **reponha os valores** que você anotou. **Não apague a pasta `data`**, pois ela tem os saves.

## O Neo analisa o seu PC

A cada abertura, o Neo gera o arquivo **`recommended-settings.txt`** com sugestões para o **seu** PC (por exemplo: "mover o jogo para um SSD" ou "ligar o notebook na tomada"). Ele **só sugere e nunca muda nada sozinho**. Vale ler.
