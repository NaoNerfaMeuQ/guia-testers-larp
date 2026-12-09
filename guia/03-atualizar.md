# 03 - Atualizar para uma versão nova

**Objetivo:** ter a versão nova **sem perder saves e configurações**. A regra mais importante: **mantenha a pasta antiga até a nova funcionar.**

> **Antes de qualquer atualização:** copie a pasta **`data`** (são seus saves) para outro lugar. Leva um minuto e protege o seu progresso.

## LarpCity regular

### Jeito mais fácil (recomendado)

1. Baixe o **`FULL`** da versão nova (veja [01](01-instalar-larpcity.md)).
2. Extraia em uma **pasta nova e vazia**. **Não** extraia por cima da `Larp` antiga, nem ao lado dela.
3. Na pasta nova, dê duplo clique em **`update-from-old-folder.cmd`**.
4. Ele **sugere a última pasta que você usou**. **Confira** que é a que tem os seus saves antes de apertar Enter. Ele **copia** os saves e **não os apaga**.
5. Ele traz: **saves e configurações** (`data`), **cache**, **pasta do jogo** (`game-dir.txt`), `controls.ini`, `options.ini` e **mods**.
6. Abra `series-s.cmd` (ou `series-x.cmd`) **na pasta nova**.

> **Dica:** se ele perguntar "mover ou copiar" o cache, escolha **Copiar (C)**. Assim a pasta antiga continua funcionando se você quiser voltar.

> **Um FULL extraído em pasta nova começa sem saves.** Por isso o passo 3 é importante (ou copie a pasta `data` à mão).

### Jeito alternativo: arquivo `UPDATE`

1. Baixe o `UPDATE.zip` da sua placa (o nome termina em `-UPDATE.zip`).
2. Extraia na pasta que **contém** a sua `Larp` (por exemplo `C:\Jogos`, se a sua pasta é `C:\Jogos\Larp`) e deixe **substituir** os arquivos.
3. **Confira** que não ficou `Larp\Larp`.

- Ele **troca `bin\larp.exe`** e também o **`bin\launch.ps1`**. Se você tinha **adicionado linhas** suas no `launch.ps1`, **refaça-as**.
- Ele **não toca** em `data\` nem em `cache\`.
- Esse jeito **substitui** a versão antiga. Para poder voltar, use o jeito fácil.

## O primeiro carregamento depois de atualizar

Depende **de onde você vem**. O `BUILD.txt` e a página da release trazem a linha **"Shader Cache Impact"**:

| Você vem de... | O que acontece |
|---|---|
| a mesma "família" (por exemplo, `rc.1` → versão final) | **NONE**: nada é refeito |
| uma versão **antiga** (por exemplo, `v1.2.x` → `v1.3.0`) | **FULL, uma vez**: todos os shaders são refeitos; alguns pipelines também. Leva de **10 a 60 minutos** |

**Deixe terminar.** Não apague o cache para "forçar".

## LarpCity Neo

**Não existe atualização.** Cada versão do Neo é uma instalação completa:

1. Baixe o `.zip` novo e extraia em uma **pasta nova**.
2. Rode **`copy-from-larp.cmd`** e informe a sua pasta `Larp` (ela é **só lida**).
3. Para manter saves feitos no Neo antigo, **copie** `LarpNeo\data\7952987A\saves` para a pasta nova.
4. **O cache do Neo geralmente não é reaproveitado** entre testes. Conte com **30 a 60 minutos** na primeira abertura.

## Não faça

- Apagar ou esvaziar `data` e `cache`.
- Apagar a pasta antiga antes de a nova funcionar.
- Extrair a versão nova por cima da antiga (exceto o `UPDATE`, que é feito para isso).

## Voltar para a versão antiga

Abra a pasta antiga. Se você **moveu** o cache, ela o reconstrói uma vez ao abrir. Seus saves continuam nela.
