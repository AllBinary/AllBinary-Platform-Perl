# Generated Code Do Not Modify

package org::allbinary::animation::FixedPoint;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::animation::FixedPoint'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{ONE} = ((((1 << 16) & 4294967295) ^ 2147483648) - 2147483648);
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::animation::FixedPoint::instance;
}


sub toFixed_j1_1 {
    my ($self, $val) = @_;
        return java::lang::Object::jd2i(($val * 65536.0));
}
BEGIN { *toFixed_jsig_DOUBLE = \&toFixed_j1_1; }


sub toFixed_j1_2 {
    my ($self, $val) = @_;
        return java::lang::Object::jd2i(($val * 65536.0));
}
BEGIN { *toFixed_jsig_FLOAT = \&toFixed_j1_2; }

sub toFixed {
    my ($invocant, @arguments) = @_;
    return toFixed_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method toFixed takes " . scalar(@arguments) . " arguments";
}

sub toFixed_j1 {
    my ($invocant, @arguments) = @_;
    return toFixed_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return toFixed_j1_2($invocant, @arguments);
}


sub mul {
    my ($self, $a, $b) = @_;
        return (((((do { use integer; (do { use integer; $a * $b }) >> ((16) & 63) })) & 4294967295) ^ 2147483648) - 2147483648);
}


sub div {
    my ($self, $a, $b) = @_;
        return (((((do { use integer; (do { use integer; ($a) << ((16) & 63) }) / $b })) & 4294967295) ^ 2147483648) - 2147483648);
}


sub toInt {
    my ($self, $fixed) = @_;
        return do { use integer; $fixed >> 16 };
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

