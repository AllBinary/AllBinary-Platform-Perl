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

package org::allbinary::input::motion::OnlyTouchButtonRecognizer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::motion::MotionRecognizer';


sub _init_fields {
    my ($self) = @_;
    $self->{touchButtonRecognizer} = undef unless exists $self->{touchButtonRecognizer};
    $self->{touchButtonProcessing} = 0;
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'touchButtonProcessing'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{touchButtonRecognizer} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonRecognizer'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonRecognizer'))->new();
    return $self;
}


# throws Exception
sub processStartMotionEvent {
    my ($self, $x, $y, $deviceId, $modifiers) = @_;
    return $self->SUPER::processStartMotionEvent(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::processStartMotionEvent');
        if ($self->{touchButtonRecognizer}->pressTouchButtonInput($x, $y, $deviceId)) {
            $self->{touchButtonProcessing} = 1;
        }
}


# throws Exception
sub processEndMotionEvent {
    my ($self, $x, $y, $deviceId, $modifiers) = @_;
    return $self->SUPER::processEndMotionEvent(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::processEndMotionEvent');
        if ($self->{touchButtonProcessing}) {
            $self->{touchButtonProcessing} = 0;
        }
        if ($self->{touchButtonRecognizer}->releaseTouchButtonInput($x, $y, $deviceId)) {
            return;
        }
}


# throws Exception
sub processDraggedMotionEvent {
    my ($self, $x, $y, $deviceId, $modifiers) = @_;
    return $self->SUPER::processDraggedMotionEvent(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::processDraggedMotionEvent');
        if ($self->{touchButtonProcessing}) {
            $self->{touchButtonRecognizer}->pressTouchButtonInput($x, $y, $deviceId);
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::input::motion::button::TouchButtonRecognizer ();
use org::allbinary::input::motion::MotionRecognizer ();

1;

