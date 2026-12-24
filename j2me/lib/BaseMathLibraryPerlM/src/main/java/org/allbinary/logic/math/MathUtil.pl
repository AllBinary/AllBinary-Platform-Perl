# Generated Code Do Not Modify

package org::allbinary::logic::math::MathUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::math::MathUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{ACCURACY} = 100;
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::math::MathUtil::instance;
}


sub getTotalDigits {
    my ($self, $digits) = @_;
        my $total = 0;
        while ($digits > 0) {
            $digits = int($digits / 10);
            (++$total > 2147483647 && ($total = -2147483648));
        }
        return $total;
}


sub sqrt {
    my ($self, $value) = @_;
        if ($value <= 1) {
            return $value;
        }
        my $accumulated = do { use integer; $value >> 1 };
        my $result = do { use integer; ((((($accumulated + (((((int($value / $accumulated)) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) >> 1 };
        while (1) {
            $accumulated = $result;
            $result = do { use integer; ((((($accumulated + (((((int($value / $accumulated)) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) >> 1 };
            last unless ($accumulated > $result);
        }
        return $accumulated;
}


sub sqrtd {
    my ($self, $x) = @_;
        if ($x == 0) {
            return 0.0;
        }
        if ($x < 0) {
            return -1.0;
        }
        my $result = $x;
        for (my $index = 0; $index < $self->{ACCURACY}; $index++) {
            $result = ($result + (do { my $jl = $x; my $jr = $result; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })) / 2.0;
        }
        return $result;
}


sub abs {
    my ($self, $value) = @_;
        return (($value < 0) ? ((((-($value)) & 4294967295) ^ 2147483648) - 2147483648) : $value);
}


sub abslong {
    my ($self, $value) = @_;
        return (($value < 0) ? do { use integer; -($value) } : $value);
}


sub min {
    my ($self, $value, $value2) = @_;
        return (($value <= $value2) ? $value : $value2);
}


sub max {
    my ($self, $value, $value2) = @_;
        return (($value >= $value2) ? $value : $value2);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use jsinterop::annotations::JsType ();

1;

