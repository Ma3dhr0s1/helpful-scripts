# --- UNSW CSE CONFIGURATION ---
export _SSHFS_CSE_MOUNT="$HOME/cse-local"  # YOUR LOCAL SYNC FOLDER
export _CSE_HOST="${ZID}@login${ZID: -1}.cse.unsw.edu.au"

# 1. Mutagen Controls
alias csemnt="mutagen sync create --name=unsw-cse \
    --ignore '/.git' --ignore '/node_modules' --ignore '/.DS_Store' \
    --scan-mode-alpha=accelerated \
    ${_SSHFS_CSE_MOUNT} ${_CSE_HOST}:~/"

alias csestatus="mutagen sync monitor unsw-cse"
alias cseumount="mutagen sync terminate unsw-cse"
# Add 'rm -rf ~/.ssh/sockets/*' to your reset logic
alias csereset="mutagen sync terminate unsw-cse; killall -9 sshfs; diskutil unmount force ~/cse; rm -rf ~/.ssh/sockets/*; csemnt"
# 2. Remote Execution Function (Path-Aware)
function cse() {
    # Determine the relative path from your local sync folder
    local rel=${PWD#${_SSHFS_CSE_MOUNT}}

    if [ -z "$1" ]; then
        # CASE: No arguments - Start interactive shell on CSE
        if [ "$PWD" = "$rel" ]; then
            ssh -t "$_CSE_HOST"
        else
            ssh -t "$_CSE_HOST" "cd $(printf "%q" "./$rel"); exec \$SHELL -l"
        fi
    else
        # CASE: Arguments - Execute command remotely
        if [ "$PWD" = "$rel" ]; then
            ssh -qt "$_CSE_HOST" $@
        else
            # Flush mutagen before running code to ensure latest changes are there
            # mutagen sync flush unsw-cse 2>/dev/null
            ssh -qt "$_CSE_HOST" "cd $(printf "%q" "./$rel") && $(printf "%q " $@)"
        fi
    fi
}
# Quietly nudge Mutagen to connect whenever a new terminal tab opens
(mutagen sync resume unsw-cse >/dev/null 2>&1 &)
alias dcc="cse dcc"
alias give="cse give"
alias 1511="cse 1511"
alias 1521="cse 1521"
alias 2521="cse 2521"
alias 2041="cse 2041"
alias 3331="cse 3331"

