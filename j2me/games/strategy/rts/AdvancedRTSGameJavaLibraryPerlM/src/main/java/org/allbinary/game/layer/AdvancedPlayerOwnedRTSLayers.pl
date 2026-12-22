# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::layer::AdvancedPlayerOwnedRTSLayers;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::PlayerOwnedRTSLayers';


sub _init_fields {
    my ($self) = @_;
    $self->{unitsList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{waypointsList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{buildingList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{baseList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{garrisonList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{houseList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{labList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{factoryList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub addUnit {
    my ($self, $rtsLayer) = @_;
    return $self->SUPER::addUnit(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addUnit');
        $self->{unitsList}->add($rtsLayer);
        $self->{rtsLayerList}->add($rtsLayer);
}


sub addWaypoint {
    my ($self, $rtsLayer) = @_;
    return $self->SUPER::addWaypoint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addWaypoint');
        $self->{waypointsList}->add($rtsLayer);
        $self->{rtsLayerList}->add($rtsLayer);
}


sub addBase {
    my ($self, $rtsLayer) = @_;
    return $self->SUPER::addBase(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addBase');
        $self->{baseList}->add($rtsLayer);
        $self->{buildingList}->add($rtsLayer);
        $self->{rtsLayerList}->add($rtsLayer);
}


sub addGarrison {
    my ($self, $rtsLayer) = @_;
    return $self->SUPER::addGarrison(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addGarrison');
        $self->{garrisonList}->add($rtsLayer);
        $self->{buildingList}->add($rtsLayer);
        $self->{rtsLayerList}->add($rtsLayer);
}


sub addHouse {
    my ($self, $rtsLayer) = @_;
    return $self->SUPER::addHouse(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addHouse');
        $self->{houseList}->add($rtsLayer);
        $self->{buildingList}->add($rtsLayer);
        $self->{rtsLayerList}->add($rtsLayer);
}


sub addLab {
    my ($self, $rtsLayer) = @_;
    return $self->SUPER::addLab(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addLab');
        $self->{labList}->add($rtsLayer);
        $self->{buildingList}->add($rtsLayer);
        $self->{rtsLayerList}->add($rtsLayer);
}


sub addFactory {
    my ($self, $rtsLayer) = @_;
    return $self->SUPER::addFactory(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addFactory');
        $self->{factoryList}->add($rtsLayer);
        $self->{buildingList}->add($rtsLayer);
        $self->{rtsLayerList}->add($rtsLayer);
}


sub removeUnit {
    my ($self, $gameLayer) = @_;
    return $self->SUPER::removeUnit(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::removeUnit');
        $self->{unitsList}->remove($gameLayer);
        $self->{rtsLayerList}->remove($gameLayer);
}


sub removeWaypoint {
    my ($self, $gameLayer) = @_;
    return $self->SUPER::removeWaypoint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::removeWaypoint');
        $self->{waypointsList}->remove($gameLayer);
        $self->{rtsLayerList}->remove($gameLayer);
}


sub getUnitsList {
    my ($self) = @_;
    return $self->SUPER::getUnitsList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getUnitsList');
        return $self->{unitsList};
}


sub getWaypointsList {
    my ($self) = @_;
    return $self->SUPER::getWaypointsList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWaypointsList');
        return $self->{waypointsList};
}


sub getBaseList {
    my ($self) = @_;
    return $self->SUPER::getBaseList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBaseList');
        return $self->{baseList};
}


sub getGarrisonList {
    my ($self) = @_;
    return $self->SUPER::getGarrisonList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGarrisonList');
        return $self->{garrisonList};
}


sub getHouseList {
    my ($self) = @_;
    return $self->SUPER::getHouseList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHouseList');
        return $self->{houseList};
}


sub getLabList {
    my ($self) = @_;
    return $self->SUPER::getLabList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLabList');
        return $self->{labList};
}


sub getFactoryList {
    my ($self) = @_;
    return $self->SUPER::getFactoryList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFactoryList');
        return $self->{factoryList};
}


sub getTotalBuildings {
    my ($self) = @_;
    return $self->SUPER::getTotalBuildings(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTotalBuildings');
        return (((($self->{baseList}->size() + $self->{garrisonList}->size() + $self->{houseList}->size() + $self->{labList}->size() + $self->{factoryList}->size()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub removeBuilding {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::removeBuilding(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::removeBuilding');
        $self->{buildingList}->add($layerInterface);
        if ($self->getBaseList()->remove($layerInterface)) {
            $self->{rtsLayerList}->remove($layerInterface);
        } elsif ($self->getFactoryList()->remove($layerInterface)) {
            $self->{rtsLayerList}->remove($layerInterface);
        } elsif ($self->getGarrisonList()->remove($layerInterface)) {
            $self->{rtsLayerList}->remove($layerInterface);
        } elsif ($self->getLabList()->remove($layerInterface)) {
            $self->{rtsLayerList}->remove($layerInterface);
        } elsif ($self->getHouseList()->remove($layerInterface)) {
            $self->{rtsLayerList}->remove($layerInterface);
        }
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->SUPER::toString());
        $stringBuffer->append(" Bases: ");
        $stringBuffer->appendint($self->getBaseList()->size());
        $stringBuffer->append(" Factory: ");
        $stringBuffer->appendint($self->getFactoryList()->size());
        $stringBuffer->append(" Garrison: ");
        $stringBuffer->appendint($self->getGarrisonList()->size());
        $stringBuffer->append(" Labs: ");
        $stringBuffer->appendint($self->getLabList()->size());
        $stringBuffer->append(" Houses: ");
        $stringBuffer->appendint($self->getHouseList()->size());
        $stringBuffer->append(" Waypoints: ");
        $stringBuffer->appendint($self->getWaypointsList()->size());
        $stringBuffer->append(" Units: ");
        $stringBuffer->appendint($self->getUnitsList()->size());
        return java::lang::Object::jstring($stringBuffer);
}


sub getBuildingList {
    my ($self) = @_;
    return $self->SUPER::getBuildingList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBuildingList');
        return $self->{buildingList};
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::game::layer::PlayerOwnedRTSLayers ();

1;

