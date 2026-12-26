#prompt string
#GREEN="\e[32m\033[1m" # bold green
#YELLOW="\e[093m"
#RESET="\e[0m"
#PS1="${GREEN}\u@\h${RESET}: ${YELLOW}\w${RESET}\n$ "

# enable "True Color"
export TERM="xterm-256color"

#aliases
alias e='~/nvim-linux-x86_64.appimage'
alias drawio='~/drawio-x86_64-32.6.10.appimage'

#
export FCEDIT=e
. "$HOME/.cargo/env"


# Added by Antigravity CLI installer
export PATH="/home/cookies/.local/bin:$PATH"
export JAVA_HOME=/home/cookies/jdk-25
export PATH=/bin:/home/cookies/.gemini/antigravity-cli/bin:/home/cookies/.local/bin:/home/cookies/.local/bin:/home/cookies/.local/bin:/home/cookies/.local/bin:/home/cookies/.local/bin:/home/cookies/.cargo/bin:/home/cookies/.local/bin:/usr/local/bin:/usr/bin:/bin:/home/cookies/.dotnet/tools
