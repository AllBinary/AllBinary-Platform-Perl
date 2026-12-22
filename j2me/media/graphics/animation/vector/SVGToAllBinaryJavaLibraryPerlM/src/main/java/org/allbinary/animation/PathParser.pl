# Generated Code Do Not Modify

package org::allbinary::animation::PathParser;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    return $self;
}


sub tokenize {
    my ($class, $d) = @_;
        my $tokens = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $sb = 'java::lang::StringBuilder'->new();
        for (my $i = 0; $i < length($d); $i++) {
            my $c = (($i) >= 0 && ($i) < length($d) ? substr($d, $i, 1) : java::lang::Object::jsioobe($i, $d));
            if ($c eq " " || $c eq "," || $c eq "\t" || $c eq "\n" || $c eq "\r") {
                if (java::lang::Object::jstring_call($sb, 'length') > 0) {
                    $tokens->add(java::lang::Object::jstring($sb));
                    $sb->setLength(0);
                }
            } elsif ($c eq "M" || $c eq "m" || $c eq "L" || $c eq "l" || $c eq "V" || $c eq "v" || $c eq "C" || $c eq "c" || $c eq "Z" || $c eq "z") {
                if (java::lang::Object::jstring_call($sb, 'length') > 0) {
                    $tokens->add(java::lang::Object::jstring($sb));
                    $sb->setLength(0);
                }
                $tokens->add(("" . ($c)));
            } else {
                $sb->append($c);
            }
        }
        if (java::lang::Object::jstring_call($sb, 'length') > 0) {
            $tokens->add(java::lang::Object::jstring($sb));
        }
        my $res = [(undef) x ($tokens->size())];
        $tokens->toArrayType($res);
        return $res;
}


sub parsePath {
    my ($class, $d, $outX, $outY, $maxPoints) = @_;
        my $tokens = __PACKAGE__->tokenize($d);
        my $count = [0];
        my $fixedPoint = ($java::lang::Object::jloaded{'org::allbinary::animation::FixedPoint'} // java::lang::Object::jload('org::allbinary::animation::FixedPoint'))->getInstance();
        my $curX = 0;
        my $curY = 0;
        my $startX = 0;
        my $startY = 0;
        my $idx = 0;
        while ($idx < scalar(@{$tokens})) {
            my $tok = $tokens->[($idx++ + 0 * ($idx > 2147483647 && ($idx = -2147483648)))];
            my $cmd = (0 < length($tok) ? substr($tok, 0, 1) : java::lang::Object::jsioobe(0, $tok));
            if ($cmd eq "M" || $cmd eq "m") {
                my $x = $fixedPoint->toFixed(($tokens->[($idx++ + 0 * ($idx > 2147483647 && ($idx = -2147483648)))] + 0));
                my $y = $fixedPoint->toFixed(($tokens->[($idx++ + 0 * ($idx > 2147483647 && ($idx = -2147483648)))] + 0));
                if ($cmd eq "m") {
                    $x = (((($x + ($curX)) & 4294967295) ^ 2147483648) - 2147483648);
                    $y = (((($y + ($curY)) & 4294967295) ^ 2147483648) - 2147483648);
                }
                $curX = $x;
                $curY = $y;
                $startX = $x;
                $startY = $y;
                $outX->[$count->[0]] = $curX;
                $outY->[$count->[0]] = $curY;
                (++$count->[0] > 2147483647 && ($count->[0] = -2147483648));
            } elsif ($cmd eq "L" || $cmd eq "l") {
                my $x = $fixedPoint->toFixed(($tokens->[($idx++ + 0 * ($idx > 2147483647 && ($idx = -2147483648)))] + 0));
                my $y = $fixedPoint->toFixed(($tokens->[($idx++ + 0 * ($idx > 2147483647 && ($idx = -2147483648)))] + 0));
                if ($cmd eq "l") {
                    $x = (((($x + ($curX)) & 4294967295) ^ 2147483648) - 2147483648);
                    $y = (((($y + ($curY)) & 4294967295) ^ 2147483648) - 2147483648);
                }
                $curX = $x;
                $curY = $y;
                $outX->[$count->[0]] = $curX;
                $outY->[$count->[0]] = $curY;
                (++$count->[0] > 2147483647 && ($count->[0] = -2147483648));
            } elsif ($cmd eq "V" || $cmd eq "v") {
                my $y = $fixedPoint->toFixed(($tokens->[($idx++ + 0 * ($idx > 2147483647 && ($idx = -2147483648)))] + 0));
                if ($cmd eq "v") {
                    $y = (((($y + ($curY)) & 4294967295) ^ 2147483648) - 2147483648);
                }
                $curY = $y;
                $outX->[$count->[0]] = $curX;
                $outY->[$count->[0]] = $curY;
                (++$count->[0] > 2147483647 && ($count->[0] = -2147483648));
            } elsif ($cmd eq "C" || $cmd eq "c") {
                my $x1 = $fixedPoint->toFixed(($tokens->[($idx++ + 0 * ($idx > 2147483647 && ($idx = -2147483648)))] + 0));
                my $y1 = $fixedPoint->toFixed(($tokens->[($idx++ + 0 * ($idx > 2147483647 && ($idx = -2147483648)))] + 0));
                my $x2 = $fixedPoint->toFixed(($tokens->[($idx++ + 0 * ($idx > 2147483647 && ($idx = -2147483648)))] + 0));
                my $y2 = $fixedPoint->toFixed(($tokens->[($idx++ + 0 * ($idx > 2147483647 && ($idx = -2147483648)))] + 0));
                my $x3 = $fixedPoint->toFixed(($tokens->[($idx++ + 0 * ($idx > 2147483647 && ($idx = -2147483648)))] + 0));
                my $y3 = $fixedPoint->toFixed(($tokens->[($idx++ + 0 * ($idx > 2147483647 && ($idx = -2147483648)))] + 0));
                if ($cmd eq "c") {
                    $x1 = (((($x1 + ($curX)) & 4294967295) ^ 2147483648) - 2147483648);
                    $y1 = (((($y1 + ($curY)) & 4294967295) ^ 2147483648) - 2147483648);
                    $x2 = (((($x2 + ($curX)) & 4294967295) ^ 2147483648) - 2147483648);
                    $y2 = (((($y2 + ($curY)) & 4294967295) ^ 2147483648) - 2147483648);
                    $x3 = (((($x3 + ($curX)) & 4294967295) ^ 2147483648) - 2147483648);
                    $y3 = (((($y3 + ($curY)) & 4294967295) ^ 2147483648) - 2147483648);
                }
                ($java::lang::Object::jloaded{'org::allbinary::animation::PGUtil'} // java::lang::Object::jload('org::allbinary::animation::PGUtil'))->getInstance()->flattenCubicBezier($curX, $curY, $x1, $y1, $x2, $y2, $x3, $y3, $outX, $outY, $count, $maxPoints);
                $curX = $x3;
                $curY = $y3;
            } elsif ($cmd eq "Z" || $cmd eq "z") {
                $curX = $startX;
                $curY = $startY;
                $outX->[$count->[0]] = $curX;
                $outY->[$count->[0]] = $curY;
                (++$count->[0] > 2147483647 && ($count->[0] = -2147483648));
            }
            while ($idx < scalar(@{$tokens}) && !(__PACKAGE__->isCommand($tokens->[$idx]))) {
                if ($cmd eq "M" || $cmd eq "m" || $cmd eq "L" || $cmd eq "l") {
                    my $x = $fixedPoint->toFixed(($tokens->[($idx++ + 0 * ($idx > 2147483647 && ($idx = -2147483648)))] + 0));
                    my $y = $fixedPoint->toFixed(($tokens->[($idx++ + 0 * ($idx > 2147483647 && ($idx = -2147483648)))] + 0));
                    if ($cmd eq "m" || $cmd eq "l") {
                        $x = (((($x + ($curX)) & 4294967295) ^ 2147483648) - 2147483648);
                        $y = (((($y + ($curY)) & 4294967295) ^ 2147483648) - 2147483648);
                    }
                    $curX = $x;
                    $curY = $y;
                    $outX->[$count->[0]] = $curX;
                    $outY->[$count->[0]] = $curY;
                    (++$count->[0] > 2147483647 && ($count->[0] = -2147483648));
                } elsif ($cmd eq "V" || $cmd eq "v") {
                    my $y = $fixedPoint->toFixed(($tokens->[($idx++ + 0 * ($idx > 2147483647 && ($idx = -2147483648)))] + 0));
                    if ($cmd eq "v") {
                        $y = (((($y + ($curY)) & 4294967295) ^ 2147483648) - 2147483648);
                    }
                    $curY = $y;
                    $outX->[$count->[0]] = $curX;
                    $outY->[$count->[0]] = $curY;
                    (++$count->[0] > 2147483647 && ($count->[0] = -2147483648));
                }
            }
        }
        return $count->[0];
}


sub isCommand {
    my ($class, $tok) = @_;
        my $c = (0 < length($tok) ? substr($tok, 0, 1) : java::lang::Object::jsioobe(0, $tok));
        return index("MmLlVvCcZz", $c) >= 0;
}

use java::lang::Object ();
use java::lang::StringBuilder ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::animation::FixedPoint ();
# lazy: use org::allbinary::animation::PGUtil ();

1;

