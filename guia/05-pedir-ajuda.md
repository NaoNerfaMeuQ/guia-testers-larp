# 05 - Deu problema? Como pedir ajuda

> **Atalho:** o [assistente](assistente.html) monta o texto do pedido para você (seção 2 da página). Não sabe abrir o assistente? Veja o [guia 00](00-abrir-o-assistente.md).

> **Antes de pedir ajuda:** procure o seu código de erro no [guia 10](10-codigos-de-erro.md). Muitos erros já têm solução.

Pedir ajuda direito faz você ser respondido **mais rápido**. E, no LarpCity regular, **pedidos incompletos podem ser fechados** sem resposta. Siga este roteiro.

---

## Passo 1: escolha o lugar certo

| Você usa | Abra o pedido (issue) aqui | Regras |
|---|---|---|
| LarpCity **regular** (`Larp`) | <https://github.com/larpcity/larp/issues> | **Formulário obrigatório** (abaixo) |
| LarpCity **Neo** (`LarpNeo`) | <https://github.com/larpcity/larpcity-neo/issues> | Sem formulário; o README do Neo pede as informações do Passo 3 |

> **Não** poste problemas do Neo no repositório `larp`, nem o contrário. Se o **mesmo problema** acontece nas duas versões, relate no repositório **regular**.

Para abrir um pedido, você precisa de uma **conta gratuita no GitHub**.

### Tem só uma **dúvida** (instalar, controles, ajustar)?

O formulário do LarpCity regular manda você **perguntar antes** no chat da comunidade (Fluxer), em vez de abrir um pedido de bug. O link vem do próprio repositório oficial: <https://fluxer.gg/AIsq2bg7>

O repositório oficial também tem um **Guia de problemas e crashes** (códigos de erro conhecidos, tela preta, áudio, cache) e um **FAQ**. Leia antes de abrir um pedido:
<https://github.com/larpcity/larp/blob/main/docs/troubleshooting-and-crashes.md> e <https://github.com/larpcity/larp/blob/main/docs/faq.md>

---

## Passo 2: o que o formulário do LarpCity regular exige

Ao clicar em **New issue** no repositório regular, você só consegue abrir um pedido **pelo formulário** ("Bug / Crash Report"; pedidos em branco estão desligados). **Todos os campos com asterisco são obrigatórios.**

| Campo (em inglês, como no site) | O que colocar |
|---|---|
| **Platform & Release Channel** | NVIDIA / AMD / Linux e o canal (estável ou teste) |
| **Larp Version & Build Commit** | Está no arquivo `BUILD.txt` ou nas primeiras linhas do `logs\play.log` |
| **Console Profile** | `series-s` ou `series-x` (o que você usa para abrir) |
| **Hardware, Driver & OS** | **Modelo exato da placa**, **versão exata do driver**, processador, RAM e versão do Windows. No Linux: a versão do Mesa ou do Proton |
| **What Happened & Steps to Reproduce** | O que quebrou, **quando** (ao abrir, ao compilar shaders, ao entrar no mundo, depois de X minutos) e se acontece **sempre** |
| **Active Settings, Env Vars & Mods** | O que você mudou no `settings.ini`, variáveis `LARP_*` e mods. Se for tudo padrão, escreva **stock / no mods** |
| **Logs** | O **ZIP** do `zip-logs`, **ou** o `logs\play.log` **mais** o `data\<id>\crashes.log` |

E três **caixinhas obrigatórias**:

1. ☑ Testei na **versão mais recente** do meu canal.
2. ☑ **Procurei** pedidos abertos e este **não é duplicado**.
3. ☑ O pedido **não contém** arquivos do jogo, dumps, chaves nem links de pirataria.

> O formulário avisa que pedidos **sem os dados do hardware e sem o `play.log` ou o `zip-logs`** podem ser **fechados como incompletos**.

### Erro de GPU ("device removed", códigos `0x887A0005`, `0x887A0006` ou `-2005270523`)

O formulário pede para você **rodar uma vez com `LARP_D3D12_DRED=1`** e anexar **esse** log. No LarpCity regular, as variáveis `LARP_*` costumam ser definidas no arquivo `bin\launch.ps1`: adicione, junto das outras linhas `$env:`, a linha:

```powershell
$env:LARP_D3D12_DRED = '1'
```

Abra o jogo, repita o erro, feche e **envie o log**. Depois, **apague essa linha**, porque ela deixa o jogo mais lento. *(No Neo, a mesma ideia vai no arquivo `bin\neo-switches.txt`: veja o [guia 02](02-instalar-neo.md).)*

---

## Passo 3: no Neo (sem formulário)

O repositório do Neo aceita pedido em branco, mas o **README do Neo** diz o que informar. Inclua:

1. **A primeira linha do `LarpNeo\logs\play.log`** (começa com `larp build neo-...`), que identifica a versão.
2. **Placa, driver e processador.**
3. **O `play.log` anexado, em ZIP.**
4. Se o jogo **travou**: o arquivo **`crash-<data>-<hora>.txt`** (a janela mostra uma linha `larp crashed: ...` com o nome dele).

> **Segurança no repositório do Neo:** nunca execute comandos nem arquivos que **outros usuários postam** em comentários. O próprio repositório avisa que esses comentários são removidos automaticamente, e que o Neo só deve ser baixado dos **Releases oficiais**.

---

## Passo 4: anexe o log **completo**

- Anexe o **arquivo inteiro** (`play.log`), **não** um pedaço colado no texto e **não** uma foto da tela. Quem ajuda precisa da **sequência completa** do que aconteceu, e o começo do arquivo (que mostra versão, placa e driver) é essencial.
- Use a ferramenta **`enviar-logs.cmd`**: ela junta o `play.log` inteiro e os outros arquivos certos num ZIP, **já sem o seu nome de usuário**. Veja o [guia 09](09-enviar-logs.md).
- Se você usa o **regular**, o `zip-logs` oficial também serve (e é o que o formulário prefere).
- **Revise o ZIP** antes de anexar.

## Passo 5: cuide da sua privacidade

- Pedidos no GitHub são **públicos**.
- A ferramenta troca seu nome de usuário e o nome do PC, mas **a revisão é sua**: procure seu nome, e-mail e dados pessoais.
- **Nunca** envie senhas, chaves, e-mails ou saves.

---

## Se o problema for desempenho (FPS baixo ou engasgos)

Ajuda muito informar:

- a **resolução** e o **upscaler** (DLSS/FSR);
- se a **geração de quadros** está ligada (e em quanto: 2x, 3x...);
- o que o painel **F9** mostra (uso da memória de vídeo e tempo de quadro);
- se o notebook estava **na tomada** e em modo de **desempenho**.

## Modelo de texto (para o Neo ou para ajudar a preencher o formulário)

```
Versão / build: (primeira linha do play.log)
Plataforma: NVIDIA / AMD / Linux  |  Perfil: series-s / series-x
PC: placa exata + memória / driver exato / processador / RAM / Windows / notebook ou desktop
O que aconteceu:
Quando (ao abrir, ao entrar no mundo, depois de X minutos):
Acontece sempre? sim / não
Passos para repetir:
O que eu mudei (settings.ini, variáveis LARP_*, mods) — ou "stock / no mods":
Anexos: ZIP do enviar-logs.cmd (play.log completo e, se travou, crash-*.txt)
```
