#
# /etc/bash.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Prevent doublesourcing
if [[ -z "${BASHRCSOURCED}" ]] ; then
  BASHRCSOURCED="Y"
  # the check is bash's default value
  #[[ "$PS1" = '\s-\v\$ ' ]] && PS1='[\u@\h \W]\$ '
  case ${TERM} in
    Eterm*|alacritty*|aterm*|foot*|gnome*|konsole*|kterm*|putty*|rxvt*|tmux*|xterm*)
      PROMPT_COMMAND+=('printf "\033]0;%s@%s:%s\007" "${USER}" "${HOSTNAME%%.*}" "${PWD/#$HOME/\~}"')
      ;;
    screen*)
      PROMPT_COMMAND+=('printf "\033_%s@%s:%s\033\\" "${USER}" "${HOSTNAME%%.*}" "${PWD/#$HOME/\~}"')
      ;;
  esac
if (($EUID != 0)); then
	echo 'Good Morning Class! (Type "rules" to list all the changes/aliases added in kindergarten bash)'
	PS1='\[\e[1;33m\]🍎 \[\e[1;36m\][\u@classroom \[\e[1;32m\]\W\[\e[1;36m\]]\[\e[1;35m\] ✏️ \$ \[\e[0m\]'
	fastfetch
	alias help="echo 'You should try to do it yourself!'"
	alias sudo="echo 'Say the magic word!'"
	alias please='\sudo '
	alias update="pacman -Syu"
	sorry() {
		local last_cmd
		last_cmd=$(fc -ln -1 | sed -e 's/^[[:space:]]*//' -e 's/^sudo[[:space:]]*//')
		\sudo bash -c "$last_cmd"
	}
	alias goodbye="echo 'Have a great day, sweetie!'; sleep 1; \exit"
	alias reboot="echo 'Nap Time! Everyone heads down on the desk!'; sleep 1; \reboot"
	alias shutdown="echo 'Schools out! Everybody go home!'; sleep 1; \shutdown"
	kill() {
   		local target="${!#}"
		local pid="${target#%}"
		local pname

		if [[ "$pid" =~ ^[0-9]+$ ]]; then
			pname=$(ps -p "$pid" -o comm= 2>/dev/null)
		fi

		echo "Go sit in the timeout corner ${pname:-$target}!"
		command kill "$@"
	}
	command_not_found_handle() {
		echo "Use your inner voice and find the correct spelling!"
		echo "bash: $1: command not found" >&2
		return 127
	}
	check_exit_code() {
		if [[ $? -eq 126 ]]; then
			echo "You forgot to say please."
		fi
	}
	PROMPT_COMMAND=('check_exit_code' "${PROMPT_COMMAND[@]}")
	rules() {
		cat <<- 'EOF'
	Classroom Rules:
	please <cmd>  - Use the magic word (replaces sudo)
	sorry         - Re-run your last command with please
	update        - Update the system (pacman -Syu)
	help          - Encourages independent problem-solving
	kill <pid>    - Sends a process to the timeout corner
	goodbye       - Exits the terminal
	reboot        - Nap time (reboots the machine)
	shutdown      - School's out (powers off the machine)
	EOF
	}
else
	echo 'Good Morning Principal. The halls are quiet today.'
	PS1='\[\e[1;31m\]🏫 [Principal@office \[\e[1;37m\]\W\[\e[1;31m\]] # \[\e[0m\]'
fi
fi

if [[ -r /usr/share/bash-completion/bash_completion ]]; then
  . /usr/share/bash-completion/bash_completion
fi
