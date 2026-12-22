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

# Java interface
package org::allbinary::game::layer::VehicleLayerInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::layer::LayerInterface','org::allbinary::game::layer::VehiclePropertiesCompositeInterface';



sub getGameKeyEventList {
    my ($self) = @_;
    return $self->SUPER::getGameKeyEventList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGameKeyEventList');
    die "abstract method getGameKeyEventList";
}


sub getSpeedBasicDecimal {
    my ($self) = @_;
    return $self->SUPER::getSpeedBasicDecimal(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpeedBasicDecimal');
    die "abstract method getSpeedBasicDecimal";
}


sub isReadyForExplosion {
    my ($self) = @_;
    return $self->SUPER::isReadyForExplosion(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isReadyForExplosion');
    die "abstract method isReadyForExplosion";
}


sub getRotationAnimationInterface {
    my ($self) = @_;
    return $self->SUPER::getRotationAnimationInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRotationAnimationInterface');
    die "abstract method getRotationAnimationInterface";
}


sub setRotationAnimationInterface {
    my ($self, $animationInterface) = @_;
    return $self->SUPER::setRotationAnimationInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::animation::RotationAnimation'))) && __PACKAGE__->can('SUPER::setRotationAnimationInterface');
    die "abstract method setRotationAnimationInterface";
}


sub isDestroyed {
    my ($self) = @_;
    return $self->SUPER::isDestroyed(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isDestroyed');
    die "abstract method isDestroyed";
}


sub isFinish {
    my ($self) = @_;
    return $self->SUPER::isFinish(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isFinish');
    die "abstract method isFinish";
}


sub getFinalPosition {
    my ($self) = @_;
    return $self->SUPER::getFinalPosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFinalPosition');
    die "abstract method getFinalPosition";
}


# throws Exception
sub handleFinish {
    my ($self) = @_;
    return $self->SUPER::handleFinish(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::handleFinish');
    die "abstract method handleFinish";
}


sub getGeographicMapCellPositionTracking {
    my ($self) = @_;
    return $self->SUPER::getGeographicMapCellPositionTracking(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGeographicMapCellPositionTracking');
    die "abstract method getGeographicMapCellPositionTracking";
}


sub getGeographicMapCellHistoryArray {
    my ($self) = @_;
    return $self->SUPER::getGeographicMapCellHistoryArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGeographicMapCellHistoryArray');
    die "abstract method getGeographicMapCellHistoryArray";
}


sub setGeographicMapCellHistoryArray {
    my ($self, $geographicMapCellHistory) = @_;
    return $self->SUPER::setGeographicMapCellHistoryArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setGeographicMapCellHistoryArray');
    die "abstract method setGeographicMapCellHistoryArray";
}

# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::animation::RotationAnimation ();
use org::allbinary::layer::LayerInterface ();
# lazy: use org::allbinary::logic::math::BasicDecimal ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellHistory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPositionTracking ();
use org::allbinary::game::layer::VehiclePropertiesCompositeInterface ();

1;

