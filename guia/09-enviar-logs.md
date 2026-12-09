# 09 - Como enviar logs do jeito certo

**Log** é o arquivo onde o programa anota o que aconteceu. Quem mantém o projeto precisa dele para entender o seu problema. **Sem log, quase nunca dá para ajudar.**

> Os pedidos de ajuda no GitHub são **públicos**. Qualquer pessoa pode ler o que você anexar. Por isso, **revise** os logs antes de enviar.

> **O log tem que ser o arquivo inteiro.** O formulário do LarpCity regular avisa que pedidos **sem o `play.log` ou o `zip-logs`** (e sem os dados do hardware) podem ser **fechados como incompletos**. Não cole só um pedaço e não mande foto da tela: o começo do arquivo, que mostra versão, placa e driver, é essencial. Veja as regras completas no [guia 05](05-pedir-ajuda.md).

---

## Jeito mais fácil: a ferramenta `enviar-logs.cmd`

Esta pasta de guias tem a ferramenta **`ferramentas\enviar-logs.cmd`**. Ela faz tudo por você:

1. Procura a sua pasta `Larp` ou `LarpNeo`.
2. Copia **só** os arquivos de diagnóstico (veja a lista abaixo).
3. **Troca o seu nome de usuário do Windows e o nome do PC** por `USUARIO` e `PC` nas cópias.
4. Cria um **ZIP na Área de Trabalho**, pronto para anexar.

**Como usar:**

1. Guarde `enviar-logs.cmd` e `enviar-logs.ps1` **juntos** (podem ficar dentro da pasta `Larp` ou `LarpNeo`, ou em qualquer outro lugar).
2. **Feche o jogo.**
3. Dê **duplo clique** em `enviar-logs.cmd`.
4. Se ele não achar a sua pasta, cole o caminho dela (a que tem `bin\larp.exe`).
5. Quando terminar, ele abre a Área de Trabalho com o ZIP selecionado.

**O que vai no ZIP:** `logs\play.log`, os `logs\crash-*.txt` (se o jogo travou), `BUILD.txt`, `options.ini`, `recommended-settings.txt` (no Neo) e `data\7952987A\settings.ini`.

**O que ele nunca inclui:** saves, cache, arquivos do jogo, senhas.
**O que ele não faz:** não altera nenhum arquivo seu e **não envia nada pela internet**.

---

## Jeito oficial da versão regular: `zip-logs`

O LarpCity regular tem um comando próprio que cria o ZIP de logs:

1. Abra o **Prompt de Comando** dentro da pasta `Larp`.
2. Rode:

```
bin\larp.exe zip-logs
```

3. O ZIP aparece em `Larp\logs` com o nome `larp-logs-...zip`. Ele também reúne notas dos pipelines e o `BUILD.txt`.

> Os launchers `.bat` também criam esse ZIP **depois de um travamento**.
> **Esse ZIP não troca o seu nome de usuário.** Abra e revise antes de anexar.
> No **Neo**, o comando `zip-logs` pode **não existir** na sua versão: use a ferramenta acima.

**Linux:** o `play.log` fica em `~/.local/share/larp`.

---

## Passo obrigatório: revisar antes de enviar

1. **Abra o ZIP** (dê duplo clique) e abra o `play.log` no **Bloco de Notas**.
2. Use **Ctrl + F** para procurar o seu **nome**, o seu **e-mail**, nomes de pastas pessoais e o nome do seu computador.
3. **Apague** o que não quiser tornar público. Se apagar, salve e recoloque no ZIP.
4. **Nunca** anexe: saves, senhas, chaves, documentos, nem fotos.

> **Por que isso importa:** o log registra os **caminhos das pastas**, e o caminho do Windows contém o **seu nome de usuário** (por exemplo `C:\Users\SEUNOME\...`). A ferramenta troca isso, mas a **revisão é sua**.

---

## Como anexar no GitHub

1. Entre no repositório certo (**regular** ou **Neo**; veja o [guia 08](08-diferenca-entre-projetos.md)) e vá em **Issues → New issue**.
2. Preencha o texto (use o [assistente](assistente.html) para montá-lo).
3. **Arraste o ZIP** para dentro da caixa de texto. O GitHub o envia e mostra o link.
4. Clique em **Submit new issue**.

> **Um problema por pedido.** Se você tem dois problemas diferentes, abra dois pedidos.

---

## Se o jogo travou (crash)

- No **Neo**, a janela mostra uma linha **`larp crashed: ...`** que cita um arquivo `logs\crash-<data>-<hora>.txt`. **Anexe esse arquivo também** (a ferramenta já o inclui).
- Escreva **o que estava acontecendo** no momento: em qual cena, depois de quanto tempo de jogo.
- Para **"device removed"** (NVIDIA) no Neo: siga o [guia 06](06-problemas-comuns.md) e anexe o `play.log` **depois** de ligar o registro extra.

## Resumo de uma linha

> **Feche o jogo → duplo clique em `enviar-logs.cmd` → revise o ZIP → arraste no pedido de ajuda.**
