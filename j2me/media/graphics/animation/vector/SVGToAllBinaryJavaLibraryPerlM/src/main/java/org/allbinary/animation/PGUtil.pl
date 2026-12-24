# Generated Code Do Not Modify

package org::allbinary::animation::PGUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::animation::PGUtil'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::animation::PGUtil::instance;
}


sub flattenCubicBezier {
    my ($self, $x0, $y0, $x1, $y1, $x2, $y2, $x3, $y3, $outX, $outY, $count, $maxPoints) = @_;
        my $fixedPoint = ($java::lang::Object::jloaded{'org::allbinary::animation::FixedPoint'} // java::lang::Object::jload('org::allbinary::animation::FixedPoint'))->getInstance();
        my $steps = 10;
        for (my $i = 1; $i <= $steps; $i++) {
            my $t = $fixedPoint->div($fixedPoint->toFixed_jsig_DOUBLE($i), $fixedPoint->toFixed_jsig_FLOAT($steps));
            my $mt = (((($fixedPoint->{ONE} - $t) & 4294967295) ^ 2147483648) - 2147483648);
            my $mt3 = $fixedPoint->mul($fixedPoint->mul($mt, $mt), $mt);
            my $mt2t3 = ((((3 * $fixedPoint->mul($fixedPoint->mul($mt, $mt), $t)) & 4294967295) ^ 2147483648) - 2147483648);
            my $mtt23 = ((((3 * $fixedPoint->mul($fixedPoint->mul($mt, $t), $t)) & 4294967295) ^ 2147483648) - 2147483648);
            my $t3 = $fixedPoint->mul($fixedPoint->mul($t, $t), $t);
            my $x = (((($fixedPoint->mul($mt3, $x0) + $fixedPoint->mul($mt2t3, $x1) + $fixedPoint->mul($mtt23, $x2) + $fixedPoint->mul($t3, $x3)) & 4294967295) ^ 2147483648) - 2147483648);
            my $y = (((($fixedPoint->mul($mt3, $y0) + $fixedPoint->mul($mt2t3, $y1) + $fixedPoint->mul($mtt23, $y2) + $fixedPoint->mul($t3, $y3)) & 4294967295) ^ 2147483648) - 2147483648);
            if ($count->[0] < $maxPoints) {
                $outX->[$count->[0]] = $x;
                $outY->[$count->[0]] = $y;
                (++$count->[0] > 2147483647 && ($count->[0] = -2147483648));
            }
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::FixedPoint ();

1;

