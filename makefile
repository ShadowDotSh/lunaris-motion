.PHONY: install uninstall

build_dir := ./src
target_dir := /etc/lunaris/motion

install:
	install -Dm755 "$(build_dir)/lunaris-motion" "$(DESTDIR)/usr/bin/lunaris-motion"
	install -Dm755 "$(build_dir)/etc/daemon.sh"  "$(DESTDIR)/$(target_dir)/daemon.sh"
	install -Dm644 "$(build_dir)/etc/rofi.rasi"  "$(DESTDIR)/$(target_dir)/rofi.rasi"
	install -Dm644 "$(build_dir)/etc/mpv.conf"   "$(DESTDIR)/$(target_dir)/mpv.conf"
	install -Dm644 "$(build_dir)/etc/mpv.lua"    "$(DESTDIR)/$(target_dir)/mpv.lua"

uninstall:
	rm -rf "/usr/bin/lunaris-motion"
	rm -rf "$(target_dir)"
