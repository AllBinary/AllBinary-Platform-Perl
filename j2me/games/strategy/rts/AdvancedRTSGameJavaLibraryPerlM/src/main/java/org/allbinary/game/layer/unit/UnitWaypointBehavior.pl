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

package org::allbinary::game::layer::unit::UnitWaypointBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::WaypointBehaviorBase','org::allbinary::game::layer::waypoint::event::WaypointEventListenerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{commonSeps} = 'org::allbinary::string::CommonSeps'->getInstance();
    $self->{unitWaypointStrings} = 'org::allbinary::game::layer::unit::UnitWaypointStrings'->getInstance();
    $self->{longWeaponRange} = 0;
    $self->{sensorAction} = 'org::allbinary::game::layer::SensorActionFactory'->getInstance()->{ATTACK};
    $self->{completeTimeDelayHelper} = undef unless exists $self->{completeTimeDelayHelper};
    $self->{currentGeographicMapCellHistoryP} = undef unless exists $self->{currentGeographicMapCellHistoryP};
    $self->{lastPathGeographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
    $self->{currentPathGeographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
    $self->{FAKE_WAYPOINT_LAYER} = undef unless exists $self->{FAKE_WAYPOINT_LAYER};
    $self->{targetList} = undef unless exists $self->{targetList};
    $self->{possibleTargetList} = undef unless exists $self->{possibleTargetList};
    $self->{associatedAdvancedRTSGameLayer} = undef unless exists $self->{associatedAdvancedRTSGameLayer};
    $self->{moving} = 0;
    $self->{movingFromStopped} = 0;
    $self->{waypointPathsListP} = 'org::allbinary::util::BasicArrayListUtil'->getInstance()->getImmutableInstance();
    $self->{currentTargetDistance} = 2147483647;
    $self->{currentTargetLayerInterfaceP} = 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'->getNullInstance();
    $self->{trackingWaypoint} = 0 unless exists $self->{trackingWaypoint};
    $self->{repeatedToLong} = 'org::allbinary::time::TimeDelayHelper'->new(22000);
}


sub new {
    my ($class, $associatedAdvancedRTSGameLayer, $fakeWaypoint) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{associatedAdvancedRTSGameLayer} = $associatedAdvancedRTSGameLayer;
        $self->{completeTimeDelayHelper} = 'org::allbinary::time::TimeDelayHelper'->new(30000);
        $self->{targetList} = 'org::allbinary::util::BasicArrayListD'->new();
        $self->{possibleTargetList} = 'org::allbinary::util::BasicArrayListD'->new();
        $self->setWaypointPathsList('org::allbinary::util::BasicArrayListUtil'->getInstance()->getImmutableInstance());
        $self->{currentGeographicMapCellHistoryP} = 'org::allbinary::media::graphics::geography::map::GeographicMapCellHistory'->new();
        $self->{FAKE_WAYPOINT_LAYER} = $fakeWaypoint;
    return $self;
}


sub initRange {
    my ($self, $weaponRange) = @_;
    return $self->SUPER::initRange(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initRange');
        $self->{longWeaponRange} = int($weaponRange / 2);
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        'org::allbinary::logic::communication::log::ForcedLogUtil'->log('org::allbinary::logic::util::event::EventStrings'->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


# throws Exception
sub onWaypointEvent {
    my ($self, $event) = @_;
    return $self->SUPER::onWaypointEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSLayerEvent'))) && __PACKAGE__->can('SUPER::onWaypointEvent');
        my $advancedRTSGameLayer = $event->getRtsLayer();
        $self->{associatedAdvancedRTSGameLayer}->{waypointLogHelperP}->onWaypointEvent($self->{associatedAdvancedRTSGameLayer}, $advancedRTSGameLayer);
        if ($self->{associatedAdvancedRTSGameLayer}->isSelected()) {
            $self->addWaypointFromUser($advancedRTSGameLayer);
        } elsif ($advancedRTSGameLayer->shouldAddWaypointFromBuilding()) {
            $self->addWaypointFromBuilding($advancedRTSGameLayer);
        }
}


# throws Exception
sub addWaypointFromUser {
    my ($self, $advancedRTSGameLayer) = @_;
    return $self->SUPER::addWaypointFromUser(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AdvancedRTSGameLayer'))) && __PACKAGE__->can('SUPER::addWaypointFromUser');
}


# throws Exception
sub addWaypointFromBuilding {
    my ($self, $advancedRTSGameLayer) = @_;
    return $self->SUPER::addWaypointFromBuilding(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AdvancedRTSGameLayer'))) && __PACKAGE__->can('SUPER::addWaypointFromBuilding');
        if (java::lang::Object::jsame($advancedRTSGameLayer, 'org::allbinary::game::input::form::PrimaryWaypointHelper'->getInstance()->getWaypointLayer())
             || java::lang::Object::jsame($advancedRTSGameLayer->getParentLayer(), $self->{associatedAdvancedRTSGameLayer}->getParentLayer())
            ) {
            if (!($self->{targetList}->contains($advancedRTSGameLayer))) {
                $self->{associatedAdvancedRTSGameLayer}->{waypointLogHelperP}->addWaypointFromBuilding($self->{associatedAdvancedRTSGameLayer}, $advancedRTSGameLayer);
                if ($advancedRTSGameLayer->isDestroyed()) {
                    die ("Trying to add a dead: " . $advancedRTSGameLayer);
                }
                $self->{targetList}->add($advancedRTSGameLayer);
                $self->{associatedAdvancedRTSGameLayer}->{waypointLogHelperP}->addWaypointFromBuildingList($self->{associatedAdvancedRTSGameLayer}, $advancedRTSGameLayer, $self->{targetList});
            }
        }
}


sub isWaypointListEmptyOrOnlyTargets {
    my ($self) = @_;
    return $self->SUPER::isWaypointListEmptyOrOnlyTargets(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isWaypointListEmptyOrOnlyTargets');
        return 0;
}


# throws Exception
sub insertWaypoint {
    my ($self, $index, $rtsLayer) = @_;
    return $self->SUPER::insertWaypoint(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))) && __PACKAGE__->can('SUPER::insertWaypoint');
        if ($self->canInsertWaypoint($index, $rtsLayer)) {
            $self->{associatedAdvancedRTSGameLayer}->{waypointLogHelperP}->insertWaypoint($self->{associatedAdvancedRTSGameLayer}, $index, $rtsLayer, $self->getName());
            if ($rtsLayer->isDestroyed()) {
                die ("Trying to add a dead: " . $rtsLayer);
            }
            $self->{targetList}->addAt($index, $rtsLayer);
            $self->{associatedAdvancedRTSGameLayer}->{waypointLogHelperP}->insertWaypointList($self->{associatedAdvancedRTSGameLayer}, $index, $rtsLayer, $self->getName(), $self->{targetList});
            return 1;
        }
        return 0;
}


sub move {
    my ($self) = @_;
    return $self->SUPER::move(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::move');
        if ($self->isMoving()) {
            $self->setMovingFromStopped(0);
        } else {
            $self->setMovingFromStopped(1);
        }
        $self->setMoving(0);
}


# throws Exception
sub setRandomGeographicMapCellHistory {
    my ($self, $pathsList) = @_;
    return $self->SUPER::setRandomGeographicMapCellHistory(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setRandomGeographicMapCellHistory');
        my $size = $pathsList->size();
        $self->{associatedAdvancedRTSGameLayer}->{waypointLogHelperP}->setRandomGeographicMapCellHistoryList($self->{associatedAdvancedRTSGameLayer}, $pathsList);
        if ($size > 0) {
            my $geographicMapCellPositionBasicArrayList = 'org::allbinary::util::BasicArrayListUtil'->getInstance()->getRandom($pathsList);
            $self->setGeographicMapCellHistoryPath($geographicMapCellPositionBasicArrayList);
        }
}


# throws Exception
sub setGeographicMapCellHistoryPath {
    my ($self, $geographicMapCellPositionBasicArrayList) = @_;
    return $self->SUPER::setGeographicMapCellHistoryPath(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setGeographicMapCellHistoryPath');
        $self->{lastPathGeographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
        if ($self->{associatedAdvancedRTSGameLayer}->{showMoreCaptionStates}) {
            $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings}->{PATHING}, 'org::allbinary::graphics::color::BasicColorFactory'->getInstance()->{GREEN});
        }
        $self->{currentGeographicMapCellHistoryP}->init();
        $self->{associatedAdvancedRTSGameLayer}->init($self->{currentGeographicMapCellHistoryP}, $geographicMapCellPositionBasicArrayList);
        $self->setTrackingWaypoint(1);
        $self->getCompleteTimeDelayHelper()->setStartTimeTNT();
}


sub canInsertWaypoint {
    my ($self, $index, $rtsLayer) = @_;
    return $self->SUPER::canInsertWaypoint(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))) && __PACKAGE__->can('SUPER::canInsertWaypoint');
        if ($self->{targetList}->size() > 4) {
        } elsif ($self->{targetList}->contains($rtsLayer)) {
        } else {
            return 1;
        }
        return 0;
}


# throws Exception
sub addBuildingChase {
    my ($self, $allbinaryLayer, $cellPosition) = @_;
    return $self->SUPER::addBuildingChase(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::addBuildingChase');
}


# throws Exception
sub moveAwayFromBuilding {
    my ($self, $buildingLayer) = @_;
    return $self->SUPER::moveAwayFromBuilding(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::building::BuildingLayer'))) && __PACKAGE__->can('SUPER::moveAwayFromBuilding');
        my $geographicMapCellPosition = $self->{associatedAdvancedRTSGameLayer}->getCurrentGeographicMapCellPosition();
        my $list = $buildingLayer->{geographicMapCellPositionAreaBase}->getOccupyingGeographicMapCellPositionList();
        if ($list->contains($geographicMapCellPosition)) {
            if ($self->insertWaypoint(0, $self->{FAKE_WAYPOINT_LAYER})) {
                $self->{associatedAdvancedRTSGameLayer}->{waypointLogHelperP}->moveAwayFromBuilding($self->{associatedAdvancedRTSGameLayer});
                $self->setCurrentTargetLayerInterface($self->{FAKE_WAYPOINT_LAYER});
                my $pathsList = $buildingLayer->getMoveOutOfBuildAreaPath($geographicMapCellPosition);
                $self->{associatedAdvancedRTSGameLayer}->setClosestGeographicMapCellHistory($pathsList);
            }
        }
}


sub needToMove {
    my ($self) = @_;
    return $self->SUPER::needToMove(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::needToMove');
        $self->{associatedAdvancedRTSGameLayer}->{waypointLogHelperP}->needToMove($self->{associatedAdvancedRTSGameLayer}, $self);
        if ($self->isTrackingWaypoint() || java::lang::Object::jsame($self->{sensorAction}, 'org::allbinary::game::layer::SensorActionFactory'->getInstance()->{EVADE})
             || (!java::lang::Object::jsame($self->{currentTargetLayerInterfaceP}, 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'->getNullInstance())
             && $self->getCurrentTargetDistance() >= $self->{longWeaponRange} + $self->{currentTargetLayerInterfaceP}->getHalfHeight())) {
            $self->{repeatedToLong}->setStartTimeTNT();
            return 1;
        }
        if ($self->{repeatedToLong}->isTimeTNT()) {
            my $message = "Repeating too long: " . $self->getMovementLogicAsString();
            'org::allbinary::logic::communication::log::ForcedLogUtil'->log($message, $self->{associatedAdvancedRTSGameLayer});
        }
        return 0;
}


sub getMovementLogicAsString {
    my ($self) = @_;
    return $self->SUPER::getMovementLogicAsString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMovementLogicAsString');
        my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
        $stringBuffer->append("isTrackingWaypoint: ");
        $stringBuffer->appendboolean($self->isTrackingWaypoint());
        $stringBuffer->append(" sensorAction: ");
        $stringBuffer->append($self->{sensorAction}->{name});
        $stringBuffer->append(" getCurrentTargetLayerInterface: ");
        $stringBuffer->append('org::allbinary::logic::string::StringUtil'->getInstance()->toString($self->{currentTargetLayerInterfaceP}));
        if (!java::lang::Object::jsame($self->{currentTargetLayerInterfaceP}, 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'->getNullInstance())
            ) {
            $stringBuffer->append(" Target Range: ");
            $stringBuffer->appendint($self->getCurrentTargetDistance());
            $stringBuffer->append(" >= ");
            $stringBuffer->appendint(int($self->{longWeaponRange} + $self->{currentTargetLayerInterfaceP}->getHalfHeight()));
        }
        return java::lang::Object::jstring($stringBuffer);
}


sub isMovingFromStopped {
    my ($self) = @_;
    return $self->SUPER::isMovingFromStopped(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isMovingFromStopped');
        return $self->{movingFromStopped};
}


sub setMovingFromStopped {
    my ($self, $movingFromStopped) = @_;
    return $self->SUPER::setMovingFromStopped(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMovingFromStopped');
        $self->{movingFromStopped} = $movingFromStopped;
}


sub setWaypointPathsList {
    my ($self, $waypointPathsList) = @_;
    return $self->SUPER::setWaypointPathsList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setWaypointPathsList');
        $self->{waypointPathsListP} = $waypointPathsList;
}


sub getWaypointPathsList {
    my ($self) = @_;
    return $self->SUPER::getWaypointPathsList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWaypointPathsList');
        return $self->{waypointPathsListP};
}


sub isMoving {
    my ($self) = @_;
    return $self->SUPER::isMoving(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isMoving');
        return $self->{moving};
}


sub setMoving {
    my ($self, $moving) = @_;
    return $self->SUPER::setMoving(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMoving');
        $self->{moving} = $moving;
}


sub isTrackingWaypoint {
    my ($self) = @_;
    return $self->SUPER::isTrackingWaypoint(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isTrackingWaypoint');
        return $self->{trackingWaypoint};
}


sub getPossibleTargetList {
    my ($self) = @_;
    return $self->SUPER::getPossibleTargetList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPossibleTargetList');
        return $self->{possibleTargetList};
}


sub setLastPathGeographicMapCellPosition {
    my ($self, $lastPathGeographicMapCellPosition) = @_;
    return $self->SUPER::setLastPathGeographicMapCellPosition(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::setLastPathGeographicMapCellPosition');
        $self->{lastPathGeographicMapCellPosition} = $lastPathGeographicMapCellPosition;
}


sub getLastPathGeographicMapCellPosition {
    my ($self) = @_;
    return $self->SUPER::getLastPathGeographicMapCellPosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLastPathGeographicMapCellPosition');
        return $self->{lastPathGeographicMapCellPosition};
}


sub setCurrentPathGeographicMapCellPosition {
    my ($self, $currentPathGeographicMapCellPosition) = @_;
    return $self->SUPER::setCurrentPathGeographicMapCellPosition(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::setCurrentPathGeographicMapCellPosition');
        $self->{currentPathGeographicMapCellPosition} = $currentPathGeographicMapCellPosition;
}


sub getCurrentPathGeographicMapCellPosition {
    my ($self) = @_;
    return $self->SUPER::getCurrentPathGeographicMapCellPosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentPathGeographicMapCellPosition');
        return $self->{currentPathGeographicMapCellPosition};
}


sub setSensorAction {
    my ($self, $sensorAction) = @_;
    return $self->SUPER::setSensorAction(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::SensorAction'))) && __PACKAGE__->can('SUPER::setSensorAction');
        $self->{sensorAction} = $sensorAction;
}


sub getSensorAction {
    my ($self) = @_;
    return $self->SUPER::getSensorAction(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSensorAction');
        return $self->{sensorAction};
}


sub setCurrentTargetLayerInterface {
    my ($self, $currentTargetLayerInterface) = @_;
    return $self->SUPER::setCurrentTargetLayerInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))) && __PACKAGE__->can('SUPER::setCurrentTargetLayerInterface');
        $self->{currentTargetLayerInterfaceP} = $currentTargetLayerInterface;
}


sub getCurrentTargetLayerInterface {
    my ($self) = @_;
    return $self->SUPER::getCurrentTargetLayerInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentTargetLayerInterface');
        return $self->{currentTargetLayerInterfaceP};
}


sub setCurrentTargetDistance {
    my ($self, $currentTargetDistance) = @_;
    return $self->SUPER::setCurrentTargetDistance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCurrentTargetDistance');
        $self->{currentTargetDistance} = $currentTargetDistance;
}


sub getCurrentTargetDistance {
    my ($self) = @_;
    return $self->SUPER::getCurrentTargetDistance(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentTargetDistance');
        return unpack('l', pack('L', ($self->{currentTargetDistance}) & 0xffffffff));
}


sub getCompleteTimeDelayHelper {
    my ($self) = @_;
    return $self->SUPER::getCompleteTimeDelayHelper(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCompleteTimeDelayHelper');
        return $self->{completeTimeDelayHelper};
}


sub getCurrentGeographicMapCellHistory {
    my ($self) = @_;
    return $self->SUPER::getCurrentGeographicMapCellHistory(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentGeographicMapCellHistory');
        return $self->{currentGeographicMapCellHistoryP};
}


sub setTrackingWaypoint {
    my ($self, $trackingWaypoint) = @_;
    return $self->SUPER::setTrackingWaypoint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTrackingWaypoint');
        $self->{trackingWaypoint} = $trackingWaypoint;
}

use java::lang::Object ();
use org::allbinary::game::input::form::PrimaryWaypointHelper ();
use org::allbinary::game::layer::AdvancedRTSGameLayer ();
use org::allbinary::game::layer::RTSLayerEvent ();
use org::allbinary::game::layer::SensorAction ();
use org::allbinary::game::layer::SensorActionFactory ();
use org::allbinary::game::layer::WaypointBehaviorBase ();
use org::allbinary::game::layer::building::BuildingLayer ();
use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
use org::allbinary::game::layer::waypoint::event::WaypointEventListenerInterface ();
use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::logic::communication::log::ForcedLogUtil ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::logic::util::event::EventStrings ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellHistory ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();
use org::allbinary::string::CommonSeps ();
use org::allbinary::time::TimeDelayHelper ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::util::BasicArrayListUtil ();
use org::allbinary::game::layer::unit::UnitWaypointStrings ();

1;

