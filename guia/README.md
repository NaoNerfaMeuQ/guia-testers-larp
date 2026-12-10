# Guia para quem vai testar o LarpCity (não oficial)

Este guia explica, **passo a passo e em português simples**, como instalar e configurar o **LarpCity** e o **LarpCity Neo**. Você não precisa entender de programação.

> **Importante:** este guia é feito por voluntários e **não é oficial**. Ele resume os textos que vêm dentro de cada download (`README.txt` e `README-NEO.txt`). Se algo aqui for diferente do README do seu download, **vale o README do download**.

---

## Quer o caminho mais fácil?

**Primeiro, saiba abrir o assistente:** [guia 00 - Como abrir o assistente](00-abrir-o-assistente.md) (baixar o ZIP, extrair e abrir `COMECE-AQUI.html`).

**Abra o [assistente interativo](assistente.html)** (um arquivo que abre no seu navegador). Você escolhe a versão, a placa e a memória, e ele mostra **só os passos que servem para o seu PC**, com os comandos prontos para copiar. Também monta o texto do pedido de ajuda.

## Comece aqui (3 passos)

1. **Escolha a versão** (tabela abaixo).
2. **Siga o guia de instalação** dessa versão.
3. **Abra o jogo e espere o primeiro carregamento terminar.** Ele demora (de 10 a 60 minutos, conforme a versão e o PC). É normal.

## Qual versão eu escolho?

| | **LarpCity (regular)** | **LarpCity Neo** |
|---|---|---|
| Para quem | **A maioria das pessoas. Comece por aqui.** | Quem aceita testar uma versão com mais defeitos |
| Estabilidade | testada por muita gente | **experimental**, pode travar mais |
| Pasta que você vai ter | `Larp` | `LarpNeo` |
| Guia | [01 - Instalar o LarpCity](01-instalar-larpcity.md) | [02 - Instalar o Neo](02-instalar-neo.md) |

> **Dúvida?** Escolha o **LarpCity regular**. O Neo é um teste separado e **não substitui** o regular. Quer entender melhor? Leia [08 - Qual é a diferença entre os projetos?](08-diferenca-entre-projetos.md).

## Os guias

0. [00 - Como abrir o assistente (passo a passo)](00-abrir-o-assistente.md)
1. [01 - Instalar o LarpCity (regular)](01-instalar-larpcity.md)
2. [02 - Instalar o LarpCity Neo](02-instalar-neo.md)
3. [03 - Atualizar para uma versão nova](03-atualizar.md)
4. [04 - Configurar o jogo (receitas fáceis)](04-configurar.md)
5. [05 - Deu problema? Como pedir ajuda](05-pedir-ajuda.md)
6. [06 - Problemas comuns](06-problemas-comuns.md)
7. [07 - Dicionário (o que significa cada palavra)](07-dicionario.md)
8. [08 - Qual é a diferença entre os projetos?](08-diferenca-entre-projetos.md)
11. [11 - Streamline: geração de quadros da NVIDIA](11-streamline-dlss-frame-generation.md) (só RTX 40+)
10. [10 - Códigos de erro e como resolver](10-codigos-de-erro.md)
9. [09 - Como enviar logs do jeito certo](09-enviar-logs.md) (com a ferramenta `ferramentas\enviar-logs.cmd`)

## O que você precisa antes de tudo

- [ ] Um **PC com Windows** e placa de vídeo **NVIDIA** ou **AMD** (o regular também tem pacote para **Linux**).
- [ ] A **sua própria cópia do jogo**, já instalada. Os downloads **não** trazem o jogo.
- [ ] **Espaço livre no disco**: vários GB para o cache. De preferência em um **SSD**.
- [ ] Uma placa com **ray tracing em hardware** (RTX, ou AMD RX 6000 em diante). Placas mais antigas (GTX 10 e 16, RX 5000) **desenham a imagem errada**.
- [ ] **Paciência no primeiro carregamento.**

## 3 regras de ouro

1. **Baixe só das páginas oficiais** de releases (links abaixo). Outros "larp" que você encontrar são projetos diferentes.
2. **Nunca apague** as pastas `data` (seus saves) e `cache` (refazer leva horas).
3. **Não extraia uma versão por cima da outra.** Sempre em uma **pasta nova**.

## Este guia

- Repositório do guia (para baixar e usar com segurança): **https://git.gtahub.st/gamingwithhomie69/larpcity**
- O guia **não distribui** nenhum programa nem arquivo do jogo: só explica como usar os downloads **oficiais**.

## Links oficiais

- LarpCity regular: <https://github.com/larpcity/larp/releases>
- LarpCity Neo: <https://github.com/larpcity/larpcity-neo/releases>
- LarpCity Neo, endereço alternativo do projeto, fora do GitHub (confira o SHA-256): <https://git.gtahub.st/gamingwithhomie69/larpcity-neo-full/releases>
- Pedir ajuda (regular): <https://github.com/larpcity/larp/issues>
- Pedir ajuda (Neo): <https://github.com/larpcity/larpcity-neo/issues>

Os programas são **software livre** (licença GPL-3.0-or-later).
