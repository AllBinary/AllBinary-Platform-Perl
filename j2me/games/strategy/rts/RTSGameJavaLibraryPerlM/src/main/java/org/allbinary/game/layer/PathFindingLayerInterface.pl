# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
package org::allbinary::game::layer::PathFindingLayerInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::waypoint::WaypointLayerInterface','org::allbinary::game::input::GameKeyEventSourceInterface','org::allbinary::game::identification::GroupInterfaceCompositeInterface','org::allbinary::game::combat::destroy::DestroyableInterface';



# throws Exception
sub getEndGeographicMapCellPositionList {
    my ($self) = @_;
    return $self->SUPER::getEndGeographicMapCellPositionList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getEndGeographicMapCellPositionList');
    die "abstract method getEndGeographicMapCellPositionList";
}


sub shouldHandleStartSameAsEnd {
    my ($self) = @_;
    return $self->SUPER::shouldHandleStartSameAsEnd(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::shouldHandleStartSameAsEnd');
    die "abstract method shouldHandleStartSameAsEnd";
}


sub getGeographicMapCellPositionArea {
    my ($self) = @_;
    return $self->SUPER::getGeographicMapCellPositionArea(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGeographicMapCellPositionArea');
    die "abstract method getGeographicMapCellPositionArea";
}


sub getHudPaintable {
    my ($self) = @_;
    return $self->SUPER::getHudPaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHudPaintable');
    die "abstract method getHudPaintable";
}


# throws Exception
sub handleCost {
    my ($self, $ownerLayer) = @_;
    return $self->SUPER::handleCost(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::handleCost');
    die "abstract method handleCost";
}


sub getParentLayer {
    my ($self) = @_;
    return $self->SUPER::getParentLayer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getParentLayer');
    die "abstract method getParentLayer";
}


sub getRTSLayer2LogHelper {
    my ($self) = @_;
    return $self->SUPER::getRTSLayer2LogHelper(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRTSLayer2LogHelper');
    die "abstract method getRTSLayer2LogHelper";
}


# throws Exception
sub setTarget {
    my ($self, $targetGameLayer) = @_;
    return $self->SUPER::setTarget(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTarget');
    die "abstract method setTarget";
}

use org::allbinary::game::combat::destroy::DestroyableInterface ();
use org::allbinary::game::identification::GroupInterfaceCompositeInterface ();
use org::allbinary::game::input::GameKeyEventSourceInterface ();
use org::allbinary::game::layer::waypoint::WaypointLayerInterface ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

