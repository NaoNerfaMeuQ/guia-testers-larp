# Como ajudar

Obrigado por querer melhorar o guia! Ele é feito para **iniciantes**, então toda dúvida sua é valiosa.

## Antes de tudo

- Este guia é **não oficial**. Problemas **do programa** (crashes, FPS, imagem) **não** são reportados aqui: vão para os repositórios oficiais, e o [guia 05](guia/05-pedir-ajuda.md) explica como.
  - LarpCity regular: <https://github.com/larpcity/larp/issues>
  - LarpCity Neo: <https://github.com/larpcity/larpcity-neo/issues>
- Aqui entram: **erros no guia**, informação **desatualizada**, passos **confusos**, **traduções** e **sugestões**.

## Como reportar um erro no guia

Abra um *issue* com o modelo **"Erro ou informação desatualizada"** e informe:
1. o arquivo e o trecho;
2. o que está errado ou confuso;
3. a **fonte** (link para o README, a release ou o texto oficial) que mostra o correto.

## Como propor uma mudança

1. Faça um *fork* e crie uma ramificação (`git checkout -b melhora-guia-02`).
2. Edite os arquivos em `guia/`.
3. Abra um *pull request* com o modelo do repositório.

### Regras do texto

- **Só fatos com fonte** (README, notas de release, documentação oficial). Se algo não foi confirmado, escreva isso no texto.
- **Linguagem simples**: frases curtas, passos numerados, termos técnicos explicados ou ligados ao [dicionário](guia/07-dicionario.md).
- **Português do Brasil.**
- **Comandos** em blocos de código, prontos para copiar. Troque caminhos pessoais por exemplos (`C:\Jogos\Larp`).
- **Nada de dados pessoais**: nomes, e-mails, caminhos de usuário, modelos específicos de notebook.
- Ao mudar nomes de arquivo ou versões, atualize também o bloco `const V` do `assistente.html` e o `CHANGELOG.md`.

### O que **nunca** entra neste repositório

- Programas, DLLs, `.exe`, `.zip` do projeto, mods, **arquivos do jogo**, saves, chaves ou *dumps*.
- Links para **pirataria** ou *repacks*.
- Instruções para **desativar proteções** do sistema além do que os pacotes oficiais já documentam (e, mesmo assim, com aviso).

Veja também [SECURITY.md](SECURITY.md).

## Mudanças nos scripts (`guia/ferramentas/`)

- Devem ser **curtos e legíveis**. Quem usa o guia precisa conseguir ler antes de rodar.
- **Sem rede.** Nada de baixar nem enviar arquivos.
- Teste em uma pasta de teste e descreva o teste no *pull request*.
- Nunca alterar nem apagar arquivos do usuário: só **ler** e **criar** o ZIP.

## Conduta

Seja gentil. Veja o [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
