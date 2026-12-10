# Segurança

## O que este repositório contém, e o que não contém

Este repositório tem **apenas texto** (`.md`), uma página **HTML** estática e **dois scripts** legíveis (`enviar-logs.cmd` e `enviar-logs.ps1`).

**Não há, e não haverá**, neste repositório:
- binários, DLLs, `.exe`, instaladores nem *zips* do projeto;
- arquivos do jogo, saves, chaves ou *dumps*;
- mods de terceiros.

O guia **só aponta** para as páginas oficiais de download. Se você encontrar aqui um link para outro lugar que ofereça o programa, **avise** (veja abaixo).

## Como conferir o que você baixa

O guia manda baixar apenas das páginas de *releases* oficiais:
- <https://github.com/larpcity/larp/releases>
- <https://github.com/larpcity/larpcity-neo/releases>
- Cópia do Neo em outro servidor (conta pessoal, não verificada como oficial): <https://git.gtahub.st/gamingwithhomie69/larpcity-neo-full/releases>

Cada release publica o **SHA-256** dos arquivos. Quem **mantém este guia** confere os arquivos das versões recomendadas.

## A ferramenta `enviar-logs`

- Só **lê** arquivos do seu jogo e **cria** um ZIP na Área de Trabalho.
- **Não usa a internet.** Não envia nada a ninguém.
- **Não altera** nem apaga nenhum arquivo seu.
- Troca seu nome de usuário e o nome do PC por `USUARIO` e `PC` **só nas cópias**.
- É um script de texto: **leia antes de rodar** (`guia/ferramentas/enviar-logs.ps1`).

Mesmo assim, **revise o ZIP antes de postar**: logs publicados no GitHub são públicos.

## Como reportar um problema de segurança

- **No guia ou nas ferramentas daqui** (um link suspeito, um comando perigoso, dados pessoais publicados por engano): abra um *issue* **sem detalhes sensíveis** ou use o recurso **"Report a vulnerability"** da aba *Security* do repositório (quando estiver habilitado).
- **No programa LarpCity ou LarpCity Neo**: reporte nos repositórios oficiais, não aqui.

## Boas práticas que o guia recomenda

- Baixar **só** das páginas oficiais.
- Ler os arquivos `.bat` e `.cmd` **antes** de rodar, principalmente os que pedem **administrador**.
- Tratar a exclusão no Microsoft Defender como **opcional** e como algo que **reduz a proteção**.
- **Não instalar** DLLs ou mods de origem desconhecida.
