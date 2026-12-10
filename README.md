# Guia para testers do LarpCity (não oficial)

Manuais em **português do Brasil**, escritos para **iniciantes**, que explicam como **instalar, configurar, atualizar e pedir ajuda** no **LarpCity** (build regular) e no **LarpCity Neo** (edição experimental).

> ⚠️ **Este guia é uma iniciativa de voluntários e NÃO é oficial.** Ele não tem ligação com os autores do LarpCity, do LarpCity Neo nem com a desenvolvedora ou a publicadora do jogo. Ele resume os textos que acompanham cada download. **Se algo aqui divergir do README do seu download, vale o README do download.**

---

## 🚀 Abrir o assistente em 4 passos (o caminho mais fácil)

1. Clique no botão verde **`< > Code`** (no alto desta página) e depois em **Download ZIP**.
2. Abra a pasta **Downloads**, clique com o botão **direito** no ZIP e escolha **Extrair tudo → Extrair**.
3. Dentro da pasta extraída, dê **duplo clique** em **`COMECE-AQUI.html`**.
4. O navegador abre o assistente. Responda as perguntas e siga os passos.

> ⚠️ **Não clique em `assistente.html` aqui no GitHub**: o site mostra o **código** da página, não a página funcionando. Baixe e abra no seu computador. Deu errado? Veja o [guia 00](guia/00-abrir-o-assistente.md).

---

## Por onde começar

| Eu quero... | Vá para |
|---|---|
| **O caminho mais fácil**: respostas curtas e passos só para o meu PC | **Baixe o ZIP e abra `COMECE-AQUI.html`** (veja os 4 passos acima ou o [guia 00](guia/00-abrir-o-assistente.md)) |
| Ler tudo do começo | [`guia/README.md`](guia/README.md) |
| Entender a diferença entre os projetos | [`guia/08-diferenca-entre-projetos.md`](guia/08-diferenca-entre-projetos.md) |
| Enviar logs sem expor meus dados | [`guia/09-enviar-logs.md`](guia/09-enviar-logs.md) |
| Algo deu errado | [`guia/06-problemas-comuns.md`](guia/06-problemas-comuns.md) |

> O assistente roda **no seu navegador, sem internet e sem enviar nada**.

---

## O que tem aqui

```
.
├── README.md                  ← você está aqui
├── COMECE-AQUI.html           ← duplo clique: abre o assistente no navegador
├── CHANGELOG.md               ← o que mudou em cada versão do guia
├── CONTRIBUTING.md            ← como ajudar a melhorar o guia
├── SECURITY.md                ← regras de segurança e o que NUNCA entra aqui
├── CODE_OF_CONDUCT.md
├── .github/                   ← modelos de issue e de pull request
└── guia/
    ├── README.md              ← índice dos manuais
    ├── assistente.html        ← assistente interativo (passos sob medida)
    ├── 00-abrir-o-assistente.md
    ├── 01-instalar-larpcity.md
    ├── 02-instalar-neo.md
    ├── 03-atualizar.md
    ├── 04-configurar.md
    ├── 05-pedir-ajuda.md
    ├── 06-problemas-comuns.md
    ├── 07-dicionario.md
    ├── 08-diferenca-entre-projetos.md
    ├── 09-enviar-logs.md
    └── ferramentas/
        ├── enviar-logs.cmd    ← duplo clique: cria um ZIP de logs sem seu nome de usuário
        └── enviar-logs.ps1
```

---

## Os manuais

| # | Manual | Para quê |
|---|---|---|
| 00 | [Como abrir o assistente](guia/00-abrir-o-assistente.md) | baixar, extrair e abrir no navegador, com soluções para cada erro |
| 01 | [Instalar o LarpCity (regular)](guia/01-instalar-larpcity.md) | NVIDIA, AMD e Linux, `nv-profile`, primeiro carregamento |
| 02 | [Instalar o LarpCity Neo](guia/02-instalar-neo.md) | instalação em pasta nova, `copy-from-larp`, problemas conhecidos |
| 03 | [Atualizar](guia/03-atualizar.md) | `update-from-old-folder`, zip UPDATE, cache |
| 04 | [Configurar](guia/04-configurar.md) | `options.ini`, F10, modo para placas fracas, receitas por memória |
| 05 | [Pedir ajuda](guia/05-pedir-ajuda.md) | as **regras dos formulários oficiais**, o log completo, o que muda no Neo |
| 06 | [Problemas comuns](guia/06-problemas-comuns.md) | causa e solução, em linguagem simples |
| 07 | [Dicionário](guia/07-dicionario.md) | o que significa cada palavra |
| 08 | [Diferença entre os projetos](guia/08-diferenca-entre-projetos.md) | regular, Neo e os outros "larp" |
| 11 | [Streamline: DLSS-G (RTX 40+)](guia/11-streamline-dlss-frame-generation.md) | geração de quadros da NVIDIA, com a correção da v1.1.12 |
| 10 | [Códigos de erro e soluções](guia/10-codigos-de-erro.md) | tabela de códigos (`0x887A0005`, `0xC0000005`...) e o que fazer, baseada no guia oficial |
| 09 | [Enviar logs do jeito certo](guia/09-enviar-logs.md) | `zip-logs`, a ferramenta `enviar-logs` e revisão de privacidade |

## Versões cobertas

| Projeto | Versão usada como base do texto |
|---|---|
| LarpCity (regular) | **v1.3.0** |
| LarpCity Neo | **neo-t5** (teste experimental) |

Os nomes de arquivo mudam a cada versão. No assistente, eles ficam em um único bloco no começo do script (`const V = {...}`) para facilitar a atualização.

---

## As ferramentas

### `enviar-logs` (Windows)

Cria um ZIP na Área de Trabalho com **só** os arquivos de diagnóstico (`play.log`, `crash-*.txt`, `BUILD.txt`, `options.ini`, `recommended-settings.txt` e `settings.ini`) e **troca seu nome de usuário do Windows e o nome do PC** por `USUARIO` e `PC`. **Não altera nenhum arquivo seu, não envia nada pela internet e não inclui saves, cache nem arquivos do jogo.** O código é um script de texto, legível: leia antes de rodar.

### `assistente.html`

Página única, sem dependências, sem rede e sem rastreamento. Responde 4 perguntas (versão, placa, memória, situação) e mostra o passo a passo e as opções sugeridas, mais um gerador do texto do pedido de ajuda.

---

## Princípios

1. **Só fontes oficiais.** O conteúdo vem dos `README`, `BUILD.txt`, notas de release e `CONTRIBUTING` do projeto. Nada de "receitas" sem fonte.
2. **Sem binários, sem DLLs, sem mods e sem arquivos do jogo** neste repositório. Ele **não distribui** nenhum programa: só explica como usar os downloads oficiais. Veja [SECURITY.md](SECURITY.md).
3. **Segurança antes de conveniência.** O guia manda baixar só das páginas oficiais, alerta sobre exclusões do antivírus e sobre mods de origem desconhecida.
4. **Privacidade.** Logs são públicos no GitHub: o guia ensina a revisar antes de enviar.
5. **Honestidade sobre o que não se sabe.** Onde as fontes se contradizem ou algo não foi testado, o texto diz.

## Links oficiais

- LarpCity (regular): <https://github.com/larpcity/larp>, [releases](https://github.com/larpcity/larp/releases), [issues](https://github.com/larpcity/larp/issues)
- LarpCity Neo (alternativo, fora do GitHub: <https://git.gtahub.st/gamingwithhomie69/larpcity-neo-full/releases>): <https://github.com/larpcity/larpcity-neo>, [releases](https://github.com/larpcity/larpcity-neo/releases), [issues](https://github.com/larpcity/larpcity-neo/issues)

## Como ajudar

Achou um erro, algo desatualizado ou uma dúvida que o guia não responde? Leia o [CONTRIBUTING.md](CONTRIBUTING.md) e abra um *issue* com o modelo certo.

## Licença

**Ainda não definida.** Enquanto isso, nenhuma licença é concedida a terceiros. Os programas citados são software livre (GPL-3.0-or-later) e têm licença própria nos seus pacotes.

## Créditos

Todo o crédito pelos programas é dos autores do LarpCity e do LarpCity Neo, e das pessoas citadas nos repositórios deles. Este guia só tenta ajudar mais gente a testar com segurança.
