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

package org::allbinary::game::layer::waypoint::WaypointSelectedLogHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::waypoint::WaypointLogHelper';

tie our $instanceC, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::waypoint::WaypointSelectedLogHelper'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::waypoint::WaypointSelectedLogHelper::instanceC;
}


sub onWaypointEvent {
    my ($self, $associatedAdvancedRTSGameLayer, $advancedRTSGameLayer) = @_;
    return $self->SUPER::onWaypointEvent(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::onWaypointEvent');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append(" onWaypointEvent: ");
        $stringBuffer->append($advancedRTSGameLayer->getName());
        if (defined($advancedRTSGameLayer->getParentLayer())) {
            $stringBuffer->append(" With Parent: ");
            $stringBuffer->append($advancedRTSGameLayer->getParentLayer()->getName());
        }
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "onWaypointEvent");
}


sub addWaypointFromBuilding {
    my ($self, $associatedAdvancedRTSGameLayer, $advancedRTSGameLayer) = @_;
    return $self->SUPER::addWaypointFromBuilding(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::addWaypointFromBuilding');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append(" Adding Waypoint: ");
        $stringBuffer->append($advancedRTSGameLayer->getName());
        if (defined($advancedRTSGameLayer->getParentLayer())) {
            $stringBuffer->append(" With Parent: ");
            $stringBuffer->append($advancedRTSGameLayer->getParentLayer()->getName());
        }
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: onWaypointEvent");
}


sub addWaypointFromBuildingList {
    my ($self, $associatedAdvancedRTSGameLayer, $advancedRTSGameLayer, $list) = @_;
    return $self->SUPER::addWaypointFromBuildingList(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::addWaypointFromBuildingList');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append(" Waypoints: ");
        $stringBuffer->append($self->{stringUtil}->toString($list));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: onWaypointEvent");
}


sub insertWaypoint {
    my ($self, $associatedAdvancedRTSGameLayer, $index, $rtsLayer, $waypointName) = @_;
    return $self->SUPER::insertWaypoint(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))) && __PACKAGE__->can('SUPER::insertWaypoint');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($waypointName);
        $stringBuffer->append(" Insert: ");
        $stringBuffer->append($rtsLayer->getName());
        $stringBuffer->append(" for Waypoint: ");
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: insertWaypoint");
}


sub insertWaypointList {
    my ($self, $associatedAdvancedRTSGameLayer, $index, $rtsLayer, $waypointName, $list) = @_;
    return $self->SUPER::insertWaypointList(@_[1..$#_]) if (@_ != 6 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer')) || (defined($_[5]) && !UNIVERSAL::isa($_[5], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::insertWaypointList');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($waypointName);
        $stringBuffer->append(" Insert: ");
        $stringBuffer->append($rtsLayer->getName());
        $stringBuffer->append(" Waypoints: ");
        $stringBuffer->append($self->{stringUtil}->toString($list));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: insertWaypoint");
}


sub setRandomGeographicMapCellHistoryList {
    my ($self, $associatedAdvancedRTSGameLayer, $pathsList) = @_;
    return $self->SUPER::setRandomGeographicMapCellHistoryList(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setRandomGeographicMapCellHistoryList');
        my $size = $pathsList->size();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START});
        $stringBuffer->appendint($size);
        $stringBuffer->append(" -> ");
        $stringBuffer->append($self->{stringUtil}->toString($pathsList));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: setRandomGeographicMapCellHistory");
}


sub moveAwayFromBuilding {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::moveAwayFromBuilding(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::moveAwayFromBuilding');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" Trying to move away from building")), $self, "selected: moveAwayFromBuilding");
}


sub needToMove {
    my ($self, $associatedAdvancedRTSGameLayer, $unitWaypointBehavior) = @_;
    return $self->SUPER::needToMove(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::WaypointBehaviorBase'))) && __PACKAGE__->can('SUPER::needToMove');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append($unitWaypointBehavior->getMovementLogicAsString())), $self, "needToMove");
}


sub setRandomGeographicMapCellHistory {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::setRandomGeographicMapCellHistory(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::setRandomGeographicMapCellHistory');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" pathsList is null")), $self, "setRandomGeographicMapCellHistory");
}


sub setCurrentPathGeographicMapCellPosition {
    my ($self, $associatedAdvancedRTSGameLayer, $existingCurrentPathGeographicMapCellPosition, $currentPathGeographicMapCellPosition) = @_;
    return $self->SUPER::setCurrentPathGeographicMapCellPosition(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::setCurrentPathGeographicMapCellPosition');
        if (!defined($existingCurrentPathGeographicMapCellPosition)) {
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" currentPathGeographicMapCellPosition: ")->append($self->{stringUtil}->toString($currentPathGeographicMapCellPosition))), $self, "setCurrentPathGeographicMapCellPosition");
        }
}


sub setNextUnvisitedPathGeographicMapCellPosition {
    my ($self, $associatedAdvancedRTSGameLayer, $existingNextUnvisitedPathGeographicMapCellPosition, $nextUnvisitedPathGeographicMapCellPosition) = @_;
    return $self->SUPER::setNextUnvisitedPathGeographicMapCellPosition(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::setNextUnvisitedPathGeographicMapCellPosition');
        if (!java::lang::Object::jsame($existingNextUnvisitedPathGeographicMapCellPosition, $nextUnvisitedPathGeographicMapCellPosition)
            ) {
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" nextUnvisitedPathGeographicMapCellPosition: ")->append($self->{stringUtil}->toString($nextUnvisitedPathGeographicMapCellPosition))), $self, "setNextUnvisitedPathGeographicMapCellPosition");
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::layer::PathFindingLayerInterface ();
# lazy: use org::allbinary::game::layer::WaypointBehaviorBase ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::layer::waypoint::WaypointLogHelper ();

1;

