# 01 - Instalar o LarpCity (versão regular)

> **Atalho:** o [assistente interativo](assistente.html) monta este passo a passo **para o seu PC** (placa, memória, primeira instalação ou atualização).

Tempo: uns **15 minutos** para instalar, mais **10 a 60 minutos** de espera no primeiro carregamento.
Exemplos abaixo usam a **v1.3.0**. Os nomes mudam a cada versão: pegue sempre a marcada como **Latest**.

## Passo 1: baixar

1. Abra <https://github.com/larpcity/larp/releases>.
2. Na versão **Latest**, abra a lista **Assets**.
3. Baixe o arquivo **`FULL`** da sua placa:

| Sua placa | Arquivo (exemplo da v1.3.0) |
|---|---|
| **NVIDIA** (Windows) | `larp-v1.3.0-windows-FULL.zip` |
| **AMD** (Windows) | `larp-v1.3.0-amd-windows-amd-FULL.zip` |
| **Linux / Proton** | `larp-v1.3.0-linux-linux-FULL.zip` |

> **Não baixe o `UPDATE`** na primeira instalação: ele só troca arquivos de quem já tem o LarpCity.
> **Intel Arc:** a v1.3.0 diz que a série A **não consegue iniciar**. Veja a página de releases para novidades.
> O Windows ou o antivírus às vezes **bloqueia** ou **apaga** o zip. Baixe **só da página oficial** e veja a seção "O Windows bloqueou" em [06](06-problemas-comuns.md).

## Passo 2: extrair

1. Clique com o botão direito no zip → **Extrair tudo**.
2. Escolha um lugar como `C:\Jogos`. **Nunca** dentro da pasta do jogo.
3. Você terá uma pasta chamada **`Larp`**. É ela que você vai usar.

## Passo 3: dizer onde está o jogo

1. Dentro da `Larp`, dê **duplo clique** em **`configure.cmd`**.
2. Escolha a **pasta do seu jogo** (a que tem o `.exe` do jogo).
3. Isso cria o arquivo `game-dir.txt`. Você faz **uma vez só**.

## Passo 4 (só NVIDIA): evitar um travamento comum

1. Aperte **Windows**, digite **PowerShell**, clique com o botão direito → **Executar como administrador**.
2. Entre na pasta `Larp` (troque pelo seu caminho):

```powershell
cd "C:\Jogos\Larp"
```

3. Rode **um** dos comandos, conforme a **memória da sua placa**:

| Memória da placa | Comando |
|---|---|
| 8 a 10 GB | `.\bin\larp.exe nv-profile --mb 1024` |
| Outros tamanhos | `.\bin\larp.exe nv-profile --mb 2048` |

Para **só verificar** se já está configurado, rode `.\bin\larp.exe nv-profile` sem nada depois.

> **Notebook com placa integrada + dedicada:** em **Configurações do Windows → Sistema → Tela → Elementos gráficos**, coloque o `larp.exe` em **Alto desempenho**.
> Se você criou **à mão** um perfil no NVIDIA Profile Inspector com o caminho do `larp.exe`, ele pode causar "device removed". **Apague esse perfil** e use o comando acima.

## Passo 5: abrir o jogo

Dê duplo clique em um destes:

| Arquivo | Para placas com... |
|---|---|
| **`series-s.cmd`** | **8 a 12 GB** de memória de vídeo (o README mais novo). Em placas de **6 GB**, os READMEs anteriores também recomendam este. |
| **`series-x.cmd`** | **16 GB ou mais** |

> **Não sabe quanta memória a sua placa tem?** `Ctrl + Shift + Esc` → **Desempenho** → **GPU** → **Memória de GPU dedicada**.

## Passo 6: esperar o primeiro carregamento (importante!)

- A **primeira abertura é lenta**: a v1.3.0 fala em cerca de **10 a 30 minutos**, e os READMEs mais antigos em **30 a 60**. Depende do seu PC. Uma barra de progresso aparece no alto da tela.
- **Não feche**, mesmo parecendo parado.
- Quando terminar, aperte **Enter** (ou Start/A no controle) na tela cinza.
- **As próximas aberturas são rápidas.**

## Teclas úteis

| Tecla | O que faz |
|---|---|
| **F9** | painel com FPS e uso de memória |
| **F10** | menu de configurações |
| **F7** | visão em primeira pessoa |

- Teclado e mouse funcionam sem configurar. Para mudar teclas: copie `controls.example.ini`, renomeie a cópia para `controls.ini` e edite.
- O atalho **pula o vídeo de abertura**. Para ver o vídeo, abra o Prompt de Comando na pasta `Larp` e digite `series-s.cmd -Intro`.

## Linux / Proton (resumo)

- O pacote usa o script `run.sh` com Proton.
- Se o jogo **abrir sem mostrar nenhuma imagem**, o script avisa e sugere um **GE-Proton** (variável `PROTONPATH=`).
- **Saves** ficam em `~/.local/share/larp` e o **cache** em `~/.cache/larp`, **fora** da pasta do programa.

## Deu certo? Checklist

- [ ] O jogo abriu e passou da tela cinza.
- [ ] Você sabe onde está a pasta `Larp`.
- [ ] Você **não vai apagar** as pastas `data` (saves) e `cache`.

Algo deu errado? Veja [06 - Problemas comuns](06-problemas-comuns.md) e [09 - Enviar logs](09-enviar-logs.md).
