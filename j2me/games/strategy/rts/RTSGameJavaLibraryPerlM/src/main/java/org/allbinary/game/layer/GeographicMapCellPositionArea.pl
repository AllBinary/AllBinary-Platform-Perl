# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

package org::allbinary::game::layer::GeographicMapCellPositionArea;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::GeographicMapCellPositionAreaBase';


sub _init_fields {
    my ($self) = @_;
    $self->{cellPositionsUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::CellPositionsUtil'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::CellPositionsUtil'))->getInstance();
    $self->{layerCoveringCellPositionsUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil'} // java::lang::Object::jload('org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil'))->getInstance();
    $self->{reusableOccupyingGeographicMapCellPositionList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(4);
    $self->{reusableSurroundingGeographicMapCellPositionList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(12);
    $self->{surroundingCircularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(0);
    $self->{layerInterface} = undef unless exists $self->{layerInterface};
    $self->{LIST} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance();
    $self->{occupyingGeographicMapCellPositionList} = $self->{LIST};
    $self->{surroundingGeographicMapCellPositionList} = $self->{LIST};
}


sub new {
    my ($class, $layerInterface) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{layerInterface} = $layerInterface;
    return $self;
}


# throws Exception
sub update {
    my ($self, $geographicMapInterface) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap'))) && __PACKAGE__->can('SUPER::update');
        $self->{occupyingGeographicMapCellPositionList} = $self->{layerCoveringCellPositionsUtil}->getAllXY($geographicMapInterface, $self->{layerInterface}, $self->{layerInterface}->getXP(), $self->{layerInterface}->getYP(), $self->{reusableOccupyingGeographicMapCellPositionList});
        $self->{surroundingGeographicMapCellPositionList} = $self->{cellPositionsUtil}->getAllSurrounding($geographicMapInterface, $self->{occupyingGeographicMapCellPositionList}, $self->{reusableSurroundingGeographicMapCellPositionList});
        $self->{surroundingCircularIndexUtil}->setSize($self->{surroundingGeographicMapCellPositionList}->size());
}


sub getOccupyingGeographicMapCellPositionList {
    my ($self) = @_;
    return $self->SUPER::getOccupyingGeographicMapCellPositionList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getOccupyingGeographicMapCellPositionList');
        return $self->{occupyingGeographicMapCellPositionList};
}


sub getSurroundingGeographicMapCellPositionList {
    my ($self) = @_;
    return $self->SUPER::getSurroundingGeographicMapCellPositionList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSurroundingGeographicMapCellPositionList');
        return $self->{surroundingGeographicMapCellPositionList};
}


sub getNextSurroundingGeographicMapCellPosition {
    my ($self) = @_;
    return $self->SUPER::getNextSurroundingGeographicMapCellPosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getNextSurroundingGeographicMapCellPosition');
        my $geographicMapCellPosition = $self->{surroundingGeographicMapCellPositionList}->get($self->{surroundingCircularIndexUtil}->getIndex());
        $self->{surroundingCircularIndexUtil}->next();
        return $geographicMapCellPosition;
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::CircularIndexUtil ();
# lazy: use org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::CellPositionsUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::util::BasicArrayListS ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
use org::allbinary::game::layer::GeographicMapCellPositionAreaBase ();

1;

