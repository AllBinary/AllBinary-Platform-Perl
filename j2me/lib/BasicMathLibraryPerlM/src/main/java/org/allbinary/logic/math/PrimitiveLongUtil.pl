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

package org::allbinary::logic::math::PrimitiveLongUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{powerOfTen} = 0 unless exists $self->{powerOfTen};
    $self->{maxValue} = 0 unless exists $self->{maxValue};
    $self->{maxDigits} = 0 unless exists $self->{maxDigits};
    $self->{charArray} = undef unless exists $self->{charArray};
    $self->{currentTotalDigits} = 0 unless exists $self->{currentTotalDigits};
    $self->{primitiveLongSingleton} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveLongSingleton'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveLongSingleton'))->getInstance();
}


sub createPowerOfTen {
    my ($class, $powerOfTen) = @_;
        my $primitiveLongUtil = 'org::allbinary::logic::math::PrimitiveLongUtil'->new($powerOfTen, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT});
        if (do { use integer; $powerOfTen % 10 } != 0) {
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $logUtil->put($commonStrings->{EXCEPTION}, $primitiveLongUtil, $commonStrings->{CONSTRUCTOR}, java::lang::Throwable::jnew('java::lang::Exception', "Max must be power of 10"));
        }
        return $primitiveLongUtil;
}


sub new {
    my ($class, $powerOfTen, $unused) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{maxDigits} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::MathUtil'} // java::lang::Object::jload('org::allbinary::logic::math::MathUtil'))->getInstance()->getTotalDigits($powerOfTen);
        $self->{powerOfTen} = $powerOfTen;
        $self->{maxValue} = ((((((((($powerOfTen * 10) & 4294967295) ^ 2147483648) - 2147483648)) - 1) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{charArray} = [("\0") x ($self->{maxDigits})];
    return $self;
}


sub getCharArray {
    my ($self, $value) = @_;
        if ($value < 10) {
            $self->setCurrentTotalDigits(1);
            return $self->{primitiveLongSingleton}->{NUMBER_CHAR_ARRAYS}->[$value];
        }
        if ($value > $self->{maxValue}) {
            $self->setCurrentTotalDigits(3);
            return $self->{primitiveLongSingleton}->{UNK};
        }
        my $index = 0;
        my $div = $self->{powerOfTen};
        my $lastValue = 0;
        while ($div >= 1) {
            my $digit = ((((int(((((($value - $lastValue) & 4294967295) ^ 2147483648) - 2147483648)) / $div)) & 4294967295) ^ 2147483648) - 2147483648);
            if ($digit >= 0 && $digit < 10) {
                if ($digit == 0 && $index == 0) {
                } else {
                    $self->{charArray}->[($index++ + 0 * ($index > 2147483647 && ($index = -2147483648)))] = $self->{primitiveLongSingleton}->{NUMBER_CHAR_ARRAY}->[$digit];
                }
                $lastValue = (((($lastValue + ((((($digit * $div) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
            }
            $div = int($div / 10);
        }
        $self->setCurrentTotalDigits($index);
        return $self->{charArray};
}


sub setCurrentTotalDigits {
    my ($self, $currentTotalDigits) = @_;
        $self->{currentTotalDigits} = $currentTotalDigits;
}


sub getCurrentTotalDigits {
    my ($self) = @_;
        return $self->{currentTotalDigits};
}


sub getMaxDigits {
    my ($self) = @_;
        return $self->{maxDigits};
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::math::PrimitiveLongSingleton ();
# lazy: use org::allbinary::logic::math::MathUtil ();

1;

