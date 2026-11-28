# Your zID
_SSHFS_ZID=$ZID
# Your desired mountpoint for your CSE home directory
_SSHFS_CSE_MOUNT="$HOME/cse"

# Vanilla, un-optimized mount command (no aggressive caching or altered ciphers)
alias csemount="sshfs -o idmap=user,follow_symlinks -C ${_SSHFS_ZID}@login${_SSHFS_ZID: -1}.cse.unsw.edu.au: ${_SSHFS_CSE_MOUNT}"
# OS-Agnostic Unmount using uname
case $OSTYPE in
    darwin*)
        alias cseunmount="umount -f ${_SSHFS_CSE_MOUNT}"
        # Call 'cseforce' when your Wi-Fi drops or freezes
        function cseforce() {
            diskutil unmount force "${_SSHFS_CSE_MOUNT}" 2>/dev/null || umount -f "${_SSHFS_CSE_MOUNT}" 2>/dev/null
            pkill -9 -f sshfs
            pkill -9 -f "login.*.cse.unsw.edu.au"
            echo "⚡ Mount cleared and SSH processes purged."
        }
        alias ls=ls -G
        alias builtins=man zshbuiltins
        ;;
    linux*)
        alias cseunmount="fusermount -u ${_SSHFS_CSE_MOUNT}"

        function cseforce() {
            fusermount -uz "${_SSHFS_CSE_MOUNT}" 2>/dev/null || umount -l "${_SSHFS_CSE_MOUNT}" 2>/dev/null
            pkill -9 -f sshfs
            pkill -9 -f "login.*.cse.unsw.edu.au"
            echo "⚡ Mount cleared and SSH processes purged."
        }
        ;;
    *)
        echo "Undetedected OS."
        ;;
esac



function cse() {
    # determine where we are relative to the mountpoint
    local rel=${PWD##${_SSHFS_CSE_MOUNT}}

    if [ -z "$1" ]; then
        # if we don't have arguments, we give the user a shell on the remote cse machine.
        if [ "$PWD" = "$rel" ]; then
            # in the case that we're not in our mountpoint, provide a shell in their home directory.
            ssh "${_SSHFS_ZID}@login${_SSHFS_ZID: -1}.cse.unsw.edu.au"
        else
            # if within the mountpoint, cd to the equivalent dir on the remote before providing a shell
            ssh "${_SSHFS_ZID}@login${_SSHFS_ZID: -1}.cse.unsw.edu.au" -t "cd $(printf "%q" "./$rel"); exec \$SHELL -l"
        fi
    else
        # if we have arguments, we have a command to execute.
        if [ "$PWD" = "$rel" ]; then
            # in the case that we're not in our mountpoint, we'll execute in the home directory.
            ssh -qt "${_SSHFS_ZID}@login${_SSHFS_ZID: -1}.cse.unsw.edu.au" "$@"
        else
            # if within the mountpoint, cd to the equivalent dir on the remote before executing
            ssh "${_SSHFS_ZID}@login${_SSHFS_ZID: -1}.cse.unsw.edu.au" -qt "cd $(printf "%q" "./$rel") && $(printf "%q " "$@")"
        fi
    fi
}


alias dcc="cse dcc"
alias give="cse give"
alias 1511="cse 1511"
alias 1521="cse 1521"
alias 2521="cse 2521"
alias 2041="cse 2041"
alias 3331="cse 3331"

alias weather="curl wttr.in"

command -v eza > /dev/null 2>&1 && alias ls=eza
command -v bat > /dev/null 2>&1 && alias cat=bat
# zoxide init --cmd cd
command -v rg > /dev/null 2>&1 && alias grep=rg
command -v fd > /dev/null 2>&1 && alias find=fd
# fzf
command -v btop > /dev/null 2>&1 && alias top=btop
command -v duf > /dev/null 2>&1 && alias df=duf
command -v dust > /dev/null 2>&1 && alias du=dust









