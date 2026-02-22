# Eso solo debe de usar para GNOME en debian LINUX


# 1. Identificar el perfil activo
DEFAULT_ID=$(gsettings get org.gnome.Terminal.ProfilesList default | tr -d "'")
BASE_PATH="/org/gnome/terminal/legacy/profiles:/:$DEFAULT_ID"

# 2. Aplicar Colores Principales de Dracula+
dconf write "$BASE_PATH/visible-name" "'MafifaTheme'"
dconf write "$BASE_PATH/use-theme-colors" "false"
dconf write "$BASE_PATH/background-color" "'#1a1a1e'"
dconf write "$BASE_PATH/foreground-color" "'#f8f8f2'"
dconf write "$BASE_PATH/cursor-colors-set" "true"
dconf write "$BASE_PATH/cursor-background-color" "'#eceff4'"
dconf write "$BASE_PATH/highlight-colors-set" "true"
dconf write "$BASE_PATH/highlight-background-color" "'#f8f8f2'"
dconf write "$BASE_PATH/highlight-foreground-color" "'#212121'"

# 3. Aplicar Paleta ANSI (Los 16 colores exactos del JSON)
# Nota: Se ordenan [Negro, Rojo, Verde, Amarillo, Azul, Magenta, Cian, Blanco, Brighter...]
dconf write "$BASE_PATH/palette" "['#21222c', '#ff5555', '#50fa7b', '#ffcb6b', '#82aaff', '#c792ea', '#8be9fd', '#f8f8f2', '#545454', '#ff6e6e', '#69ff94', '#ffcb6b', '#d6acff', '#ff92df', '#a4ffff', '#f8f8f2']"

# 4. Reiniciar para aplicar cambios
killall gnome-terminal-server
