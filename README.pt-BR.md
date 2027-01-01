<p align="center">
  <img src="media/icon.png" alt="" width="112">
</p>

<h1 align="center">Sonari</h1>

<p align="center">
  Um navegador para o Windows 11, feito de Liquid Glass e escrito em Rust.
</p>

<p align="center">
  <a href="https://github.com/trymakos/sonari/releases/latest/download/Sonari-Setup.exe"><img src="media/download.pt-BR.png" alt="Baixar o Sonari para Windows" height="48"></a>
</p>

<p align="center">
  <a href="https://github.com/trymakos/sonari/releases/latest"><img src="https://img.shields.io/github/v/release/trymakos/sonari?label=vers%C3%A3o&color=0a7aff" alt="Versão mais recente"></a>
  <img src="https://img.shields.io/badge/Windows%2011-64--bit-0a7aff" alt="Windows 11, 64 bits">
  <a href="LICENSE"><img src="https://img.shields.io/badge/licen%C3%A7a-GPL--3.0-0a7aff" alt="Licença: GPL-3.0"></a>
</p>

<p align="center">
  <a href="README.md">Read in English</a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="media/start-dark.webp">
    <img src="media/start-light.webp" alt="A Página Inicial do Sonari: relógio, data, Favoritos e tarefas, tudo de vidro, sobre uma fotografia" width="100%">
  </picture>
</p>

O Sonari desenha a própria janela, as abas, os menus e as páginas dele. Os sites rodam no WebView2, o motor Chromium que o
Windows 11 já tem e mantém atualizado. Por isso o download tem só alguns megabytes.

## O que ele faz

<table>
  <tr>
    <td width="50%" valign="top">
      <img src="media/shield.webp" alt="O painel do escudo sobre uma página, com os rastreadores que ficaram de fora" width="100%">
      <p><b>Sem anúncios, sem rastreadores</b><br>Bloqueados desde a primeira página, sem instalar nada. O escudo mostra quem ficou de fora, e o relatório fica no seu PC.</p>
    </td>
    <td width="50%" valign="top">
      <img src="media/tabs.webp" alt="O cartão de uma aba, com a imagem da página e a memória que ela usa" width="100%">
      <p><b>Abas do seu jeito</b><br>Em linha, compactas, em gotas ou na barra lateral. Pare o mouse numa delas para ver a página e quanta memória ela usa.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="media/translate.webp" alt="Uma página em inglês, agora em português, com o cartão da tradução aberto" width="100%">
      <p><b>Tradução no seu PC</b><br>Leia sites no seu idioma com o tradutor do Firefox. Nada do que você lê é enviado a ninguém.</p>
    </td>
    <td width="50%" valign="top">
      <img src="media/extensions.webp" alt="A janelinha de uma extensão, aberta embaixo do botão dela na barra" width="100%">
      <p><b>Extensões do Chrome</b><br>Instaladas pela Chrome Web Store, cada uma com o próprio botão na barra.</p>
    </td>
  </tr>
</table>

### Tudo na barra lateral

As abas uma embaixo da outra, Grupos de Abas, Favoritos, Lista de Leitura e Histórico. No claro, no escuro ou num modo mais escuro, quase preto.

<img src="media/sidebar.webp" alt="O Sonari no tema escuro, com as abas, os Grupos de Abas e o que foi salvo na barra lateral" width="100%">

### E também

- **Uma Página Inicial só sua:** 40 widgets onde você quiser, sobre o seu papel de parede ou a imagem que preferir.
  Favoritos, tarefas e o resto ficam na sua ordem: é só arrastar.
- **Perfis** para o trabalho, a escola e a casa, cada um com seus próprios cookies, histórico, Favoritos e extensões.
- **Sites como apps:** qualquer site pode ter janela e ícone próprios, com a mesma conta ou com outra.
- **Downloads em partes:** arquivos de 10 MB ou mais chegam em até oito partes ao mesmo tempo, nos sites que permitem. Dá
  para pausar, fechar o Sonari e retomar de onde parou.
- **Torrents:** links magnet e arquivos `.torrent`, sem outro programa. Você vê o que tem dentro e diz sim antes de qualquer coisa começar.
- **Uma barra do seu jeito:** arraste para ela o que você usa, até cada extensão, e deixe o resto de fora.
- **Correção e tradução no botão direito:** corrija uma palavra, ou traduza só as que escolher.
- **Impressão** com as páginas à vista, e salvar em PDF.
- **Picture in Picture:** o botão direito num vídeo o deixa numa janelinha por cima de tudo.
- **Inspetor Web:** o do WebKit, com um modo que mostra a página no tamanho de um celular. Ligue em *Ajustes → Avançado*.
- **Leitor:** só o artigo, sem o que fica em volta.
- **Arquivos do seu PC:** PDF, imagem, vídeo e texto também abrem aqui.
- **Senhas** guardadas no seu PC, protegidas pela sua conta do Windows.
- **Importação** de abas abertas, favoritos, histórico e senhas do Chrome, Edge, Brave, Vivaldi, Opera e Firefox.
- **O que você fechou volta** com `Ctrl+Shift+T`, mesmo depois de desligar o PC.
- **Seis idiomas:** português, inglês, espanhol, francês, alemão e italiano.

## Instalar

1. Baixe o [**Sonari-Setup.exe**](https://github.com/trymakos/sonari/releases/latest/download/Sonari-Setup.exe).
2. Abra. Ele instala o Sonari só para você, sem precisar de administrador.

É preciso ter o Windows 11 de 64 bits. No Windows 10 (versão 2004 ou mais nova) o Sonari é totalmente experimental: o vidro pode
faltar ou aparecer errado, e ele pode ficar lento ou fechar sozinho.

> [!NOTE]
> O Sonari ainda não tem certificado do Windows, então o SmartScreen pode avisar na primeira vez. Escolha
> *Mais informações* e depois *Executar assim mesmo*. Para ter certeza de que o arquivo é nosso, compare com o
> `SHA256SUMS.txt` da [versão](https://github.com/trymakos/sonari/releases/latest).

Abrir o `mako-sonari.exe` direto oferece instalar o Sonari uma vez (atalho no menu Iniciar e entrada na lista de apps do Windows, sem baixar mais nada e sem administrador), ou você pode continuar usando de onde está.

## Atualizações

Elas chegam sozinhas. O Sonari procura uma versão nova quando abre e uma vez por dia, perguntando ao GitHub qual é a mais
recente daqui. Ele baixa, confere se ela está assinada com a chave do próprio Sonari e espera você reiniciar: as suas
janelas e abas voltam. Em *Ajustes → Sobre* dá para ver como está e desligar.

## Seus dados

Ficam no seu PC, em `%APPDATA%\MakoShell` e `%LOCALAPPDATA%\MakoShell`. Ao desinstalar, ele pergunta se é para apagar.

## Problemas e ideias

[Abra uma issue](https://github.com/trymakos/sonari/issues/new/choose). Todo mundo pode ler, então deixe de fora senhas e endereços que você não
mostraria.

## Código-fonte

Está todo aqui, em Rust:

| Pasta | O que tem |
| --- | --- |
| [`shell/platform-windows/src/sonari`](shell/platform-windows/src/sonari) | O navegador: janela, abas, páginas, menus, ajustes, downloads e bloqueador de anúncios |
| [`shell/shell-core/src/sonari`](shell/shell-core/src/sonari) | O que não depende do Windows: histórico, favoritos, senhas, Grupos de Abas, Leitor |
| [`shell/sonari-torrents`](shell/sonari-torrents) | Os torrents, em um processo só deles |
| [`shell/sonari-bin`](shell/sonari-bin) | O programa |
| [`installer`](installer), [`scripts`](scripts) | O instalador, e como uma versão é montada e assinada |

O vidro, os menus, os textos em cada língua e o desenho são os mesmos do
[Mako](https://github.com/trymakos/mako), um shell para o Windows 11, e ficam lá. Para compilar o Sonari, com Git, Rust e as ferramentas de C++
do Visual Studio:

```powershell
git clone https://github.com/trymakos/sonari
cd sonari
.\build.ps1 -Release
```

Ele busca o commit do Mako que combina com este código. Para usar o Sonari, você não precisa do Mako.

## Licença

[GPL-3.0-only](LICENSE), a mesma do Mako.

Anúncios e rastreadores são reconhecidos com a [EasyList e a EasyPrivacy](https://easylist.to), os
[filtros do uBlock](https://github.com/uBlockOrigin/uAssets) e o
[filtro espanhol/português do AdGuard](https://github.com/AdguardTeam/AdguardFilters). Os downloads em partes seguem o
motor do [AB Download Manager](https://github.com/amir1376/ab-download-manager), reescrito em Rust. As páginas são traduzidas com
[o tradutor do Firefox](https://github.com/mozilla/translations), da Mozilla e do Projeto Bergamot
([MPL 2.0](https://www.mozilla.org/MPL/2.0/)). Os torrents vêm com o [librqbit](https://github.com/ikatson/rqbit), de Igor Katson e
colaboradores ([Apache 2.0](https://github.com/ikatson/rqbit/blob/main/LICENSE)). O Inspetor Web é o do [WebKit](https://webkit.org)
([avisos dele](shell/platform-windows/src/sonari/inspector/NOTICES.txt)). A letra é a Mako iPanema, feita a partir da
[Inter](https://github.com/rsms/inter) ([OFL 1.1](https://openfontlicense.org)), e os ícones são os
[Cupertino Icons](https://pub.dev/packages/cupertino_icons). As fotografias daqui
e da página de novidades são do [Unsplash](https://unsplash.com/license).

Os sites e as extensões que aparecem nas fotos são inventados.

O Sonari é um projeto independente. Não é feito pela Apple, pelo Google, pela Microsoft nem pela NASA, e não tem ligação
com elas.
