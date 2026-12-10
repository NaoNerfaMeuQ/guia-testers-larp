# 08 - Qual é a diferença entre os projetos?

Existem **vários projetos com nome parecido**. Isso confunde muita gente. Aqui está o mapa, em palavras simples.

## Em uma frase

- **LarpCity (regular)**: a versão que **a maioria das pessoas deve usar**. Estável, testada, com pacotes para NVIDIA, AMD e Linux.
- **LarpCity Neo**: uma versão **experimental**, para quem quer ajudar a testar. Pode dar mais problemas.
- **Outros "larp"** (CNF, larp-amd e outros forks): são **projetos separados**, **sem ligação** com o LarpCity. Este guia **não** cobre eles.

## Comparação

| | **LarpCity (regular)** | **LarpCity Neo** |
|---|---|---|
| **O que é** | O programa principal, mantido há mais tempo | Uma **reescrita** do programa de uma linguagem (Rust) para outra (C++) |
| **Para quem** | **Todo mundo** | Testadores que aceitam instabilidade |
| **Estabilidade** | Testado por muitas pessoas | Teve **muito menos testes**; pode travar ou ter erros |
| **Desempenho** | Referência | **Não foi validado**, pode ser pior |
| **Plataformas** | Windows NVIDIA, Windows AMD, Linux/Proton | Windows NVIDIA e Windows AMD (AMD ainda não rodou em placa AMD pelos autores). **Sem Linux.** |
| **Pasta** | `Larp` | `LarpNeo` |
| **Atualizar** | Pacote `UPDATE` ou `update-from-old-folder.cmd` | **Sem atualização**: toda versão é instalação nova |
| **Cache de shaders** | Reaproveitado entre versões próximas | Tem **cache próprio**; muitos testes **reconstroem tudo** (30 a 60 min) |
| **Recursos que faltam** | Nenhum dos abaixo | Trainer, outros idiomas além do inglês, DualSense completo; F10 mais simples |
| **Novidades** | Vêm com mais calma | Aparecem **mais rápido** (várias versões "t1, t2, t3...") |
| **Onde baixar** | <https://github.com/larpcity/larp/releases> | <https://github.com/larpcity/larpcity-neo/releases> (alternativo, fora do GitHub: <https://git.gtahub.st/gamingwithhomie69/larpcity-neo-full/releases>) |
| **Onde pedir ajuda** | <https://github.com/larpcity/larp/issues> | <https://github.com/larpcity/larpcity-neo/issues> |
| **Como reconhecer** | Título da janela: "LarpCity v1.x" | Título: "LarpCity Neo", build `neo-tN` |

## Como os dois se relacionam

O Neo **usa o código de GPU e shaders** (a parte que desenha a imagem) do LarpCity, e **reescreve em C++ tudo ao redor** (o carregador, os serviços de sistema, a leitura das configurações). Por isso, a imagem deve ser parecida com a de uma versão regular recente, **mas o restante é código novo, com menos testes**.

O LarpCity regular e o Neo **não se misturam**: cada um fica na sua pasta, com seus próprios dados e cache. Você pode ter **os dois instalados** sem que um mexa no outro. A pasta `Larp` **nunca é alterada** pelo Neo.

## Os outros projetos "larp"

O próprio LarpCity explica que:

- O **larp original** (base do projeto, da "CNF") e **forks** como larp-amd, VIda-LARP e outros são **projetos separados**.
- O LarpCity **é um projeto próprio**, que mantém os nomes dos arquivos (`larp.exe`, pasta `Larp`, `settings.ini`, variáveis `LARP_*`) por compatibilidade.

> **Cuidado:** só porque um arquivo se chama `larp.exe`, não significa que seja o LarpCity. **Baixe somente das páginas oficiais de releases** do LarpCity (links acima). Builds de outras fontes são de outros projetos e podem não ter o mesmo suporte ou a mesma segurança.

## O que o projeto **não** inclui

Nenhum dos pacotes traz **arquivos do jogo**. Você precisa da **sua própria cópia**. O projeto **não tem ligação** com a desenvolvedora nem com a publicadora do jogo.

## Qual escolher?

```
Nunca testei            → LarpCity regular
Quero o mais estável    → LarpCity regular
Uso Linux               → LarpCity regular (pacote Linux)
Tenho tempo e quero
ajudar a achar bugs     → Neo (e leia o guia 02 com atenção)
```

Se você ficar em dúvida, use o [assistente interativo](assistente.html).
