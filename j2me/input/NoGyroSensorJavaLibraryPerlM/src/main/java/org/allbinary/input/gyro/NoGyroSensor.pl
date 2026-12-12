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

package org::allbinary::input::gyro::NoGyroSensor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::gyro::AllBinaryOrientationSensor','org::allbinary::input::AllBinarySensorListener';



sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
    return $self;
}


# throws Exception
sub getOrientation {
    my ($self) = @_;
    return $self->SUPER::getOrientation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getOrientation');
        return ($org::allbinary::logic::math::Orientation::NONE // java::lang::Object::jstatic('org::allbinary::logic::math::Orientation', 'NONE'));
}


sub onSensorChange {
    my ($self) = @_;
    return $self->SUPER::onSensorChange(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::onSensorChange');
}

use java::lang::Object ();
use org::allbinary::input::AllBinarySensorListener ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::math::Orientation ();
use org::allbinary::input::gyro::AllBinaryOrientationSensor ();

1;

