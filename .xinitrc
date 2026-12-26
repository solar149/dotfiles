#!/bin/sh

# xinitrc runs automatically when running startx.

# There are some impoartant commands to run when starting a graphical
# environment. Those commands are kept in .xprofile to avoit doubling
# up ocmmands. That file is sourced in the line below.

# This apparently makes the xdg-desktop-portal-dtk.service work?
xinitdir="/etc/X11/xinit"
if [ -d "$xinitdir"/xinitrc.d ] ; then
	for f in "$xinitdir/xinitrc.d"/?*.sh ; do
		[ -x "$f" ] && . "$f"
	done
	unset f
fi

# xprofile
[ -f ~/.xprofile ] && . ~/.xprofile

# Start DWM with fast restart
while :; do
	ssh-agent dwm
done
