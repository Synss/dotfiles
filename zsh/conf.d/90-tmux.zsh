command -v tmux >/dev/null || return 0

[ -z "$TMUX" ] && ! tmux has-session 2>/dev/null || return 0

# The server forks from this client and stays in its cgroup: a scope of its own keeps it alive if systemd-oomd
# kills the terminal.
if [ -S "${XDG_RUNTIME_DIR:-/nonexistent}/bus" ] && command -v systemd-run >/dev/null; then
	systemd-run --user --scope --quiet --collect -p OOMPolicy=continue --description="tmux server" \
		-- tmux new-session -A -s main
else
	tmux new-session -A -s main
fi
