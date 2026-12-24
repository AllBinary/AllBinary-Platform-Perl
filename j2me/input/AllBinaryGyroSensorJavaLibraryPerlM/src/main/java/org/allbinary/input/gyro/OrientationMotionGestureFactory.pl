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

package org::allbinary::input::gyro::OrientationMotionGestureFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{LEFT} = undef unless exists $self->{LEFT};
    $self->{RIGHT} = undef unless exists $self->{RIGHT};
    $self->{UP} = undef unless exists $self->{UP};
    $self->{DOWN} = undef unless exists $self->{DOWN};
    $self->{ROLL_LEFT} = undef unless exists $self->{ROLL_LEFT};
    $self->{ROLL_RIGHT} = undef unless exists $self->{ROLL_RIGHT};
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::input::gyro::OrientationMotionGestureFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::input::gyro::OrientationMotionGestureFactory::instance = 'org::allbinary::input::gyro::OrientationMotionGestureFactory'->new();
        }
        return $org::allbinary::input::gyro::OrientationMotionGestureFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $MAX = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX};
        $self->{LEFT} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 20) & 4294967295) ^ 2147483648) - 2147483648), "Left Orient");
        $self->{RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 21) & 4294967295) ^ 2147483648) - 2147483648), "Right Orient");
        $self->{UP} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 22) & 4294967295) ^ 2147483648) - 2147483648), "Up Orient");
        $self->{DOWN} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 23) & 4294967295) ^ 2147483648) - 2147483648), "Down Orient");
        $self->{ROLL_LEFT} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 24) & 4294967295) ^ 2147483648) - 2147483648), "Roll Left");
        $self->{ROLL_RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 25) & 4294967295) ^ 2147483648) - 2147483648), "Roll Right");
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::logic::NullUtil ();

1;

