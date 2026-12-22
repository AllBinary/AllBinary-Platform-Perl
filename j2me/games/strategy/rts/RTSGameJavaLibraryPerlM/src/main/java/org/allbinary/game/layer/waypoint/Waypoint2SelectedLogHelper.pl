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

package org::allbinary::game::layer::waypoint::Waypoint2SelectedLogHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::waypoint::Waypoint2LogHelper';

tie our $instanceC, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::waypoint::Waypoint2SelectedLogHelper'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{positionStrings} = ($java::lang::Object::jloaded{'org::allbinary::math::PositionStrings'} // java::lang::Object::jload('org::allbinary::math::PositionStrings'))->getInstance();
    $self->{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
    $self->{ENEMY_POSSIBLE_TARGET} = " Enemy Possible Target: ";
    $self->{CLOSE_RANGE} = "closeRange: ";
    $self->{SENSOR_RANGE} = " sensorRange: ";
    $self->{ONLY_TARGETS} = " Only Targets: ";
    $self->{SHORTER_THAN_CURRENT_TARGET_DISTANCE} = " isShorterThanCurrentTargetDistance: ";
    $self->{CURRENT_TARGET_DESTROYED} = " isCurrentTargetDestroyed: ";
    $self->{CURRENT_TARGET_NOT_AVAILABLE} = " isCurrentTargetNotAvailable: ";
    $self->{PROCESS_POSSIBLE_TARGET} = "selected: processPossibleTarget1";
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::waypoint::Waypoint2SelectedLogHelper::instanceC;
}


sub initRange {
    my ($self, $associatedAdvancedRTSGameLayer, $closeRange, $sensorRange) = @_;
    return $self->SUPER::initRange(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::initRange');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append($self->{CLOSE_RANGE});
        $stringBuffer->appendint($closeRange);
        $stringBuffer->append($self->{SENSOR_RANGE});
        $stringBuffer->appendint($sensorRange);
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: initRange");
}


sub processPossibleTarget {
    my ($self, $associatedAdvancedRTSGameLayer, $waypointBehaviorBase, $layerInterface, $anotherTargetDistance, $isShorterThanCurrentTargetDistance, $isCurrentTargetDestroyed) = @_;
    return $self->SUPER::processPossibleTarget(@_[1..$#_]) if (@_ != 7 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::WaypointBehaviorBase')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::processPossibleTarget');
        if ($waypointBehaviorBase->isWaypointListEmptyOrOnlyTargets() && $waypointBehaviorBase->isInSensorRange($layerInterface, $anotherTargetDistance)) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
            $stringBuffer->append($self->{ONLY_TARGETS});
            $stringBuffer->appendboolean($waypointBehaviorBase->isWaypointListEmptyOrOnlyTargets());
            $stringBuffer->append($self->{SHORTER_THAN_CURRENT_TARGET_DISTANCE});
            $stringBuffer->appendboolean($isShorterThanCurrentTargetDistance);
            $stringBuffer->append($self->{CURRENT_TARGET_DESTROYED});
            $stringBuffer->appendboolean($isCurrentTargetDestroyed);
            $stringBuffer->append($self->{CURRENT_TARGET_NOT_AVAILABLE});
            $stringBuffer->appendboolean((!defined($waypointBehaviorBase->getCurrentTargetLayerInterface())));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{PROCESS_POSSIBLE_TARGET});
        }
}


sub processSetTarget {
    my ($self, $associatedAdvancedRTSGameLayer, $waypointBehaviorBase, $layerInterface, $anotherTargetDistance) = @_;
    return $self->SUPER::processSetTarget(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::WaypointBehaviorBase')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::processSetTarget');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($waypointBehaviorBase->getCurrentTargetingStateString());
        $stringBuffer->append($self->{ENEMY_POSSIBLE_TARGET});
        $stringBuffer->append($layerInterface->getName());
        $stringBuffer->append(" anotherTargetDistance: ");
        $stringBuffer->appendint($anotherTargetDistance);
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: processPossibleTarget2");
}


sub processPossibleTargetCloser {
    my ($self, $associatedAdvancedRTSGameLayer, $waypointBehaviorBase, $layerInterface, $anotherTargetDistance) = @_;
    return $self->SUPER::processPossibleTargetCloser(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::WaypointBehaviorBase')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::processPossibleTargetCloser');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($waypointBehaviorBase->getCurrentTargetingStateString());
        $stringBuffer->append($self->{ENEMY_POSSIBLE_TARGET});
        $stringBuffer->append($layerInterface->getName());
        $stringBuffer->append(" anotherTargetDistance: ");
        $stringBuffer->appendint($anotherTargetDistance);
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: processPossibleTarget3");
}


sub setTarget {
    my ($self, $associatedAdvancedRTSGameLayer, $waypointBehaviorBase, $layerInterface, $anotherTargetDistance) = @_;
    return $self->SUPER::setTarget(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::WaypointBehaviorBase')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::setTarget');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($waypointBehaviorBase->getName());
        $stringBuffer->append(" targeting: ");
        $stringBuffer->append($layerInterface->getName());
        $stringBuffer->append(" at: ");
        $stringBuffer->appendint($anotherTargetDistance);
        $stringBuffer->append(" instead of: ");
        $stringBuffer->append($waypointBehaviorBase->getCurrentTargetingStateString());
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: setTarget");
}


sub setTargetPath {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::setTargetPath(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::setTargetPath');
        $self->{logUtil}->putF("Target Destroyed", $self, "selected: setTargetPath");
}


sub setTargetPathIgnoreNewPath {
    my ($self, $associatedAdvancedRTSGameLayer, $waypointBehaviorBase) = @_;
    return $self->SUPER::setTargetPathIgnoreNewPath(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::WaypointBehaviorBase'))) && __PACKAGE__->can('SUPER::setTargetPathIgnoreNewPath');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append(" Set Path To Target: ");
        $stringBuffer->append($waypointBehaviorBase->getCurrentTargetLayerInterface()->getName());
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($self->{stringUtil}->toString($waypointBehaviorBase->getCurrentTargetLayerInterface()));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: setTargetPath");
}


sub processWaypoint {
    my ($self, $associatedAdvancedRTSGameLayer, $waypointBehaviorBase, $targetLayer, $size) = @_;
    return $self->SUPER::processWaypoint(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::WaypointBehaviorBase')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::processWaypoint');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append(" Size: ");
        $stringBuffer->appendint($size);
        $stringBuffer->append(" Waypoint: ");
        $stringBuffer->append($targetLayer->getName());
        $stringBuffer->append(" Target: ");
        $stringBuffer->append($self->{stringUtil}->toString($waypointBehaviorBase->getCurrentTargetLayerInterface()));
        $stringBuffer->append(" isTrackingWaypoint: ");
        $stringBuffer->appendboolean($waypointBehaviorBase->isTrackingWaypoint());
        $stringBuffer->append(" WaypointOverridesAttacking: ");
        $stringBuffer->appendboolean($waypointBehaviorBase->isWaypointOverridesAttacking());
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: processWaypoint");
}


sub processWaypointTracked {
    my ($self, $associatedAdvancedRTSGameLayer, $waypointBehaviorBase) = @_;
    return $self->SUPER::processWaypointTracked(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::WaypointBehaviorBase'))) && __PACKAGE__->can('SUPER::processWaypointTracked');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append(" currentPathGeographicMapCellPosition: ");
        $stringBuffer->append($self->{stringUtil}->toString($waypointBehaviorBase->getCurrentPathGeographicMapCellPosition()));
        $stringBuffer->append(" nextUnvisitedPathGeographicMapCellPosition: ");
        $stringBuffer->append($self->{stringUtil}->toString($waypointBehaviorBase->getNextUnvisitedPathGeographicMapCellPosition()));
        $stringBuffer->append(" Tracked: ");
        $stringBuffer->append($self->{stringUtil}->toString($waypointBehaviorBase->getCurrentGeographicMapCellHistory()->getTracked()));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: processWaypoint");
}


sub processWaypointTrackedVisit {
    my ($self, $associatedAdvancedRTSGameLayer, $geographicMapCellPosition) = @_;
    return $self->SUPER::processWaypointTrackedVisit(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::processWaypointTrackedVisit');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append(" Visited: ");
        $stringBuffer->append($self->{stringUtil}->toString($geographicMapCellPosition));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: processWaypoint");
}


sub processWaypointTrackedWithoutProgress {
    my ($self, $associatedAdvancedRTSGameLayer, $reason) = @_;
    return $self->SUPER::processWaypointTrackedWithoutProgress(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::processWaypointTrackedWithoutProgress');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append($reason)), $self, "turnTo");
}


sub wander {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::wander(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::wander');
        $self->{logUtil}->putF($associatedAdvancedRTSGameLayer->getName(), $self, "wander");
}


sub targetDestroyed {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::targetDestroyed(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::targetDestroyed');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" Target Destroyed")), $self, "selected: processTargeting");
}


sub processTargeting {
    my ($self, $associatedAdvancedRTSGameLayer, $dx, $dy) = @_;
    return $self->SUPER::processTargeting(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::processTargeting');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($self->{positionStrings}->{DX_LABEL});
        $stringBuffer->appendint($dx);
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($self->{positionStrings}->{DY_LABEL});
        $stringBuffer->appendint($dy);
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: processTargeting");
}


sub processTargetingNonWayPoint {
    my ($self, $associatedAdvancedRTSGameLayer, $dx, $dy) = @_;
    return $self->SUPER::processTargetingNonWayPoint(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::processTargetingNonWayPoint');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append(" Targeting Non Waypoint ");
        $stringBuffer->append($self->{positionStrings}->{DX_LABEL});
        $stringBuffer->appendint($dx);
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($self->{positionStrings}->{DY_LABEL});
        $stringBuffer->appendint($dy);
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: processTargeting");
}


sub removeWaypoint {
    my ($self, $associatedAdvancedRTSGameLayer, $unitWaypointBehavior2, $waypointLayer, $reason) = @_;
    return $self->SUPER::removeWaypoint(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::WaypointBehaviorBase')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::removeWaypoint');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($unitWaypointBehavior2->getName());
        $stringBuffer->append(" remove: ");
        $stringBuffer->append($waypointLayer->getName());
        $stringBuffer->append(" because: ");
        $stringBuffer->append($reason);
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: removeWaypoint");
}


sub removeWaypointList {
    my ($self, $associatedAdvancedRTSGameLayer, $unitWaypointBehavior2, $list) = @_;
    return $self->SUPER::removeWaypointList(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::WaypointBehaviorBase')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::removeWaypointList');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($unitWaypointBehavior2->getName());
        $stringBuffer->append(" Waypoints: ");
        $stringBuffer->append($self->{stringUtil}->toString($list));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: removeWaypoint");
}


sub removeWaypointClear {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::removeWaypointClear(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::removeWaypointClear');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" Clearing removed waypoint")), $self, "selected: removeWaypoint");
}


sub clearTarget {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::clearTarget(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::clearTarget');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" Cleared Target")), $self, "selected: clearTarget");
}


sub addWaypointFromUser {
    my ($self, $associatedAdvancedRTSGameLayer, $advancedRTSGameLayer) = @_;
    return $self->SUPER::addWaypointFromUser(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::addWaypointFromUser');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($associatedAdvancedRTSGameLayer->getName());
        $stringBuffer->append(" Adding Waypoint to Selected: ");
        $stringBuffer->append($advancedRTSGameLayer->getName());
        if (defined($advancedRTSGameLayer->getParentLayer())) {
            $stringBuffer->append(" With Parent: ");
            $stringBuffer->append($advancedRTSGameLayer->getParentLayer()->getName());
        }
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selected: onWaypointEvent");
}


sub targetMovedSoRetarget {
    my ($self, $associatedAdvancedRTSGameLayer) = @_;
    return $self->SUPER::targetMovedSoRetarget(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::targetMovedSoRetarget');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($associatedAdvancedRTSGameLayer->getName())->append(" - target moved so retargeting")), $self, "turnTo");
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::layer::PathFindingLayerInterface ();
# lazy: use org::allbinary::game::layer::WaypointBehaviorBase ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::math::PositionStrings ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::layer::waypoint::Waypoint2LogHelper ();

1;

