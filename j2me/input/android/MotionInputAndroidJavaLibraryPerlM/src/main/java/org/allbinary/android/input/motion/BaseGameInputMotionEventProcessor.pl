#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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

package org::allbinary::android::input::motion::BaseGameInputMotionEventProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::android::input::motion::MotionEventProcessor';


sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = 'org::allbinary::string::CommonStrings'->getInstance();
    $self->{gameMotionGestureListener} = undef unless exists $self->{gameMotionGestureListener};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{gameMotionGestureListener} = 'org::allbinary::input::motion::gesture::observer::GameMotionGestureListener'->new('org::allbinary::input::motion::gesture::observer::MotionGestureReceiveInterfaceFactory'->getInstance());
        $self->addListener();
    return $self;
}


sub process {
    my ($self, $motionEvent) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::process');
}


sub addListener {
    my ($self) = @_;
    return $self->SUPER::addListener(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addListener');
        my $motionGesturesHandler = 'org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'->getInstance();
        $motionGesturesHandler->addListenerInterface($self->{gameMotionGestureListener});
}

use java::lang::Object ();
# use android::view::MotionEvent ();
use org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler ();
use org::allbinary::input::motion::gesture::observer::GameMotionGestureListener ();
use org::allbinary::input::motion::gesture::observer::MotionGestureReceiveInterfaceFactory ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::android::input::motion::MotionEventProcessor ();

1;

