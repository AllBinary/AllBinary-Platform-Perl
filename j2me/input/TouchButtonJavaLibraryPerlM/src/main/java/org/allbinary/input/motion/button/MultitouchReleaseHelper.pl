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

package org::allbinary::input::motion::button::MultitouchReleaseHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::motion::button::ReleaseHelper';



sub new {
    my ($class, $touchButtonRecognizer) = @_;
    my $self = $class->SUPER::new($touchButtonRecognizer);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub release {
    my ($self, $touchButtonInput, $deviceId) = @_;
    return $self->SUPER::release(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::release');
        my $cancelTouchButtonInput = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::CancelTouchButtonInputFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::CancelTouchButtonInputFactory'))->getInstance()->getCancel($touchButtonInput);
        my $nextTouchButtonInput = undef;
        my $gameKeyEvent = undef;
        for (my $index = (((($self->{touchButtonRecognizer}->{currentlyPressedTouchButtonSingleton}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $nextTouchButtonInput = $self->{touchButtonRecognizer}->{currentlyPressedTouchButtonSingleton}->get($index);
            if (java::lang::Object::jsame($cancelTouchButtonInput, $nextTouchButtonInput)
            ) {
                $gameKeyEvent = $nextTouchButtonInput->getGameKeyEvent();
                $self->{touchButtonRecognizer}->{upGameKeyEventHandler}->fireEvent($gameKeyEvent);
                $self->{touchButtonRecognizer}->{upGameKeyEventHandler}->getInstanceForDevice($deviceId)->fireEvent($gameKeyEvent);
                $self->{touchButtonRecognizer}->{currentlyPressedTouchButtonSingleton}->removeAt($index);
            }
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
use org::allbinary::input::motion::button::ReleaseHelper ();
# lazy: use org::allbinary::input::motion::button::CancelTouchButtonInputFactory ();

1;

