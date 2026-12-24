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

package org::allbinary::input::motion::gesture::MotionGestureToMotionGestureActionAssociation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{list} = undef unless exists $self->{list};
    $self->{motionGestureAction} = undef unless exists $self->{motionGestureAction};
}


sub new {
    my ($class, $list, $commandAction) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{list} = $list;
        $self->{motionGestureAction} = $commandAction;
    return $self;
}


sub getMotionGesture {
    my ($self) = @_;
        return $self->{list};
}


sub setMotionGestures {
    my ($self, $list) = @_;
        $self->{list} = $list;
}


sub getCommandAction {
    my ($self) = @_;
        return $self->{motionGestureAction};
}


sub setMotionGestureAction {
    my ($self, $commandAction) = @_;
        $self->{motionGestureAction} = $commandAction;
}


sub isMotionGestureArrayEquals {
    my ($self, $aList) = @_;
        my $size = $aList->size();
        if ($self->{list}->size() != $size) {
            return 0;
        }
        for (my $i = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $i >= 0; $i--) {
            if (!java::lang::Object::jsame($aList->{objectArray}->[$i], $self->{list}->{objectArray}->[$i])
            ) {
                return 0;
            }
        }
        return 1;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::CompleteMotionGestureInputEvent ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

