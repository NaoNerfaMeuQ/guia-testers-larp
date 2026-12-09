# Revisão antes de abrir o repositório

Este repositório começa **privado**. Marque cada item antes de torná-lo público.

## 1. Conteúdo

- [ ] Reler os 9 manuais em `guia/` como se fosse um iniciante. Algum passo pressupõe conhecimento que o texto não explica?
- [ ] Testar o passo a passo do `guia/01` e do `guia/02` **em uma máquina ou pasta limpa**, ou pedir a alguém de fora que siga e diga onde travou.
- [ ] Conferir cada nome de arquivo e link contra a **página de releases atual** (os nomes mudam a cada versão).
- [ ] Atualizar o bloco `const V = {...}` do `guia/assistente.html` se houver versão nova.

## 2. Pontos que o autor do guia não conseguiu confirmar

| Ponto | Onde está | O que fazer |
|---|---|---|
| O `series-s.cmd` é indicado para **8 a 12 GB** (README da v1.3.0) e para **6 a 12 GB** (READMEs antigos). Para **6 GB** o guia mantém `series-s`. | `guia/01`, `guia/assistente.html` | Conferir com o README da versão atual |
| Tempo do primeiro carregamento: **10 a 30 min** (v1.3.0) contra **30 a 60 min** (READMEs antigos e Neo) | `guia/01`, `guia/03` | Manter o intervalo "10 a 60 minutos" ou medir |
| Na release **neo-t5**, a página se contradiz sobre reaproveitar o cache da t4 | `guia/03`, `guia/02` | Tratado como "reconstrói" |
| O comando `nv-profile` **no Neo**: o README da t3 diz que não existe e a página da t5 manda usar | `guia/02`, `guia/06` | Conferir no `README-NEO.txt` da versão baixada |
| Atualizar o Neo com `copy-from-larp.cmd` apontando para uma `LarpNeo` **antiga** | `guia/03` | Testar ou remover a frase |
| `nv-profile --mb 1024` para 8 a 10 GB e `2048` nos demais | `guia/01`, `guia/assistente.html` | Vem do README da v1.3.0; conferir se mudou |

## 3. Segurança e privacidade

- [ ] Ler `guia/ferramentas/enviar-logs.ps1` por inteiro (é pequeno) e confirmar que só faz o que o texto diz.
- [ ] Rodar `enviar-logs.cmd` e abrir o ZIP gerado: procurar nome de usuário, e-mail e nome do PC.
- [ ] Buscar no repositório por nome, e-mail, caminhos pessoais e nomes de pasta: `git grep -in "C:\\\\Users"`.
- [ ] Confirmar que **não há** `.exe`, `.dll`, `.zip` nem arquivos do jogo (`git ls-files`).
- [ ] Verificar os **commits**: o e-mail deve ser o `noreply` do GitHub (`git log --format='%an <%ae>'`).

## 4. Aspectos legais e de relacionamento com o projeto

- [ ] **Escolher a licença do texto** (por exemplo CC BY 4.0) e adicionar o arquivo `LICENSE`. Os scripts podem ter outra licença, se preferir.
- [ ] Decidir o **nome público** do repositório. Evite usar `larpcity` de modo que pareça oficial.
- [ ] Avisar os mantenedores do projeto (opcional, mas educado) de que existe um guia da comunidade.
- [ ] Manter o aviso "não oficial" no topo do `README.md` e de `guia/README.md`.

## 5. Publicação

- [ ] Habilitar **Issues** e os modelos em `.github/`.
- [ ] (Opcional) Ativar o **GitHub Pages** para o `assistente.html` abrir direto pela web.
- [ ] Mudar a visibilidade para **público** apenas depois de marcar tudo acima.
