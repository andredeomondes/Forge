#!/usr/bin/env bash
# Compila o ForgeOS e instala para o usuário atual em ~/.local (sem sudo).
#   ./scripts/install-linux.sh              compila e instala
#   ./scripts/install-linux.sh --skip-build instala o que já foi compilado
#   ./scripts/install-linux.sh --uninstall  remove a instalação
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
prefix="${XDG_DATA_HOME:-$HOME/.local/share}"
app_dir="$prefix/forgeos"
bin_dir="$HOME/.local/bin"
desktop_file="$prefix/applications/forgeos.desktop"
icon_file="$prefix/icons/hicolor/512x512/apps/forgeos.png"
release="$root/src-tauri/target/release"

uninstall() {
  rm -f "$bin_dir/forgeos" "$desktop_file" "$icon_file"
  rm -rf "$app_dir"
  command -v update-desktop-database >/dev/null && update-desktop-database "$prefix/applications" || true
  echo "ForgeOS removido."
}

case "${1:-}" in
  --uninstall) uninstall; exit 0 ;;
  --skip-build) build=0 ;;
  "") build=1 ;;
  *) echo "Opção desconhecida: $1" >&2; exit 2 ;;
esac

if [[ "$(uname -s)" != "Linux" ]]; then
  echo "Este instalador é só para Linux." >&2
  exit 1
fi

if (( build )); then
  for tool in node npm cargo pkg-config; do
    command -v "$tool" >/dev/null || { echo "Falta '$tool' no PATH. Veja a seção Instalação do README." >&2; exit 1; }
  done
  node -e 'process.exit(Number(process.versions.node.split(".")[0]) >= 24 ? 0 : 1)' \
    || { echo "O ForgeOS precisa do Node.js 24 ou superior." >&2; exit 1; }
  pkg-config --exists webkit2gtk-4.1 \
    || { echo "Falta a biblioteca webkit2gtk-4.1. Veja a seção Instalação do README." >&2; exit 1; }
  [[ -d "$root/node_modules" ]] || (cd "$root" && npm ci)
  (cd "$root" && npx tauri build --no-bundle)
fi

for file in forgeos forge-node; do
  [[ -x "$release/$file" ]] || { echo "Não encontrei $release/$file. Rode sem --skip-build." >&2; exit 1; }
done

mkdir -p "$app_dir" "$bin_dir" "$(dirname "$desktop_file")" "$(dirname "$icon_file")"
# O Tauri procura o sidecar forge-node na mesma pasta do executável.
install -m 755 "$release/forgeos" "$release/forge-node" "$app_dir/"
[[ -d "$release/licenses" ]] && cp -r "$release/licenses" "$app_dir/"
ln -sf "$app_dir/forgeos" "$bin_dir/forgeos"
install -m 644 "$root/src-tauri/icons/icon.png" "$icon_file"

cat > "$desktop_file" <<EOF
[Desktop Entry]
Type=Application
Name=ForgeOS
Comment=Trilha de estudos do Forge: missões, testes e progresso
Exec=$app_dir/forgeos
Icon=forgeos
Terminal=false
Categories=Development;Education;
StartupWMClass=forgeos
EOF

command -v update-desktop-database >/dev/null && update-desktop-database "$prefix/applications" || true

echo "ForgeOS instalado em $app_dir"
echo "Abra pelo menu de aplicativos ou rode: forgeos"
case ":$PATH:" in *":$bin_dir:"*) ;; *) echo "Aviso: $bin_dir não está no PATH." ;; esac
