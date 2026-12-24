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

package org::allbinary::input::motion::gesture::observer::MotionEventCircularPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{MIN} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance()->{LAST_MOTION}->getId();
    $self->{eventPool} = ($java::lang::Object::jloaded{'org::allbinary::logic::util::event::AllBinaryEventCircularPool'} // java::lang::Object::jload('org::allbinary::logic::util::event::AllBinaryEventCircularPool'))->new((((((($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX} - 1) - $self->{MIN}) & 4294967295) ^ 2147483648) - 2147483648));
}


sub createPool {
    my ($class, $id) = @_;
        return 'org::allbinary::input::motion::gesture::observer::MotionEventCircularPool'->new($id);
}


sub new {
    my ($class, $id) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{eventPool}->initAllBinaryEventCircularPool(($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::MotionEventFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::MotionEventFactory'))->new($self->{eventPool}, $id));
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $motionGestureInput) = @_;
        return $self->{eventPool}->getInstance((((($motionGestureInput->getId() - $self->{MIN}) & 4294967295) ^ 2147483648) - 2147483648));
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventCircularPool ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionEventFactory ();

1;

