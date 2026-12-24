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

package org::allbinary::input::motion::gesture::TouchMotionGestureFactory;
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
    $self->{PRESSED} = undef unless exists $self->{PRESSED};
    $self->{RELEASED} = undef unless exists $self->{RELEASED};
    $self->{DIAGONAL_DOWN_RIGHT} = undef unless exists $self->{DIAGONAL_DOWN_RIGHT};
    $self->{DIAGONAL_DOWN_LEFT} = undef unless exists $self->{DIAGONAL_DOWN_LEFT};
    $self->{DIAGONAL_UP_RIGHT} = undef unless exists $self->{DIAGONAL_UP_RIGHT};
    $self->{DIAGONAL_UP_LEFT} = undef unless exists $self->{DIAGONAL_UP_LEFT};
    $self->{SCROLL_UP} = undef unless exists $self->{SCROLL_UP};
    $self->{SCROLL_DOWN} = undef unless exists $self->{SCROLL_DOWN};
    $self->{NO_MOTION} = undef unless exists $self->{NO_MOTION};
    $self->{LAST_MOTION} = undef unless exists $self->{LAST_MOTION};
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::input::motion::gesture::TouchMotionGestureFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::input::motion::gesture::TouchMotionGestureFactory::instance = 'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'->new();
        }
        return $org::allbinary::input::motion::gesture::TouchMotionGestureFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $MAX = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX};
        $self->{LEFT} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 3) & 4294967295) ^ 2147483648) - 2147483648), "Left Touch");
        $self->{RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 4) & 4294967295) ^ 2147483648) - 2147483648), "Right Touch");
        $self->{UP} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 5) & 4294967295) ^ 2147483648) - 2147483648), "Up Touch");
        $self->{DOWN} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 6) & 4294967295) ^ 2147483648) - 2147483648), "Down Touch");
        $self->{PRESSED} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 7) & 4294967295) ^ 2147483648) - 2147483648), "Screen Press");
        $self->{RELEASED} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 8) & 4294967295) ^ 2147483648) - 2147483648), "Released");
        $self->{DIAGONAL_DOWN_RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 9) & 4294967295) ^ 2147483648) - 2147483648), "Diagonal Dn R");
        $self->{DIAGONAL_DOWN_LEFT} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 10) & 4294967295) ^ 2147483648) - 2147483648), "Diagonal Dn L");
        $self->{DIAGONAL_UP_RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 11) & 4294967295) ^ 2147483648) - 2147483648), "Diagonal Up R");
        $self->{DIAGONAL_UP_LEFT} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 12) & 4294967295) ^ 2147483648) - 2147483648), "Diagonal Up L");
        $self->{SCROLL_UP} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 13) & 4294967295) ^ 2147483648) - 2147483648), "Scroll Up");
        $self->{SCROLL_DOWN} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 14) & 4294967295) ^ 2147483648) - 2147483648), "Scroll Down");
        $self->{NO_MOTION} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 2) & 4294967295) ^ 2147483648) - 2147483648), "No Motion");
        $self->{LAST_MOTION} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureInput'))->new((((($MAX - 19) & 4294967295) ^ 2147483648) - 2147483648), "Last Motion");
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();

1;

