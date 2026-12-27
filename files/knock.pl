# The R1 has no volume buttons, so you can't hold a key to get its install mode. For about a second after it gets power
# it listens on USB instead: it says READY, and if you answer FASTBOOT, that's where it goes. This waits for that second.
use strict; use POSIX qw(:termios_h); use Fcntl; use Time::HiRes qw(time sleep); my $until = time + ($ARGV[0] || 600); my %tried;
while (time < $until) { my @p = $ENV{KNOCK_PORTS} ? glob($ENV{KNOCK_PORTS}) : (glob('/dev/cu.usbmodem*'), glob('/dev/ttyACM*')); my %now = map { $_ => 1 } @p; for (keys %tried) { delete $tried{$_} unless $now{$_}; }
    for my $p (@p) { next if $tried{$p}; sysopen(my $f, $p, O_RDWR | O_NOCTTY | O_NONBLOCK) or do { sleep .03; next }; $tried{$p} = 1; my $fd = fileno($f); my $t = POSIX::Termios->new; if ($t->getattr($fd)) { $t->setiflag(0); $t->setoflag(0); $t->setlflag(0); $t->setcflag(CS8 | CREAD | CLOCAL); $t->setispeed(B9600); $t->setospeed(B9600); $t->setcc(VMIN, 0); $t->setcc(VTIME, 0); $t->setattr($fd, TCSANOW); }
        my $got = ''; my $end = time + 3; while (time < $end && length($got) < 64) { my $r = ''; vec($r, $fd, 1) = 1; if (select($r, undef, undef, .1)) { my $n = sysread($f, my $b, 64); last if defined $n && !$n; $got .= $b if $n; } if ($got =~ /READY/) { syswrite($f, 'FASTBOOT'); sleep .3; close $f; exit 0; } } close $f; }
    sleep .03; } exit 1;
