# 02 - Instalar o LarpCity Neo (versão experimental)

> **Antes de começar:** o Neo é um **teste**. Ele é uma reescrita do programa e teve **muito menos testes** que o LarpCity regular. Pode **travar, ter erros visuais ou rodar pior**. Se você nunca testou, comece pelo [LarpCity regular](01-instalar-larpcity.md).
>
> Seus saves e sua pasta `Larp` **não são alterados** pelo Neo. Para desinstalar, basta **apagar a pasta `LarpNeo`**.

Tempo total: uns **15 minutos** para instalar, mais **30 a 60 minutos** de espera no primeiro carregamento.

## Como saber que é o Neo

- A pasta se chama **`LarpNeo`** (e não `Larp`).
- O título da janela do jogo começa com **"LarpCity Neo"**.
- A **primeira linha** do arquivo `LarpNeo\logs\play.log` começa com `larp build neo-...`.

## Passo 1: baixar

1. Abra <https://github.com/larpcity/larpcity-neo/releases>.
   > **Cópia alternativa:** os mesmos arquivos (neo-t1 a neo-t5) também estão em <https://git.gtahub.st/gamingwithhomie69/larpcity-neo-full/releases>, num servidor Forgejo (não é o GitHub). Quem publica ali é uma conta pessoal (`gamingwithhomie69`) e a página diz que é uma **cópia** do projeto. O guia **não consegue confirmar** que ela é oficial: prefira o GitHub e, em qualquer dos dois, **confira o SHA-256** do arquivo com o `sha256.txt` da mesma página.
2. Escolha a versão mais recente (todas são marcadas como teste).
3. Abra **Assets** e baixe o `.zip` da sua placa:
   - `...-windows-nvidia-FULL.zip` para **NVIDIA**,
   - `...-windows-amd-FULL.zip` para **AMD** (**muito experimental**: nunca foi testado pelos autores em uma placa AMD).

> Não existe arquivo "UPDATE" no Neo. Toda versão é uma instalação completa.

## Passo 2: extrair em uma pasta NOVA

1. Clique com o botão direito no zip e escolha **Extrair tudo**.
2. Extraia para um lugar como `C:\Jogos`. **Nunca** dentro da pasta `Larp` e **nunca** dentro da pasta do jogo.
3. Você vai ter uma pasta **`LarpNeo`**. **Extraia o zip inteiro**: as pastas `bin\dlss` e `bin\fsr` precisam estar lá.

## Passo 3: dizer onde está o jogo (escolha UMA opção)

**Opção A: você já usa o LarpCity regular** → dê duplo clique em **`copy-from-larp.cmd`** e informe a sua pasta `Larp`. Ele **copia** a pasta do jogo, os saves e as configurações para o Neo. A sua pasta `Larp` **só é lida**, nunca alterada.

**Opção B: você nunca usou o LarpCity** → dê duplo clique em **`configure.cmd`** e escolha a pasta do seu jogo.

## Passo 4: abrir o jogo

| Arquivo | Use se |
|---|---|
| **`series-s.cmd`** | sua placa tem **6 a 12 GB** de memória de vídeo (recomendado) |
| **`series-x.cmd`** | sua placa tem mais memória |

## Passo 5: esperar o primeiro carregamento

- O Neo **reconstrói o cache de shaders** na primeira abertura: de **30 a 60 minutos**, com uma barra de progresso no alto. **Não feche.**
- Na **AMD**, há ainda uns **10 a 20 minutos** do driver compilando.
- Quando terminar, aperte **Enter** na tela cinza.
- **Não aponte o Neo para o cache da pasta `Larp`.** Os formatos são diferentes.

## Se o jogo fechar sozinho por "device removed" (NVIDIA)

O README do Neo recomenda:

1. Abra o **Prompt de Comando como administrador** (aperte Windows, digite `cmd`, clique com o botão direito e escolha **Executar como administrador**).
2. Rode (troque pelo seu caminho):

```
"C:\Jogos\LarpNeo\bin\larp.exe" nv-profile
```

3. Se ainda acontecer, crie o arquivo `LarpNeo\bin\neo-switches.txt` (um arquivo de texto) com a linha:

```
LARP_D3D12_DRED=1
```

e **envie o `play.log`** em um pedido de ajuda ([05](05-pedir-ajuda.md)). Isso faz o jogo registrar mais informações sobre o erro.

## Opções avançadas: o arquivo `neo-switches.txt`

O Neo tem muitos "interruptores" para testadores, **todos desligados por padrão**. Para usar um, crie o arquivo `LarpNeo\bin\neo-switches.txt` e escreva `NOME=valor`, uma por linha. **Só mexa se um relato de ajuda pedir.** Variáveis digitadas no PowerShell **não funcionam**: o atalho as apaga.

## Placa com 6 a 8 GB: dica oficial

No arquivo `LarpNeo\options.ini`, troque `graphics_mode = default` por `graphics_mode = low`. Isso ajuda placas pequenas e é a dica do README para evitar travamentos em sessões longas. Veja [04 - Configurar](04-configurar.md).

## Problemas que os autores já conhecem (versão t5)

- Pode travar depois de **muito tempo de jogo**, principalmente em placas de **6 a 8 GB**, durante cenas de carregamento. Fechar outros programas que usam a placa e usar `graphics_mode = low` ajuda.
- **Geração de quadros em 3x ou 4x** travou o driver NVIDIA para algumas pessoas: use **2x**.
- Sombras de ray tracing podem ficar "fantasmas" ou quadradas em Alto/Ultra: use **Baixo**.
- Em tela ultrawide, o HUD fica esticado.
- Desempenho **não foi validado**: ele pode ficar abaixo da versão regular.

## Voltar atrás ou desinstalar

1. **Para guardar seus saves do Neo**, copie antes a pasta `LarpNeo\data\7952987A\saves`.
2. **Apague a pasta `LarpNeo`.** Pronto. Nada foi instalado em outro lugar.

## Deu certo? Checklist

- [ ] A pasta se chama `LarpNeo` e foi extraída por inteiro.
- [ ] Você rodou `copy-from-larp.cmd` **ou** `configure.cmd`.
- [ ] Você esperou o primeiro carregamento terminar.
- [ ] Você sabe que o Neo é um teste.
