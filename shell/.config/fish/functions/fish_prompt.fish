# Default fish_prompt
function fish_prompt
	set_color normal
	echo -n "["(date "+%H:%M")"] "
	set_color normal
    set_color normal
    echo -n ':'
    set_color normal
    echo -n $PWD
	set_color normal
	printf '%s ' (__fish_git_prompt)
	set_color normal
	printf '\n$ '
	set_color normal
end
