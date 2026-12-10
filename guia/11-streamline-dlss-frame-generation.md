# 11 - Streamline: geração de quadros da NVIDIA (DLSS-G)

Este tutorial mostra como ligar a **geração de quadros pelo NVIDIA Streamline** no LarpCity regular. É um recurso **opcional e avançado**: só mexa nisso se o jogo já abre e funciona sem ele.

> ⚠️ **Só para placas NVIDIA RTX 40 ou mais novas.** A geração de quadros da NVIDIA (DLSS-G) **não funciona em RTX 20 e 30**. Nessas placas, o DLSS normal (upscaling) já funciona sem o Streamline, e para geração de quadros use a opção de FSR do próprio jogo (F10).

> **Origem e limites deste texto:** é um tutorial de usuário, escrito para a **v1.1.12**, e foi **testado numa RTX 4070, driver 621.47, Streamline 2.14.16**. Nas versões novas (como a v1.3.0) a pasta, os nomes ou o comportamento podem ser diferentes. Se algo divergir, vale o `README` do seu download.

---

## Parte 1: instalar o Streamline

1. **Baixe o SDK oficial da NVIDIA:** <https://github.com/NVIDIAGameWorks/Streamline/releases>. Dentro dele, os arquivos que você precisa ficam na pasta **`bin\x64`**.
2. **Crie a pasta `Larp\bin\streamline\`** (bem ao lado do `larp.exe`, dentro de `bin`).
3. **Copie estes 5 arquivos** de `bin\x64` do SDK para a pasta `streamline`:
   - `sl.interposer.dll`
   - `sl.common.dll`
   - `sl.dlss_g.dll`
   - `sl.reflex.dll`
   - `sl.pcl.dll`
4. **Copie também o `nvngx_dlssg.dll`** que já está em `Larp\bin\dlss\` para dentro da pasta `streamline`.
5. **Abra o jogo.** Aperte **F10** e ajuste:
   - **Frame generation pacing → Streamline**
   - **Reflex → On**
6. **Feche e abra o jogo de novo** (precisa reiniciar).

> Baixe o SDK **só do endereço oficial da NVIDIA** acima. Não baixe DLLs soltas de outros sites.

---

## Parte 2: correção para a v1.1.12 (DLSS não funciona com o Streamline)

**Sintoma:** depois de ligar o Streamline, aparece o erro **`0xBAD00004` (FeatureNotFound)** ou a mensagem **"NGX is not ready"**.

**Causa:** um problema no caminho em que o NGX procura os modelos, na v1.1.12.

**Solução:** copie o `nvngx_dlss.dll` de `bin\dlss` para `bin\streamline`.

Jeito fácil: abra o **PowerShell na pasta `Larp`** (Shift + botão direito na pasta → *Abrir no Terminal*) e rode:

```powershell
Copy-Item .\bin\dlss\nvngx_dlss.dll .\bin\streamline\ -Force
```

Abra o jogo de novo. O **upscaling do DLSS** e a **geração de quadros** devem funcionar. Não precisa apagar o cache nem reinstalar o driver.

---

## Como saber se a geração de quadros está ligada

- No **F9**, o painel pode mostrar **30 FPS** em vez de **30 (60)** quando o Streamline está ativo. Isso **não** quer dizer que não funcionou.
- Para conferir, abra o **F10** e procure **DLSS-G through Streamline: 2x** (mostrando `2x`).

---

## Se der errado

| O que aconteceu | O que fazer |
|---|---|
| **`0xBAD00004` ou "NGX is not ready"** | Faça a **Parte 2** (copiar o `nvngx_dlss.dll`). |
| **A opção "Streamline" não aparece no F10** | Confira se os 6 arquivos estão em `Larp\bin\streamline\` e se a sua placa é **RTX 40 ou mais nova**. |
| **O jogo não abre mais** | **Apague a pasta `Larp\bin\streamline\`** ou volte o *pacing* para a opção padrão. Ela só existe para este recurso, então apagá-la desfaz tudo. |
| **Minha placa é RTX 20 ou 30** | O DLSS-G não é suportado. Use o DLSS normal e a geração de quadros por FSR (F10). |

Se o problema continuar, siga o [guia 05](05-pedir-ajuda.md) e informe no pedido que o **Streamline** estava ligado, com a versão do SDK e do driver.
