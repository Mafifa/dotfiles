# Cosas por hacer y por agregar

Cuando se cree el auto run de configuracion de linux. Debemos de tomar en cuenta hacer esto:

## Wrapper shell para Yazi
 Toma en cuenta que esto debe de ir 
> ~/.bashrc


```bash
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}
```

Luego tendremos mas cosas por hacer 
