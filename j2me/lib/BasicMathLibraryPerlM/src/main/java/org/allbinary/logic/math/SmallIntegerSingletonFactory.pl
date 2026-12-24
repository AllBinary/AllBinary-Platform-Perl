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

package org::allbinary::logic::math::SmallIntegerSingletonFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::math::SmallIntegerSingletonFactory'->new() };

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
        return $org::allbinary::logic::math::SmallIntegerSingletonFactory::instance;
}


sub getMin {
    my ($self) = @_;
        my $minAllowed = $self->getMinAllowed();
        if ($self->{MIN} <= $minAllowed) {
            if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isJ2ME()) {
            } elsif (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid()) {
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                $logUtil->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Android InputFactory was initialized before GameMidlet: ")->appendint($self->{MIN})), $self, "getMin");
                $self->initWithRange(0x291, 6);
            } else {
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                $logUtil->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: ")->appendint($self->{MIN})), $self, "getMin");
                $self->initWithRange(0x2D0, 6);
            }
        }
        if ($self->{MIN} <= $minAllowed) {
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            $logUtil->put("This means you loaded the InputFactory before determining the platform input size requirements.", $self, "getMin", java::lang::Throwable::jnew('java::lang::Exception'));
        }
        return $self->{MIN};
}


sub getMinAllowed {
    my ($self) = @_;
        if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isJ2ME()) {
            return 0;
        } else {
            if (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid()) {
                return 0x101;
            } else {
                return 23;
            }
        }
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
        if ($self->{lastMin} < $self->{POSITIVE_MAX} || $self->{lastNegativeMin} < $self->{NEGATIVE_MAX}) {
            for (my $index = (((($self->{POSITIVE_MAX} - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= $self->{lastMin}; $index--) {
                do { my $ja = $self->{INTEGER_ARRAY}; my $ji = $index + $self->{NEGATIVE_MAX}; $ja->[$ji] = $index };
            }
            for (my $index = (((($self->{NEGATIVE_MAX} - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= $self->{lastNegativeMin}; $index--) {
                do { my $ja = $self->{INTEGER_ARRAY}; my $ji = $index; $ja->[$ji] = ((((-($index)) & 4294967295) ^ 2147483648) - 2147483648) };
            }
            $self->{lastMin} = $self->{POSITIVE_MAX};
            $self->{MIN} = $self->{lastMin};
            $self->{lastNegativeMin} = $self->{NEGATIVE_MAX};
        }
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->initWithRange(23, 0);
    return $self;
}


sub getAt {
    my ($self, $index) = @_;
        return $self->{INTEGER_ARRAY}->[$index + $self->{NEGATIVE_MAX}];
}


sub getAtNoThrow {
    my ($self, $index) = @_;
        if ((((($index + $self->{NEGATIVE_MAX}) & 4294967295) ^ 2147483648) - 2147483648) > ((((scalar(@{$self->{INTEGER_ARRAY}}) - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
            return $self->{INTEGER_ARRAY}->[-1 + $self->{NEGATIVE_MAX}];
        }
        return $self->{INTEGER_ARRAY}->[$index + $self->{NEGATIVE_MAX}];
}


sub createInstance {
    my ($self, $index) = @_;
        my $integer = $self->getAt($index);
        if (!defined($integer)) {
            $integer = $index;
        }
        return $integer;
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
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();

1;

