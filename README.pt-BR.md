<p align="center">
  <img src="media/icon.png" alt="" width="128">
</p>

<h1 align="center">Sonari</h1>

<p align="center">
  Um navegador para o Windows 11 com interface Liquid Glass, escrito em Rust.
</p>

<p align="center">
  <a href="https://github.com/trymakos/sonari/releases/latest"><img src="https://img.shields.io/github/v/release/trymakos/sonari?label=vers%C3%A3o&color=0a7aff" alt="Versão mais recente"></a>
  <img src="https://img.shields.io/badge/Windows%2011-64--bit-0a7aff" alt="Windows 11, 64 bits">
  <a href="LICENSE"><img src="https://img.shields.io/badge/licen%C3%A7a-GPL--3.0-0a7aff" alt="Licença: GPL-3.0"></a>
</p>

<p align="center">
  <a href="https://github.com/trymakos/sonari/releases/latest/download/Sonari-Setup.exe"><b>Baixar o Sonari</b></a>
  &nbsp;&nbsp;|&nbsp;&nbsp;
  <a href="README.md">Read in English</a>
</p>

<p align="center">
  <img src="media/hero.webp" alt="A Página Inicial do Sonari: widgets de vidro sobre a Nebulosa Carina" width="900">
</p>

O Sonari desenha a própria janela, as abas, os menus e as páginas dele. Os sites rodam no WebView2, o motor Chromium que
o Windows 11 já tem e mantém atualizado. Por isso o download tem só alguns megabytes.

Ele é da família do [Mako 27 Carina](https://github.com/trymakos/mako), que leva o nome da Nebulosa Carina, e funciona sozinho.

## O que ele faz

**Segurança desde a primeira página.** Anúncios e rastreadores são bloqueados sem instalar nada. O escudo ao lado do
endereço mostra quais rastreadores ficaram de fora, e o Relatório de Privacidade soma tudo. O relatório fica no seu
computador.

**Abas do seu jeito.** Separadas, compactas, na vertical, em gotas numa ilha de vidro, na barra lateral ou numa visão geral. Puxe uma
aba para dar a ela uma janela própria, ou solte em outra janela. A página continua, sem carregar de novo.
Pare o mouse em uma aba para ver quanta memória ela está usando.

<table>
  <tr>
    <td width="50%"><img src="media/shield.webp" alt="O painel do escudo, com os rastreadores que ficaram fora da página"></td>
    <td width="50%"><img src="media/drops.webp" alt="Abas em gotas numa ilha de vidro"></td>
  </tr>
  <tr>
    <td align="center">O escudo</td>
    <td align="center">Abas em gotas</td>
  </tr>
</table>

**Uma Página Inicial só sua.** São 24 widgets onde você quiser, sobre o seu papel de parede, uma foto do espaço do acervo
da NASA ou a imagem que preferir.

<table>
  <tr>
    <td width="50%"><img src="media/light.webp" alt="A Página Inicial no tema claro"></td>
    <td width="50%"><img src="media/dark.webp" alt="A Página Inicial no tema escuro"></td>
  </tr>
  <tr>
    <td align="center">Claro</td>
    <td align="center">Escuro</td>
  </tr>
</table>

**E também:**

- **Tradução no seu PC:** leia sites no seu idioma, de graça, com o tradutor do Firefox. Nada do que você lê é enviado a ninguém.
- **Downloads em partes:** arquivos de 10 MB ou mais chegam em até oito partes ao mesmo tempo, nos sites que permitem. É
  mais rápido onde o site limita cada conexão; nos outros, a velocidade é a de sempre. Dá para pausar, fechar o Sonari e
  retomar de onde parou.
- **Perfis** para o trabalho, a escola e a casa, cada um com seus próprios cookies, histórico, Favoritos e extensões.
- **Picture in Picture:** o botão direito num vídeo o deixa numa janelinha por cima de tudo e muda a velocidade e as legendas.
- **Extensões do Chrome,** instaladas pela Chrome Web Store, cada uma com o próprio botão na barra.
- **Sites como apps:** qualquer site pode ter janela e ícone próprios, com a mesma conta ou com outra.
- **Inspetor Web:** o do WebKit, com um modo que mostra a página no tamanho de um celular. Ligue em *Ajustes → Avançado*.
- **Arquivos do seu PC:** PDF, imagem, vídeo e texto também abrem aqui.
- **Favoritos com pastas:** na barra, na barra lateral, na Página Inicial e numa página só deles.
- **Leitor:** só o artigo, sem o que fica em volta.
- **Senhas** guardadas no seu PC, protegidas pela sua conta do Windows.
- **Importação** de abas abertas, favoritos, histórico e senhas do Chrome, Edge, Brave, Vivaldi, Opera e Firefox.
- **O que você fechou volta** com `Ctrl+Shift+T`, mesmo depois de desligar o PC. Ou deixe suas abas prontas sempre que o Sonari abrir.
- **Claro, escuro e um modo mais escuro, quase preto,** em português, inglês, espanhol, francês, alemão e italiano.

## Instalar

1. Baixe o [**Sonari-Setup.exe**](https://github.com/trymakos/sonari/releases/latest/download/Sonari-Setup.exe).
2. Abra. Ele instala o Sonari só para você, sem precisar de administrador.

É preciso ter o Windows 11 de 64 bits. No Windows 10 (versão 2004 ou mais nova) o Sonari é totalmente experimental: o vidro pode
faltar ou aparecer errado, e ele pode ficar lento ou fechar sozinho.

> [!NOTE]
> O Sonari ainda não tem certificado do Windows, então o SmartScreen pode avisar na primeira vez. Escolha
> *Mais informações* e depois *Executar assim mesmo*. Para ter certeza de que o arquivo é nosso, compare com o
> `SHA256SUMS.txt` da [versão](https://github.com/trymakos/sonari/releases/latest).

O `mako-sonari.exe` é o programa sozinho, sem instalador: coloque numa pasta que você vai manter e abra.

## Atualizações

Elas chegam sozinhas. O Sonari procura uma versão nova quando abre e uma vez por dia, perguntando ao GitHub qual é a mais
recente daqui. Ele baixa, confere se ela está assinada com a chave do próprio Sonari e espera você reiniciar: as suas
janelas e abas voltam. Em *Ajustes → Atualizações* dá para ver como está e desligar.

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
([MPL 2.0](https://www.mozilla.org/MPL/2.0/)). O Inspetor Web é o do [WebKit](https://webkit.org)
([avisos dele](shell/platform-windows/src/sonari/inspector/NOTICES.txt)). A letra é a Mako iPanema, feita a partir da
[Inter](https://github.com/rsms/inter) ([OFL 1.1](https://openfontlicense.org)), e os ícones são os
[Cupertino Icons](https://pub.dev/packages/cupertino_icons). As fotos que contam as novidades são do
[Unsplash](https://unsplash.com/license).

A foto atrás da Página Inicial lá em cima é [Penhascos Cósmicos, na Nebulosa Carina](https://webbtelescope.org/contents/media/images/2022/031/01G77PKB8NKR7S8Z6HBXMYATGJ). Imagem: NASA, ESA, CSA,
STScI. Os sites que aparecem nas fotos são inventados.

O Sonari é um projeto independente. Não é feito pela Apple, pelo Google, pela Microsoft nem pela NASA, e não tem ligação
com elas.
