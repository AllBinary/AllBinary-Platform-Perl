#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify

package org::allbinary::logic::math::SmallLongFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::math::SmallLongFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NEGATIVE_MAX} = 500;
    $self->{POSITIVE_MAX} = 0x2D1;
    $self->{INTEGER_ARRAY} = [(undef) x ((((($self->{NEGATIVE_MAX} + $self->{POSITIVE_MAX}) & 4294967295) ^ 2147483648) - 2147483648))];
    $self->{STRING_ARRAY} = [(undef) x ((((($self->{NEGATIVE_MAX} + $self->{POSITIVE_MAX}) & 4294967295) ^ 2147483648) - 2147483648))];
    $self->{MIN} = 0;
    $self->{lastMin} = 0;
    $self->{lastNegativeMin} = 0;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::math::SmallLongFactory::instance;
}


sub initWithRange {
    my ($self, $value, $negativeValue) = @_;
        for (my $index = (((($value - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= $self->{lastMin}; $index--) {
            do { my $ja = $self->{INTEGER_ARRAY}; my $ji = $index + $self->{NEGATIVE_MAX}; $ja->[$ji] = $index };
        }
        for (my $index = (((($negativeValue - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= $self->{lastNegativeMin}; $index--) {
            do { my $ja = $self->{INTEGER_ARRAY}; my $ji = $index; $ja->[$ji] = ((((-($index)) & 4294967295) ^ 2147483648) - 2147483648) };
        }
        if ($self->{lastMin} < $value) {
            $self->{lastMin} = $value;
            $self->{MIN} = $value;
        }
        if ($self->{lastNegativeMin} < $negativeValue) {
            $self->{lastNegativeMin} = $negativeValue;
        }
}


sub init {
    my ($self) = @_;
        if (!defined($self->{INTEGER_ARRAY}->[0])) {
            if ($self->{lastMin} < $self->{POSITIVE_MAX} || $self->{lastNegativeMin} < $self->{NEGATIVE_MAX}) {
                for (my $index = (((($self->{POSITIVE_MAX} - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= $self->{lastMin}; $index--) {
                    do { my $ja = $self->{INTEGER_ARRAY}; my $ji = $index + $self->{NEGATIVE_MAX}; $ja->[$ji] = $index };
                }
                for (my $index = (((($self->{NEGATIVE_MAX} - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= $self->{lastNegativeMin}; $index--) {
                    do { my $ja = $self->{INTEGER_ARRAY}; my $ji = $index; $ja->[$ji] = ((((-($index)) & 4294967295) ^ 2147483648) - 2147483648) };
                }
                $self->{lastMin} = $self->{POSITIVE_MAX};
                $self->{lastNegativeMin} = $self->{NEGATIVE_MAX};
            }
        }
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstanceNoThrow {
    my ($self, $index) = @_;
        if (do { use integer; $index + $self->{NEGATIVE_MAX} } > ((((scalar(@{$self->{INTEGER_ARRAY}}) - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
            return $self->{INTEGER_ARRAY}->[-1 + $self->{NEGATIVE_MAX}];
        }
        return $self->{INTEGER_ARRAY}->[((((($index) & 4294967295) ^ 2147483648) - 2147483648)) + $self->{NEGATIVE_MAX}];
}


sub getString {
    my ($self, $index) = @_;
        my $i = (((($index + $self->{NEGATIVE_MAX}) & 4294967295) ^ 2147483648) - 2147483648);
        if (!defined($self->{STRING_ARRAY}->[$i])) {
            do { my $ja = $self->{STRING_ARRAY}; my $ji = $i; $ja->[$ji] = java::lang::Object::jstring($self->{INTEGER_ARRAY}->[$i]) };
        }
        return $self->{STRING_ARRAY}->[$i];
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

