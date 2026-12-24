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

package org::allbinary::math::AngleIncrementInfo;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $INCREMENT = "Inc: ";

sub _init_fields {
    my ($self) = @_;
    $self->{angleIncrement} = 0 unless exists $self->{angleIncrement};
    $self->{DOWN_FRAME} = undef unless exists $self->{DOWN_FRAME};
    $self->{UP_FRAME} = undef unless exists $self->{UP_FRAME};
    $self->{LEFT_FRAME} = undef unless exists $self->{LEFT_FRAME};
    $self->{RIGHT_FRAME} = undef unless exists $self->{RIGHT_FRAME};
    $self->{frameUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::FrameUtil'} // java::lang::Object::jload('org::allbinary::math::FrameUtil'))->getInstance();
}


sub new {
    my ($class, $angleIncrement) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{angleIncrement} = $angleIncrement;
        my $angleFactory = ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance();
        my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
        $self->{DOWN_FRAME} = $smallIntegerSingletonFactory->getAt(((((int($angleFactory->{DOWN}->getValue() / $self->{angleIncrement})) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{UP_FRAME} = $smallIntegerSingletonFactory->getAt($angleFactory->{UP}->getValue());
        $self->{LEFT_FRAME} = $smallIntegerSingletonFactory->getAt(((((int($angleFactory->{LEFT}->getValue() / $self->{angleIncrement})) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{RIGHT_FRAME} = $smallIntegerSingletonFactory->getAt(((((int($angleFactory->{RIGHT}->getValue() / $self->{angleIncrement})) & 4294967295) ^ 2147483648) - 2147483648));
    return $self;
}


sub getFrameAngle {
    my ($self, $frame) = @_;
        return $self->{frameUtil}->getFrameAngle($frame, $self->{angleIncrement});
}


sub getAngleIncrement {
    my ($self) = @_;
        return $self->{angleIncrement};
}


sub toString {
    my ($self) = @_;
        return java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($org::allbinary::math::AngleIncrementInfo::INCREMENT)->appendshort($self->{angleIncrement}));
}


sub getClosestGeneralDirection {
    my ($self, $angle) = @_;
        my $closestDirection = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(360);
        if (((((int($self->{UP_FRAME} // java::lang::Object::jnpe()) - $angle) & 4294967295) ^ 2147483648) - 2147483648) < ((((int($closestDirection // java::lang::Object::jnpe()) - $angle) & 4294967295) ^ 2147483648) - 2147483648)) {
            $closestDirection = $self->{UP_FRAME};
        }
        if (((((int($self->{DOWN_FRAME} // java::lang::Object::jnpe()) - $angle) & 4294967295) ^ 2147483648) - 2147483648) < ((((int($closestDirection // java::lang::Object::jnpe()) - $angle) & 4294967295) ^ 2147483648) - 2147483648)) {
            $closestDirection = $self->{DOWN_FRAME};
        }
        if (((((int($self->{LEFT_FRAME} // java::lang::Object::jnpe()) - $angle) & 4294967295) ^ 2147483648) - 2147483648) < ((((int($closestDirection // java::lang::Object::jnpe()) - $angle) & 4294967295) ^ 2147483648) - 2147483648)) {
            $closestDirection = $self->{LEFT_FRAME};
        }
        if (((((int($self->{RIGHT_FRAME} // java::lang::Object::jnpe()) - $angle) & 4294967295) ^ 2147483648) - 2147483648) < ((((int($closestDirection // java::lang::Object::jnpe()) - $angle) & 4294967295) ^ 2147483648) - 2147483648)) {
            $closestDirection = $self->{RIGHT_FRAME};
        }
        return int($closestDirection // java::lang::Object::jnpe());
}

use java::lang::Object ();
# use jsinterop::annotations::JsType ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# use jsinterop::annotations::JsProperty ();
# use jsinterop::annotations::JsMethod ();
# use jsinterop::annotations::JsConstructor ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::math::FrameUtil ();

1;

