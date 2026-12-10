# 10 - Códigos de erro e como resolver

Este guia traduz e organiza o **Guia de problemas e crashes oficial** do LarpCity regular (`docs/troubleshooting-and-crashes.md`, repositório `larpcity/larp`). Ele é um **resumo em linguagem simples**. Se algo divergir, **vale o texto oficial**, que muda a cada versão:
<https://github.com/larpcity/larp/blob/main/docs/troubleshooting-and-crashes.md>

> **Vale para o LarpCity regular.** O Neo e outros projetos "larp" podem ter causas e nomes de arquivo diferentes. Mesmo assim, os códigos de erro do Windows (`0x887A0005`, etc.) significam a mesma coisa.

---

## Antes de tudo: onde ver o código do erro

1. Abra a pasta **`Larp\logs`** e leia o final do **`play.log`**.
2. Se o jogo travou, abra **`Larp\data\7952987A\crashes.log`** no Bloco de Notas.
3. Procure o número do erro (por exemplo `-2005270523` ou `0x887A0005`) na tabela abaixo.

---

## Tabela rápida

| Código | O que significa | O que fazer |
|---|---|---|
| **-2005270523** (`0x887A0005`) | **Placa de vídeo "removida"**: ela travou ou o driver reiniciou | [Seção A](#a-0x887a0005-ou-0x887a0006-placa-removida-ou-travada) |
| **-2005270522** (`0x887A0006`) | **Placa travada** | [Seção A](#a-0x887a0005-ou-0x887a0006-placa-removida-ou-travada) |
| **-1073741819** (`0xC0000005`) | **Acesso inválido à memória.** Se o `crashes.log` citar `amdxc64.dll` ao compilar shaders numa Radeon | [Seção B](#b-0xc0000005-em-radeon-rx-9000) |
| **-1073740791** (`0xC0000409`) | **Abortou.** Se a última mensagem for sobre `WaterTarget` | [Seção C](#c-0xc0000409-watertarget) |
| **-1073741515** (`0xC0000135`) | O Windows **não achou uma DLL** de que o `larp.exe` precisa | [Seção F](#f-0xc0000135-dll-não-encontrada) |
| **78** (`0x4E`) | O larp **parou de propósito**: sua placa **não tem ray tracing** | [Seção G](#g-código-78-placa-sem-ray-tracing) |
| **-2147483645** (`0x80000003`) | **Ponto de parada do jogo.** Depende do número `+0x...` no `crashes.log` | [Seção H](#h-0x80000003-pelo-número-0x-do-crashes-log) |

---

## A. `0x887A0005` ou `0x887A0006` (placa removida ou travada)

### Placa NVIDIA

**Causa:** o driver da NVIDIA reserva só **512 MB** para os shaders do jogo e isso enche logo depois da tela de carregamento.

**Solução:**
1. Abra o **PowerShell como administrador** (botão direito no Menu Iniciar).
2. Rode, trocando o caminho pelo da sua pasta `Larp`:
   ```powershell
   & "C:\Jogos\Larp\bin\larp.exe" nv-profile --mb 2048
   ```
   Em placas de **8 GB**, use `--mb 1024`.
3. Confira com o mesmo comando sem o `--mb`:
   ```powershell
   & "C:\Jogos\Larp\bin\larp.exe" nv-profile
   ```
4. Ative o **Resizable BAR** na BIOS e a **Programação de GPU acelerada por hardware** (HAGS) no Windows.

### NVIDIA: a placa é removida só depois de alguns minutos de jogo (e o `nv-profile` já foi feito)

A linha `no breadcrumbs (... 0x887A0004)` em versões antigas **não é o motivo**: só diz que os dados de diagnóstico estavam desligados. O motivo é o `0x887A0005` que vem depois.

Para descobrir o culpado, teste **uma mudança por vez**. Abra o **Prompt de Comando** na pasta `Larp`, rode **um** destes comandos e depois `series-s.cmd`, até o erro aparecer (ou o jogo durar bem mais que o normal):

| Ordem | Comando | O que faz |
|---|---|---|
| 1 | `set LARP_D3D12_DRED=1` | Não muda o jogo, mas o log passa a dizer **qual comando e qual endereço** travaram. **Anexe esse `play.log` ao pedido de ajuda.** |
| 2 | `set LARP_BYTE_VIEWS=0` | Usa outro tipo de acesso a buffers |
| 3 | `set LARP_SHADER_REPLACE=0` | Desliga os shaders de substituição (a primeira abertura refaz alguns pipelines) |

O primeiro que fizer o erro sumir aponta o suspeito. O log também avisa se o Windows (`TdrLevel`, `TdrDelay`) pode **congelar ou dar tela azul** num travamento da placa em vez de só fechar o jogo.

### Placa AMD (RX 6000, 7000 e 9000)

1. Abra o jogo com **`series-s.cmd`** primeiro (o `series-x` reserva mais memória).
2. **Apague a pasta `Larp\cache`** depois de atualizar o driver ou o `larp.exe`.
3. No `options.ini`, coloque `stream_budget = 2500` (para placas de 8 a 12 GB). Isso evita travamentos por falta de memória de vídeo ao entrar no mundo.

### Placa Intel Arc

As Arc **não são oficialmente suportadas** pelo regular. O repositório tem relatos abertos (`0x887A0006`) sem solução confirmada. Se testar: `set LARP_D3D12_DRED=1`, teste com ray tracing ligado e desligado, e anexe o `zip-logs`.

### Sobre o D3D12 do jogo

O `larp.exe` pede ao Windows o "Agility SDK" que vem em `bin\D3D12\`. Se esse arquivo faltar, ele usa o do Windows. Para testar sem ele: `set LARP_AGILITY=0`.

---

## B. `0xC0000005` em Radeon RX 9000

**Causa:** o compilador de shaders da AMD (`amdxc64.dll`) tem dois erros em placas RDNA 3 e 4 (RX 9060 XT, 9070 e 9070 XT).

**Solução:**
1. Na página de releases, pegue o **AMD Radeon [Test]** mais novo (pré-lançamento). Extraia o zip **UPDATE** por cima, ou use o **FULL** numa instalação nova.
2. **Apague a pasta `Larp\cache` inteira.** É obrigatório, senão o cache antigo continua causando o erro.
3. Abra com `series-s.cmd`.
4. Se um shader novo ainda travar num driver experimental, dá para pulá-lo com `$env:LARP_LEAVE_OUT = '<código-de-16-caracteres>'`.

---

## C. `0xC0000409` (WaterTarget)

Se a última mensagem for `(WaterTarget): no host copy of the texture; stopping`, ela sozinha **não prova** que faltou memória de vídeo. Olhe as linhas **anteriores** do `play.log`:

- **`host device: no D3D12 device; command lists will not run`**: a placa nem iniciou. Veja se ela atende aos requisitos do DirectX 12 e **atualize o driver**.
- **`host device: skipping adapter ...`**: só descartou uma placa. Veja se logo depois aparece `selected high-performance adapter`.
- Se houve um aviso **`no host texture`** antes do erro, **inclua essa linha** no pedido de ajuda.

**Notebook com duas placas (ou processador com vídeo integrado):** configure o `Larp\bin\larp.exe` como **Alto desempenho** em *Configurações → Sistema → Tela → Elementos gráficos*.

**Placas de 6 a 8 GB:**
- Use `series-s.cmd`, não o `series-x`.
- Deixe `stream_budget = default` (abaixo de 10 GB ele escolhe sozinho um terço da memória) ou use `2500` em placas de 8 a 12 GB. Evite números muito baixos.
- **Feche programas que usam memória de vídeo**: navegador, Wallpaper Engine e sobreposições.

**Memória do Windows:** aperte `Win+R`, digite `SystemPropertiesPerformance.exe`, vá em *Avançado → Memória virtual* e escolha **Tamanho gerenciado pelo sistema** num SSD com espaço livre.

---

## D. `Error: no replacement shaders: none of these folders exists`

Você abriu o `larp.exe` **fora** da pasta do pacote. Ele precisa estar em `Larp\bin\`, ao lado das pastas `shader-replace`, `dlss` e `fsr`. Abra o jogo pelo **`series-s.cmd`** ou **`series-x.cmd`**.

## E. A janela preta abre e fecha na hora

Causas possíveis:
- você **nunca rodou o `configure.cmd`**;
- o `game-dir.txt` aponta para a **pasta errada** (a certa tem o `game_scarlett_master.exe`);
- o `options.ini` tem um valor inválido (`frame_rate` só aceita **30, 40 ou 60**);
- você deu duplo clique direto no `larp.exe`.

**Solução:** rode o `configure.cmd`, confira o `options.ini` e abra o `series-s.cmd` **dentro de um Prompt de Comando já aberto**, para ler a mensagem de erro.

Se a mensagem for `options.ini: not an option: game_dir =`: **apague a linha `game_dir`** do `options.ini`. A pasta do jogo é escolhida pelo `configure.cmd` (que grava o `game-dir.txt`).

## F. `0xC0000135` (DLL não encontrada)

1. Instale o **Microsoft Visual C++ 2015-2022 Redistributable (x64)**, direto da Microsoft: <https://aka.ms/vs/17/release/vc_redist.x64.exe>
2. Reinicie o Windows **só se o instalador pedir**.
3. **Nunca baixe DLLs soltas** de outros sites.
4. Se persistir, abra pelo `series-s.cmd` ou `series-x.cmd` de um pacote **FULL completo**, não por um launcher de terceiros.

## G. Código 78 (placa sem ray tracing)

O `play.log` diz `host device: unsupported GPU`. A placa **não tem ray tracing por hardware**, então **não é suportada** (GTX 10, GTX 16, RX 5000 e anteriores).

- Com `LARP_ALLOW_NO_RT=1` o jogo abre, mas **deve travar nas cenas 3D**.
- Uma GTX 1660 (nível 1.0) abre, mas sem ray tracing em hardware, e os lugares iluminados indiretamente ficam **escuros**.
- No Linux (Wine/Proton), confira se a variável `VKD3D_CONFIG` **não** tem `nodxr`.

---

## H. `0x80000003`, pelo número `+0x...` do `crashes.log`

Abra `Larp\data\7952987A\crashes.log`, olhe a linha `#0` no fim (algo como `...dll+0x3e42541`) e procure o número:

| Número | Quando acontece | Causa e solução |
|---|---|---|
| **+0x2237178** ou **+0x2237320** | Fecha em **menos de 1 segundo** (`System Init, Frame 0`) | **O jogo não conseguiu montar os pacotes.** O `appdata0.rpf` está faltando, corrompido ou renomeado (por exemplo `appdata0 (1).rpf`), **ou** o `game_scarlett_master.exe` está numa pasta **acima** dos arquivos `.rpf`. Deixe o `.exe` **na mesma pasta** do `appdata0.rpf` e dos outros `.rpf`, e rode o `configure.cmd` de novo. |
| **+0x3e42541** | Alguns segundos depois da tela de título | Falta o arquivo `data\ttdb\graphics\ttdb_graphics.ttpf` (34.411.776 bytes). Confira se a pasta do jogo está **completa** e se o `game-dir.txt` aponta para ela. |
| **+0x247af2d** | Ao iniciar, depois de **mudar a resolução** | Builds antigas travavam com resoluções diferentes do padrão. **Atualize**, ou apague a linha `resolution = ...` do `data\7952987A\settings.ini`. Para ultrawide, use `3440x1440` ou `5120x1440`. |
| **+0x2219650** | Nas telas de abertura, no **Series S** | O Series S **não aceita** DLAA nativo (`upscaler_mode = native`). Troque para `quality` ou `performance` no `settings.ini`, ou use o `series-x.cmd`. |
| **+0x1ce6e13** ou **+0x29defb1** | Na abertura ou 1 a 4 minutos no carregamento | Arquivos `.rpf` **truncados ou zerados** (cópia interrompida), como `story000_restofworld.rpf` ou `levels.rpf`. **Copie de novo** os arquivos corrompidos da origem. |
| **+0x4dcbc9d** | Cerca de 15 segundos depois de abrir | O jogo não conseguiu iniciar o **áudio espacial** do Windows. Corrigido no larp (fica sem som até trocar o dispositivo). Se ajudar: *Configurações → Sistema → Som → seu dispositivo → Som espacial → Windows Sonic*, e depois volte para **Desativado**. |
| **+0x2215c35** ou **+0x23cf683** | **Congela por 30 segundos** e fecha | O "vigia" do jogo achou que travou (em geral, compilação de shaders ou disco lento). **Abra de novo**: o cache é mantido e continua de onde parou. |

---

## Problemas visuais, de áudio e de controle

| Sintoma | O que fazer |
|---|---|
| **Controle, teclado ou mouse não respondem na tela de título** | Espere o **contador de pipelines** no alto da tela chegar ao fim (a entrada fica travada até lá). Se o controle ainda não responder, **feche o Steam** (o Steam Input "rouba" o controle). |
| **Tela cinza depois do contador chegar a 100%** | É normal: é a tela parada do jogo. Aperte **Enter** (teclado) ou **Start/A** (controle). Se ficar cinza ou preta por minutos com som tocando, anexe o `zip-logs` num pedido de ajuda. |
| **Monitor 1440p mostra tela branca com `Alt+Enter` no `series-x.cmd`** | Problema conhecido. Jogue em **janela normal**, use um utilitário de borderless de terceiros, ou use o `series-s.cmd`. |
| **Faltam vozes ou áudio em ligações** | Corrigido a partir de `v2026.12.05-enhanced-v5`. **Atualize o `larp.exe`.** Se o ícone ou as legendas tremem com a geração de quadros ligada, desligue **Frame Generation** no F10. |
| **O Defender acusa o `larp.exe` ou o zip** | O guia oficial diz que é falso positivo (o programa não é assinado e altera um executável na memória). O código-fonte está no repositório para você conferir. **Não** desligue o antivírus por causa disso sem entender o risco. |
| **`controls.ini` parece ignorado** | O `play.log` diz `loaded custom controls.ini` ou `no controls.ini found`. Coloque o arquivo **ao lado do `options.ini`**, na raiz de `Larp\`. No jogo, **F10 → Controls** edita ao vivo. |
| **Os pipelines recompilam em toda abertura** | Veja se a release tem cache **NONE** (nunca recompila). Confira se você não **alterna entre duas pastas** extraídas (o `cache\` fica na pasta do jogo), se o antivírus não está **apagando o `cache\`**, e se você não atualizou por cima com "apagar arquivos extras". Ao mudar de pasta, copie `cache\`, `data\` e `game-dir.txt`. |
| **O Windows avisa pouca memória ("commit")** | O log diz `Windows commit headroom fell below 4 GiB`. Veja no **Gerenciador de Tarefas → Desempenho → Memória** se o limite está perto. Procure um **programa em segundo plano** que cresce, antes de mexer no arquivo de paginação. |
| **Preso na visão em primeira pessoa** | É uma configuração salva, não o save. Aperte **F7**, ou ponha `first_person = off` no `settings.ini`. |
| **Sombras quadriculadas (pior acima de 1080p)** | Tente, em ordem: sombras locais de RT em **Low**; `series-s.cmd`; **Texture detail** no máximo. Se o problema continuar em placa NVIDIA, no `settings.ini`: `directional_screen_space_shadow_quality = 0`, `rt_directional_shadows = low` e `shadow_soft_shadows = low`. |
| **Engasga a cada 5 segundos, fica mais lento com o tempo, áudio chia** | **Atualize** para v1.1.8 ou mais nova (corrige travadas de 5 s e vazamento de memória). Contra engasgos ao dirigir: `LARP_PIPELINE_WAIT_MS=8`, arquivo de paginação num SSD, e acompanhe o painel **F9**. |
| **Monitor 240 Hz "Sem sinal" em tela cheia sem borda** | Corrigido na v1.1.8. **Atualize.** |
| **Gatilho do DualSense travado** | Corrigido na v1.1.8. **Atualize.** |
| **Radeon `0x887A0005` ao entrar no mundo** | Use a build `v1.1.8-amd` ou um pré-lançamento `-amd` mais novo. Se persistir, rode uma vez com `LARP_D3D12_DRED=1` e anexe o `zip-logs`. |

---

> **DLSS com Streamline dando `0xBAD00004` ou "NGX is not ready"?** Veja o [guia 11](11-streamline-dlss-frame-generation.md).

---

## Linux / Proton

- Use o zip **Linux/Proton** e os scripts da pasta `linux/` (veja o `README-LINUX.txt`). **Não** use `configure.cmd` nem `series-x.cmd`.
- **Mundo preto, mas a interface aparece:** o Wine usa um `d3dcompiler_47.dll` falso. Rode `linux/setup.sh` ou `winetricks -q d3dcompiler_47`.
- **NVIDIA 12 GB sem memória ao entrar no mundo:** teste `LARP_WINE_NO_SPARSE=0` uma vez (o padrão `1` existe por causa de um erro de mapeamento do Proton).
- **AMD RDNA 2 com cache corrompido (RADV):** ponha `LARP_PIPELINE_BLOBS=0` no `linux.env`.
- **AMD RDNA 4 (RX 9060/9070) com a placa removida após alguns minutos, com ray tracing:** com o Mesa 26.2.x, exporte `RADV_DEBUG=bvh4` antes do `linux/run.sh`. É um contorno **por sistema**, e o Mesa 26.3 já traz correções.
- **`Unable to read VR Path Registry`** é inofensivo sem VR. Não instale o SteamVR.

---

## Como pedir ajuda com o erro

1. Anote o **código** e o **número `+0x...`** do `crashes.log`.
2. Feche o jogo e gere os logs (veja o [guia 09](09-enviar-logs.md)).
3. Abra o pedido pelo formulário oficial (veja o [guia 05](05-pedir-ajuda.md)) e informe o código, a placa, o driver e o que você já tentou desta página.

> Uma linha `shader: 29 of the title's 29 compute programs ... did not translate` aparece em toda abertura e **não é causa de crash**. Já um aviso `does not translate` com um `hash=` é outro programa e deve ir no pedido de ajuda.
