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

package org::allbinary::input::gyro::AllBinaryOrientationSensor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::AllBinarySensor';

tie our $NULL_ALLBINARY_ORIENTATION_SENSOR, 'java::lang::LazyStatic', sub { 'org::allbinary::input::gyro::AllBinaryOrientationSensor'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{sensorDataFloatArray} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveFloatUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveFloatUtil'))->getArrayInstance();
    $self->{listener} = ($java::lang::Object::jloaded{'org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener'} // java::lang::Object::jload('org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener'))->getInstance();
}


sub setCompleteMotionGestureInputEventListener {
    my ($self, $completeMotionGestureInputEventListenerInterface) = @_;
    return $self->SUPER::setCompleteMotionGestureInputEventListener(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::CompleteMotionGestureInputEventListenerInterface'))) && __PACKAGE__->can('SUPER::setCompleteMotionGestureInputEventListener');
        $self->{listener} = $completeMotionGestureInputEventListenerInterface;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


# throws Exception
sub getOrientation {
    my ($self) = @_;
    return $self->SUPER::getOrientation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getOrientation');
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::input::CompleteMotionGestureInputEventListenerInterface ();
# lazy: use org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener ();
use org::allbinary::input::AllBinarySensor ();
# lazy: use org::allbinary::logic::math::Orientation ();
# lazy: use org::allbinary::logic::math::PrimitiveFloatUtil ();

1;

