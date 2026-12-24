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

package org::allbinary::input::motion::gesture::observer::MotionGestureEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::AllBinaryEventObject';

our $PREVIOUS = " Previous: ";
our $HASHCODE = " hashcode: ";

sub _init_fields {
    my ($self) = @_;
    $self->{motionGesture} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance()->{NO_MOTION};
    $self->{id} = 0 unless exists $self->{id};
    $self->{previousPoint} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO};
    $self->{currentPoint} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO};
    $self->{commonLabels} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance();
}


sub new {
    my ($class, $source, $id, $motionGesture) = @_;
    @{$java::lang::Object::jpre{$class}}{'id'} = (0); my $self = $class->SUPER::new($source);
    _init_fields($self);
        # super(...) made $self above
        $self->{id} = $id;
        $self->setMotionGesture($motionGesture);
    return $self;
}


sub getMotionGesture {
    my ($self) = @_;
    return $self->SUPER::getMotionGesture(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMotionGesture');
        return $self->{motionGesture};
}


sub setMotionGesture {
    my ($self, $motionGesture) = @_;
    return $self->SUPER::setMotionGesture(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) && __PACKAGE__->can('SUPER::setMotionGesture');
        $self->{motionGesture} = $motionGesture;
}


sub getPreviousPoint {
    my ($self) = @_;
    return $self->SUPER::getPreviousPoint(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPreviousPoint');
        return $self->{previousPoint};
}


sub setPreviousPoint {
    my ($self, $previousPoint) = @_;
    return $self->SUPER::setPreviousPoint(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::GPoint'))) && __PACKAGE__->can('SUPER::setPreviousPoint');
        $self->{previousPoint} = $previousPoint;
}


sub getCurrentPoint {
    my ($self) = @_;
    return $self->SUPER::getCurrentPoint(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentPoint');
        return $self->{currentPoint};
}


sub setCurrentPoint {
    my ($self, $currentPoint) = @_;
    return $self->SUPER::setCurrentPoint(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::GPoint'))) && __PACKAGE__->can('SUPER::setCurrentPoint');
        $self->{currentPoint} = $currentPoint;
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        $stringBuffer->append($stringUtil->toString($self->{motionGesture}));
        $stringBuffer->append($self->{commonLabels}->{CURRENT});
        $stringBuffer->append($stringUtil->toString($self->{currentPoint}));
        $stringBuffer->append($org::allbinary::input::motion::gesture::observer::MotionGestureEvent::PREVIOUS);
        $stringBuffer->append($stringUtil->toString($self->{previousPoint}));
        $stringBuffer->append($org::allbinary::input::motion::gesture::observer::MotionGestureEvent::HASHCODE);
        $stringBuffer->appendint(($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->hashCode($self));
        return java::lang::Object::jstring($stringBuffer);
}


sub getId {
    my ($self) = @_;
    return $self->SUPER::getId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getId');
        return $self->{id};
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::string::CommonLabels ();

1;

