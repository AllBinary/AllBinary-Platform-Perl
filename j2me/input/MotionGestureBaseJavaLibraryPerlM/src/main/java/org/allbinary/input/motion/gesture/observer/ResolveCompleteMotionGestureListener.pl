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

package org::allbinary::input::motion::gesture::observer::ResolveCompleteMotionGestureListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::input::motion::gesture::observer::CompleteMotionGestureListenerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $self->{logUtil}->putF("MotionGesture to CompleteMotionGesture Reciever", $self, $commonStrings->{CONSTRUCTOR});
        ($java::lang::Object::jloaded{'org::allbinary::game::input::CompleteMotionGestureInputEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::CompleteMotionGestureInputEventHandler'))->getInstance()->addListener(($java::lang::Object::jloaded{'org::allbinary::game::input::motion::action::GameKeyFromMotionGestureEventListener'} // java::lang::Object::jload('org::allbinary::game::input::motion::action::GameKeyFromMotionGestureEventListener'))->new());
    return $self;
}


# throws Exception
sub onMotionGestureCompleted {
    my ($self, $list) = @_;
        my $configuration = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory'))->getInstance();
        my $commandActionsList = $configuration->getAssociateCommandActionsList();
        my $size = $commandActionsList->size();
        for (my $index = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $association = $commandActionsList->{objectArray}->[$index];
            if ($association->isMotionGestureArrayEquals($list) == 1) {
                my $completeMotionGestureInputEvent = $association->getCommandAction();
                ($java::lang::Object::jloaded{'org::allbinary::game::input::CompleteMotionGestureInputEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::CompleteMotionGestureInputEventHandler'))->getInstance()->fireEvent($completeMotionGestureInputEvent);
                last;
            }
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::CompleteMotionGestureInputEventHandler ();
# lazy: use org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent ();
# lazy: use org::allbinary::game::input::motion::action::GameKeyFromMotionGestureEventListener ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureToMotionGestureActionAssociation ();
# lazy: use org::allbinary::input::motion::gesture::configuration::MotionGestureConfiguration ();
# lazy: use org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::input::motion::gesture::observer::CompleteMotionGestureListenerInterface ();

1;

