Script para baixar música MP3 do Youtube.

Simples, prático e rápido.
    -Baixa MP3 de vídeo.
    -Compatível com Youtube Music.
    -Baixa playlists inteiras.
    -Baixa um vídeo separado em capítulos, gerando vários mp3s separados (ideal para playlist em um único vídeo)

instrução:

EDITE o arquivo baixar_mp3.sh, e informe a pasta de download na linha 24:

```zsh
DESTINO="pasta/download/musicas" # Edite o destino corretamente aqui
```

Informe também o navegador no qual será utilizado os cookies na linha 34, por padrão o script utiliza Firefox.
```zsh
--cookies-from-browser "firefox" \ # Informe o navegador a ser usado os cookies
```

Copie o link do vídeo, ou, no youtube músic, clique nos ... -> compartilhar e copie o link.
Rode o arquivo baixar_mp3.sh em qualquer terminal.
Ao aparecer o prompt: "Link para Download...", cole o link no terminal e aperte enter.

Ao encerrar, ele irá gerar um .mp3, com thumbnail, metadados ID3, sendo o nome do arquivo **(artista) - (música).mp3**

Dependências necessárias:
    - Bash shell (Linux )
- yt-dlp (programa necessário para baixar mp3s na plataforma do Youtube)
- ffmpeg (conversão de áudio)
- AtomicParsley ou eyeD3 (para incorporação de thumbnail nos arquivos .mp3)
- Navegador de internet logado no Youtube (Essencial para baixar músicas disponíveis apenas para usuários PREMIUM do Youtube).

Recomendado, mas não necessário:
- Nerd font no terminal, para exibição de alguns ícones.

♪(๑ᴖ◡ᴖ๑)♪♫⋆｡♪ ₊˚♬ ﾟ.♪┏(・o･)┛♪

