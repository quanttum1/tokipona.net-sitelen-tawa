# Usage: bash encode.bash <file.mp4>

name="${1%.mp4}"

ffmpeg -i $name.mp4 \
  -vf "scale=-1:720,fps=30" \
  -c:v libx264 -preset slow -crf 23 \
  -maxrate 2M -bufsize 4M \
  -c:a aac -b:a 128k \
  -movflags +faststart \
  $name-720p.mp4
