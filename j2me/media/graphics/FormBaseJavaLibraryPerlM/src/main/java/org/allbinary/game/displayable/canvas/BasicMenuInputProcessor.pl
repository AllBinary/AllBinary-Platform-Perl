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

package org::allbinary::game::displayable::canvas::BasicMenuInputProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::PlayerGameInput','org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener';


sub _init_fields {
    my ($self) = @_;
    $self->{motionGestureEventList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{canvas} = ($javax::microedition::lcdui::NullCanvas::NULL_CANVAS // java::lang::Object::jstatic('javax::microedition::lcdui::NullCanvas', 'NULL_CANVAS'));
}


sub new {
    my ($class, $gameKeyEventList, $playerInputId, $gameCanvas) = @_;
    my $self = $class->SUPER::new($gameKeyEventList, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new(), $playerInputId);
    _init_fields($self);
        # super(...) made $self above
        $self->{canvas} = $gameCanvas;
    return $self;
}


sub onMotionGestureEvent {
    my ($self, $motionGestureEvent) = @_;
    return $self->SUPER::onMotionGestureEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent'))) && __PACKAGE__->can('SUPER::onMotionGestureEvent');
        $self->{motionGestureEventList}->add($motionGestureEvent);
}


sub onScrolledMotionGestureEvent {
    my ($self, $motionGestureEvent) = @_;
    return $self->SUPER::onScrolledMotionGestureEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent'))) && __PACKAGE__->can('SUPER::onScrolledMotionGestureEvent');
}


sub setCanvas {
    my ($self, $canvas) = @_;
    return $self->SUPER::setCanvas(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::displayable::MyCanvas'))) && __PACKAGE__->can('SUPER::setCanvas');
        $self->{canvas} = $canvas;
}


sub getCanvas {
    my ($self) = @_;
    return $self->SUPER::getCanvas(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCanvas');
        return $self->{canvas};
}


# throws Exception
sub processInputList {
    my ($self) = @_;
    return $self->SUPER::processInputList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processInputList');
        return unpack('l', pack('L', (-1) & 0xffffffff));
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Canvas ();
use javax::microedition::lcdui::NullCanvas ();
use org::allbinary::game::input::PlayerGameInput ();
# lazy: use org::allbinary::graphics::displayable::MyCanvas ();
use org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

