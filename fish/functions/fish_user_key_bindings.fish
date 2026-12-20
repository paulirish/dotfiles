
# I love the FZF keybindings, especially ctrl-t midway through typing  a command

# orig source is ~ https://github.com/junegunn/fzf/blob/master/shell/key-bindings.fish
set -l fzf_paths /usr/share/doc/fzf/examples/key-bindings.fish
if type -q brew
	set -p fzf_paths (brew --prefix)/opt/fzf/shell/key-bindings.fish
end
for fzfb_path in $fzf_paths
	if test -e "$fzfb_path"
		source $fzfb_path
		fzf_key_bindings
		break
	end
end
