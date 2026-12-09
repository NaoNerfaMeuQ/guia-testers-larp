# 06 - Problemas comuns

Cada item tem **o problema**, **por que acontece** e **o que fazer**. Se o seu caso não estiver aqui, vá para [05 - Pedir ajuda](05-pedir-ajuda.md).

---

## "O jogo parece travado na primeira abertura"

**Por quê:** ele está construindo o cache de shaders. É **normal** e leva de **30 a 60 minutos** (e mais uns 10 a 20 em AMD).
**O que fazer:** **espere**. Procure a **barra de progresso no alto** da tela. Não feche. Depois disso, as aberturas são rápidas.

## "Fechou sozinho no começo (NVIDIA, versão regular)"

**Por quê:** uma configuração do driver pequena demais.
**O que fazer:** rode **uma vez**, em um PowerShell **como administrador**, dentro de `Larp\bin`:

```
.\larp.exe nv-profile --mb 2048
```

## "O jogo fecha depois de um tempo, com erro de 'device removed' (NVIDIA, Neo)"

**O que fazer:** abra um Prompt de Comando **como administrador** e rode `LarpNeo\bin\larp.exe nv-profile` (use o seu caminho completo). Se continuar, crie `LarpNeo\bin\neo-switches.txt` com a linha `LARP_D3D12_DRED=1` e envie o `play.log` em um pedido de ajuda.

## "Fechou depois de muito tempo, em uma cena de carregamento (placa de 6 a 8 GB)"

**Por quê:** a memória de vídeo acaba em sessões longas. O README do Neo cita esse caso.
**O que fazer:** feche outros programas que usam a placa (navegador com vídeo, overlays), use `graphics_mode = low` no `options.ini` e, se precisar, reduza o `stream_budget` (veja [04](04-configurar.md)).

## "O Windows ou o antivírus bloqueou o `larp.exe`"

**Por quê:** o programa **não é assinado**, e o Microsoft Defender às vezes o marca por engano com um nome terminando em `!ml`.
**O que fazer:**
- Confirme que você baixou das **páginas oficiais** de releases ([README](README.md)).
- O download traz um arquivo **opcional** `2b-Optional-Defender-Exclusion-RunAsAdmin.bat` que cria uma **exclusão** no Defender. **Leia o arquivo antes**, pois uma exclusão **diminui a proteção** do seu PC. Só use se você entender o que ele faz.

## "A memória de vídeo enche e as texturas piscam"

**O que fazer:** no `options.ini`, use `stream_budget = 2000` (ou um número menor que o padrão). Veja [04 - Receita 2](04-configurar.md).

## "A imagem está errada, preta ou estranha"

- Placas **sem ray tracing em hardware** (GTX 10 e 16, RX 5000 e mais antigas) **desenham a imagem errada**. Isso não tem solução com configuração.
- **Neo:** uma tela preta com faixas e perda de foco foi vista uma vez e não foi investigada. Relate com o `play.log`.
- **Sombras "fantasmas"**: ponha as sombras de ray tracing em **Baixo**.
- **Folhas piscando em árvores distantes**: é um defeito conhecido, talvez presente também fora do Neo.

## "Travou ao ligar a geração de quadros em 3x ou 4x (NVIDIA)"

**O que fazer:** use **2x**. Algumas pessoas tiveram travamentos do driver nos valores maiores.

## "O controle de PlayStation não vibra / aparecem teclas em vez de botões"

**Por quê (Neo):** os controles são lidos de outro jeito, e ainda **não há** vibração de gatilho, gatilhos adaptativos nem luz do DualSense. Sem controle conectado, os ícones mostram **teclas**.

## "Instalei a versão nova e 'perdi' as configurações"

**Calma:** a **pasta antiga continua intacta**, com seus saves. Veja [03 - Atualizar](03-atualizar.md) e use `update-from-old-folder.cmd` (regular) ou `copy-from-larp.cmd` (Neo).

## "O mouse não mexe a câmera como esperado (Neo)"

**Por quê:** a câmera pelo mouse **ainda não foi totalmente confirmada** no Neo. Algumas opções do `controls.ini` (como `keyboard_driving` e `ads_sensitivity`) são lidas mas **ainda não aplicadas**.

## "Quero voltar para a versão anterior"

- **Regular:** abra a pasta antiga (você a manteve). Se moveu o cache, ela o reconstrói uma vez.
- **Neo:** apague a pasta `LarpNeo`. Antes, copie `LarpNeo\data\7952987A\saves` se quiser guardar os saves.

---

> **Nenhuma destas soluções apaga seus saves.** Mas, **antes de qualquer teste novo**, faça uma **cópia da pasta `data`** em outro lugar. É um minuto de trabalho e protege o seu progresso.
