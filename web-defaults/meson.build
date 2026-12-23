# Keeps a choice of GNOME Web (default browser, web links, HTML) when Oculus Web replaces it
libexecdir = join_paths(prefix, get_option('libexecdir'))

install_data('oculus-web-defaults', install_dir: libexecdir, install_mode: 'rwxr-xr-x')

autostart = configure_file(
    input: 'oculus-web-defaults.desktop.in',
    output: 'oculus-web-defaults.desktop',
    configuration: {'libexecdir': libexecdir},
)
install_data(autostart, install_dir: join_paths(get_option('sysconfdir'), 'xdg', 'autostart'))

test('web-defaults', find_program('sh'), args: [files('test.sh'), files('oculus-web-defaults')])
