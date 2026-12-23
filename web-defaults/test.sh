#!/bin/sh
# usage: test.sh <path to oculus-web-defaults>
set -u
bin=$1; t=$(mktemp -d); trap 'rm -rf "$t"' EXIT; fail=0
check() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; fail=1; fi; }
mkdir -p "$t/cfg" "$t/exports/applications"
printf '[Default Applications]\nx-scheme-handler/http=org.gnome.Epiphany.desktop\ntext/html=org.gnome.Epiphany.desktop;firefox.desktop\n[Added Associations]\nx-scheme-handler/https=org.gnome.Epiphany.desktop;\n' > "$t/cfg/mimeapps.list"
run() { XDG_CONFIG_HOME=$t/cfg XDG_DATA_HOME=$t/data OCULUS_FLATPAK_EXPORTS=$t/exports/share "$bin"; }

mkdir -p "$t/exports/share/applications"
run; check "nothing changes until Oculus Web is installed" "grep -q org.gnome.Epiphany.desktop $t/cfg/mimeapps.list"
touch "$t/exports/share/applications/com.oculusdesktop.web.desktop"
run; check "choices move to Oculus Web" "! grep -q org.gnome.Epiphany $t/cfg/mimeapps.list && grep -c com.oculusdesktop.web.desktop $t/cfg/mimeapps.list | grep -q 3"
check "other choices kept" "grep -q 'firefox.desktop' $t/cfg/mimeapps.list"
before=$(sha256sum "$t/cfg/mimeapps.list"); run; check "second run changes nothing" "[ \"\$(sha256sum $t/cfg/mimeapps.list)\" = \"$before\" ]"
rm "$t/cfg/mimeapps.list"; run; check "no file: no error, none made" "[ ! -e $t/cfg/mimeapps.list ]"
exit $fail
