# Puts AC OS2's system together: pieces of the original Android, and what's new.  build.pl ANDROID.img MAP DATA OUT
use strict; my ($a, $m, $d, $o) = @ARGV; my $B = 4096; my $n = 0; my $all = 0;
open(my $A, '<:raw', $a) or die "$a: $!"; open(my $D, '<:raw', $d) or die "$d: $!"; open(my $O, '>:raw', $o) or die "$o: $!"; open(my $M, '<', $m) or die; my @l = <$M>; for (@l) { my @x = split; $all += $x[-1]; }
sub copy { my ($f, $c) = @_; while ($c > 0) { my $w = $c > 1024 ? 1024 : $c; my $b; my $r = read($f, $b, $w * $B); die "a file ended too soon\n" if !defined $r || $r != $w * $B; print $O $b or die "couldn't write (is the disk full?)\n"; $c -= $w; } }
$| = 1; my $was = -1; for (@l) { my @x = split; if ($x[0] eq 'c') { seek($A, $x[1] * $B, 0); copy($A, $x[2]); } elsif ($x[0] eq 'd') { copy($D, $x[1]); } else { my $c = $x[1]; while ($c > 0) { my $w = $c > 1024 ? 1024 : $c; print $O "\0" x ($w * $B) or die "couldn't write (is the disk full?)\n"; $c -= $w; } } $n += $x[-1]; my $p = int($n * 100 / $all); if ($p != $was) { print "\r  $p%"; $was = $p; } }
close($O) or die "couldn't write (is the disk full?)\n"; print "\n";
