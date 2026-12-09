# 05 - Deu problema? Como pedir ajuda

> **Atalho:** o [assistente](assistente.html) monta o texto do pedido para você (seção 2 da página).

Pedir ajuda direito faz você ser respondido **mais rápido**. Siga este roteiro.

## Passo 1: escolha o lugar certo

| Você usa | Abra o pedido (issue) aqui |
|---|---|
| LarpCity **regular** (`Larp`) | <https://github.com/larpcity/larp/issues> |
| LarpCity **Neo** (`LarpNeo`) | <https://github.com/larpcity/larpcity-neo/issues> |

> **Não** poste problemas do Neo no repositório do `larp`: lá, o suporte é das versões regulares. Se o **mesmo problema** acontece nas duas versões, avise no repositório regular.

Para criar o pedido, você precisa de uma **conta gratuita no GitHub** e do botão **New issue**. Antes, **procure** se alguém já relatou o mesmo problema e **comente nele**, em vez de abrir outro.

## Passo 2: junte as informações

Anote:

1. **A versão.** No Neo, é a **primeira linha** do `LarpNeo\logs\play.log` (começa com `larp build neo-...`). No regular, é o que aparece no título da janela (`LarpCity v...`).
2. **O seu PC**: modelo da placa de vídeo e a memória dela, versão do driver, processador, memória RAM, e se é **notebook** (qual modelo) ou desktop.
3. **O que você fez** e **o que aconteceu**, em passos.
4. **Acontece sempre** ou só às vezes?
5. **O que você mudou** nas configurações em relação ao padrão (ou "nada").

> **Como ver a versão do driver:** clique com o botão direito na área de trabalho → **Painel de Controle NVIDIA** → **Informações do sistema**.

## Passo 3: junte os logs (do jeito certo)

Use a ferramenta **`ferramentas\enviar-logs.cmd`**: feche o jogo, dê duplo clique e ela cria um ZIP na Área de Trabalho **já sem o seu nome de usuário**. Depois **abra o ZIP e revise** antes de anexar.

> Passo a passo completo, com o comando oficial `zip-logs` e como anexar no GitHub: **[09 - Como enviar logs do jeito certo](09-enviar-logs.md)**.

## Passo 4: cuide da sua privacidade

- Pedidos de ajuda no GitHub são **públicos**.
- A ferramenta troca seu nome de usuário e o nome do PC, mas **a revisão é sua**: procure seu nome, e-mail e dados pessoais.
- **Nunca** envie senhas, chaves, e-mails ou saves.

## Passo 5: escreva o pedido (modelo)

Copie e preencha:

```
Versão: (ex.: neo-t5 / v1.2.x)
PC: placa + memória / driver / processador / RAM / notebook ou desktop
O que aconteceu:
O que eu esperava:
Como repetir (passo a passo):
Acontece sempre? sim / não
O que eu mudei nas configurações: (ou "nada")
Anexos: ZIP do enviar-logs.cmd (play.log e, se travou, crash-...txt)
```

## Se o problema for desempenho (FPS baixo ou engasgos)

Ajuda muito informar:

- a **resolução** e o **upscaler** (DLSS/FSR);
- se a **geração de quadros** está ligada (e em quanto: 2x, 3x...);
- o que o painel **F9** mostra (uso da memória de vídeo e tempo de quadro);
- se o notebook está **na tomada** e em modo de **desempenho**.
