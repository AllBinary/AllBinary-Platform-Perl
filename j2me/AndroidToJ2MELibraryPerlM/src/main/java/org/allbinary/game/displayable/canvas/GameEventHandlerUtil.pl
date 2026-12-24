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

package org::allbinary::game::displayable::canvas::GameEventHandlerUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub removeAllListeners {
    my ($class) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'))->getInstance()->removeAllListeners();
        ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventHandler'))->getInstance()->removeAllListeners();
        ($java::lang::Object::jloaded{'org::allbinary::android::input::motion::GameInputMotionEventProcessorFactory'} // java::lang::Object::jload('org::allbinary::android::input::motion::GameInputMotionEventProcessorFactory'))->getInstance()->addListener();
}

use java::lang::Object ();
# lazy: use org::allbinary::android::input::motion::GameInputMotionEventProcessorFactory ();
# lazy: use org::allbinary::game::input::event::GameKeyEventHandler ();
# lazy: use org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler ();

1;

