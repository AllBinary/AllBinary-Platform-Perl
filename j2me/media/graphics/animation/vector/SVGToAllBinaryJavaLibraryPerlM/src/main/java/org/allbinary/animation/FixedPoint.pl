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
    $self->{ONE} = 1 << 16;
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::animation::FixedPoint::instance;
}


sub toFixed_j1_1 {
    my ($self, $val) = @_;
        return unpack('l', pack('L', (int(($val * 65536.0))) & 0xffffffff));
}


sub toFixed_j1_2 {
    my ($self, $val) = @_;
        return unpack('l', pack('L', (int(($val * 65536.0))) & 0xffffffff));
}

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
        return unpack('l', pack('L', ((POSIX::floor((($a * $b)) / (2 ** (16))))) & 0xffffffff));
}


sub div {
    my ($self, $a, $b) = @_;
        return unpack('l', pack('L', ((int((($a) << 16) / $b))) & 0xffffffff));
}


sub toInt {
    my ($self, $fixed) = @_;
        return unpack('l', pack('L', (POSIX::floor(($fixed) / (2 ** (16)))) & 0xffffffff));
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

