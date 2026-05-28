#!/bin/bash
#
# Baixar MP3 via terminal usando yt-dlp
# Nova versão: Permite agora baixar playlist inteira e separar os mp3s contidos no mesmos
#              Permite agora baixar um vídeo com diversos capítulos e separa os mesmos em vários mp3s, no caso de um vídeo compilado com várias músicas.
#
# Relação de parâmetros:
#
# --write-thumbnail - baixa a capa da música
# --embed-thumbnail - incorpora a capa da música no MP3
# --convert-thumbnails jpg - converte a capa em .jpg e remove o webp
# --embed-metadata - incoropa metadados ID3 da música
# --parse-metadata  extrai nome do artista/banda e título do campo como fallback
# --write-subs - baixa a letra da música (só para arquivos de vídeo)
# --embed-subs - incorpora a letra no MP3 (só para arquivos de vídeo)
# --cookies-from-browser "executável_do_navegador" - define o navegador para usar os cookies, essencial para baixar como usuário do youtube premium
# --split-chapters - detecta se o vídeo tem vários capítulos e separa os mesmos em vários mp3s (para vídeos com compilado de músicas)
# -x - extrai o áudio do vídeo baixado
# --audio-format mp3 - define o formato de áudio como .mp3
# -o - saída para o diretório
# -o "chapter:$DESTINO/..." - Template específico quando o vídeo tem vários caṕítulos, determinando a estrutura dos nomes dos arquivos.
#

DESTINO="/pasta/download/musicas" # Edite o destino corretamente aqui

baixar() {
    local link="$1"
    yt-dlp \
        --write-thumbnail \
        --embed-thumbnail \
        --convert-thumbnails jpg \
        --embed-metadata \
        --parse-metadata "title:%(artist)s - %(title)s" \
        --cookies-from-browser "firefox" \
        --split-chapters \
        -x \
        --audio-format mp3 \
        -o "$DESTINO/%(artist)s - %(title)s.%(ext)s" \
        -o "chapter:$DESTINO/%(artist)s - %(title)s - %(section_title)s.%(ext)s" \
        "$link"

    rm -f "$DESTINO"/*.jpg # Remove o jpg gerado para obtenção do thumbnail
    echo "✔ Download concluído!"
}

echo ""
echo "             .==============.                 󰸪=Baixar músicas via yt-dlp=󰽰 󰋋"
echo "  __________||_/########\_||__________"
echo "  |(O)____ : [yt-dlp ] ooooo : ____(O)|"
echo "  |  /::::\:  _________  +|+  :/::::\  |     Baixa uma música única de um vídeo, "
echo "  |  \;;;;/: |    |    | |+|  :\;;;;/  |     de uma playlist, "
echo "  |________:_ooooo+==ooo______:________|     e até separa os capítulos de um vídeo inteiro em vários MP3s"
echo ""

while true; do
    echo -n "Link para download (para sair, pressione CTRL+C) : "
    read link
    [[ -z "$link" ]] && continue
    baixar "$link"
    echo ""
done
