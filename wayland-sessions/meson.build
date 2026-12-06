i18n.merge_file(
    input: 'pantheon-wayland.desktop.in',
    output: 'pantheon-wayland.desktop',
    po_dir: meson.project_source_root() / 'po',
    type: 'desktop',
    install: true,
    install_dir: datadir / 'wayland-sessions'
)

install_data(
    'pantheon-wayland-session',
    install_dir: get_option('prefix') / get_option('bindir'),
    install_mode: 'rwxr-xr-x'
)
