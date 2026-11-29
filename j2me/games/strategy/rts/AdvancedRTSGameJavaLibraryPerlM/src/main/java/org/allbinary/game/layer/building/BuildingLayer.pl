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

package org::allbinary::game::layer::building::BuildingLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::AdvancedRTSGameLayer','org::allbinary::animation::RotationAnimationInterfaceCompositeInterface','org::allbinary::game::tracking::TrackingEventListenerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{buildingLevelCost} = 0 unless exists $self->{buildingLevelCost};
    $self->{productivity} = 0 unless exists $self->{productivity};
    $self->{efficiency} = undef unless exists $self->{efficiency};
    $self->{efficiencyPerLevel} = undef unless exists $self->{efficiencyPerLevel};
    $self->{trackingEvent} = undef unless exists $self->{trackingEvent};
    $self->{damageFloaters} = undef unless exists $self->{damageFloaters};
    $self->{damageFloatersPaintableInterface} = undef unless exists $self->{damageFloatersPaintableInterface};
    $self->{healthBar} = undef unless exists $self->{healthBar};
    $self->{pathsHashtable} = undef unless exists $self->{pathsHashtable};
    $self->{local} = 0 unless exists $self->{local};
    $self->{timeDelayHelper} = 'org::allbinary::time::TimeDelayHelper'->new(3000);
}


# throws Exception
sub createSimulated {
    my ($class) = @_;
        my $nullAnimationInterfaceFactoryInterface = 'org::allbinary::animation::NullAnimationFactory'->getFactoryInstance();
        my $nullIndexedAnimationInterfaceFactoryInterface = 'org::allbinary::animation::NullIndexedAnimationFactory'->getFactoryInstance();
        return 'org::allbinary::game::layer::building::BuildingLayer'->new(($org::allbinary::game::multiplayer::layer::RemoteInfo::REMOTE_INFO // java::lang::Object::jstatic('org::allbinary::game::multiplayer::layer::RemoteInfo', 'REMOTE_INFO')), 'org::allbinary::game::layer::building::SimulatedBuildingPropertiesFactory'->getInstance(), 'org::allbinary::game::layer::AdvancedRTSProperties'->createPropertiesSimulated(), 'org::allbinary::game::identification::GroupFactory'->getInstance()->{NULL_GROUP_ARRAY}, 'org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING}, 'org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING}, ($org::allbinary::game::health::Health::NULL_HEALTH // java::lang::Object::jstatic('org::allbinary::game::health::Health', 'NULL_HEALTH')), 'org::allbinary::game::input::form::NullRTSFormInputFactory'->getInstance(), $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, 'org::allbinary::animation::NullIndexedAnimationFactory'->getFactoryInstance(), ($org::allbinary::graphics::RectangleFactory::SINGLETON // java::lang::Object::jstatic('org::allbinary::graphics::RectangleFactory', 'SINGLETON')), 0, 0);
}


sub new {
    my ($class, $remoteInfo, $buildingPropertiesFactory, $advancedRTSProperties, $groupInterface, $rootName, $name, $healthInterface, $rtsFormInput, $animationInterfaceFactoryInterface, $emptyAnimationInterfaceFactoryInterface, $baseAnimationInterfaceFactoryInterface, $buildAnimationInterfaceFactoryInterface, $verticleBuildAnimationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y) = @_;
    my $self = $class->SUPER::new($remoteInfo, ($org::allbinary::game::layer::NullPathFindingLayer::NULL_PATH_FINDING_LAYER // java::lang::Object::jstatic('org::allbinary::game::layer::NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')), $advancedRTSProperties, $groupInterface, $rootName, $name, $healthInterface, $rtsFormInput, $animationInterfaceFactoryInterface, $emptyAnimationInterfaceFactoryInterface, $baseAnimationInterfaceFactoryInterface, $buildAnimationInterfaceFactoryInterface, $verticleBuildAnimationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y, 'org::allbinary::game::view::TileLayerPositionIntoViewPosition'->new());
    _init_fields($self);
        # super(...) made $self above
        $self->setCollidableInferface('org::allbinary::game::layer::CollidableRTSBehavior'->new(1));
        $self->getWaypointBehavior()->setWaypoint('org::allbinary::game::layer::waypoint::Waypoint'->new($self, 'org::allbinary::media::audio::SelectSound'->getInstance()));
        $self->{damageFloaters} = $buildingPropertiesFactory->getDamageFloaters($self);
        $self->{damageFloatersPaintableInterface} = $buildingPropertiesFactory->{damageFloatersPaintableInterface};
        $self->{healthBar} = $buildingPropertiesFactory->getHealthBar($self);
        $self->{pathsHashtable} = $buildingPropertiesFactory->getHashtable();
        $self->setMaxLevel(30);
        $self->setProductivity(1);
        $self->setEfficiency($self->calculateEfficiency());
        $self->{efficiencyPerLevel} = $buildingPropertiesFactory->getEfficiencyPerLevel($self);
        $self->{efficiency} = $self->{efficiencyPerLevel};
        $self->generateMoveOutOfBuildAreaPaths();
        $self->{trackingEvent} = $buildingPropertiesFactory->getTrackingEvent($self);
    return $self;
}


sub initVisibility {
    my ($self, $rtsPlayerLayerInterface) = @_;
    return $self->SUPER::initVisibility(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSPlayerLayerInterface'))) && __PACKAGE__->can('SUPER::initVisibility');
        my $advancedRTSPlayerLayerInterface = $rtsPlayerLayerInterface;
        if ($advancedRTSPlayerLayerInterface->isLocalPlayer()) {
            $self->{local} = 1;
            $self->addVisibility();
        } else {
            $self->{local} = 0;
        }
        $self->SUPER::initVisibility($rtsPlayerLayerInterface);
}


# throws Exception
sub construct {
    my ($self, $rtsPlayerLayerInterface) = @_;
    return $self->SUPER::construct(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSPlayerLayerInterface'))) && __PACKAGE__->can('SUPER::construct');
        $self->SUPER::construct($rtsPlayerLayerInterface);
        'org::allbinary::game::tracking::TrackingEventHandler'->getInstance()->addListenerInterface($self);
}


sub onMovement {
    my ($self, $trackingEvent) = @_;
    return $self->SUPER::onMovement(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::tracking::TrackingEvent'))) && __PACKAGE__->can('SUPER::onMovement');
        try {
            my $layerInterface = $trackingEvent->getLayerInterface();
            if (!java::lang::Object::jsame($layerInterface->getGroupInterface()->[0], $self->getGroupInterface()->[0])
            ) {
                $layerInterface->onMovementFound($self->{trackingEvent});
            }
        } catch ($e) {
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "onMovement", $e);
        }
}


# throws Exception
sub processBuiltTick {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processBuiltTick(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processBuiltTick');
        if ($self->getHealthInterface()->isDamaged()) {
            $self->setAnimationInterface($self->{destroyAnimationInterface});
        }
        if (!($self->getHealthInterface()->isAlive())) {
            if ($self->isReadyForExplosion()) {
                my $currentFrame = $self->{destroyAnimationInterface}->getFrame();
                my $size = $self->{destroyAnimationInterface}->getSize() - 1;
                if ($currentFrame == $size && !($self->{timeDelayHelper}->isTimeTNT())) {
                    if (!($self->getHealthInterface()->isAlive())) {
                        $self->setDestroyed(1);
                    }
                } else {
                    $self->{destroyAnimationInterface}->nextFrame();
                }
            } else {
                $self->setAnimationInterface($self->{destroyAnimationInterface});
                'org::allbinary::media::audio::SecondaryPlayerQueueFactory'->getInstance()->add('org::allbinary::ag::weapon::media::audio::ExplosionBasicSound'->getInstance());
                $self->{shakeListener}->onSmallShakeEvent();
                $self->{vibration}->vibrate($self->{duration}, 0, 0);
                $self->{timeDelayHelper}->setStartTimeTNT();
                $self->setReadyForExplosion(1);
            }
        } else {
            $self->SUPER::processBuiltTick($allBinaryLayerManager);
        }
        $self->{indexedButShouldBeRotationAnimationInterface}->nextFrame();
}


sub calculateEfficiency {
    my ($self) = @_;
    return $self->SUPER::calculateEfficiency(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::calculateEfficiency');
        return unpack('l', pack('L', ($self->{efficiencyPerLevel}) & 0xffffffff));
}


sub getCost {
    my ($self) = @_;
    return $self->SUPER::getCost(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCost');
        my $total = 'org::allbinary::game::layer::RTSLayerUtil'->getInstance()->getCostExponential(int(($self->getLevel() * $self->getBuildingLevelCost())));
        return unpack('l', pack('L', ($total) & 0xffffffff));
}


sub getDowngradeCost {
    my ($self) = @_;
    return $self->SUPER::getDowngradeCost(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDowngradeCost');
        my $downgradeCost = 'org::allbinary::game::layer::RTSLayerUtil'->getInstance()->getCostExponential(int((($self->getLevel() - 1) * $self->getBuildingLevelCost())));
        $self->{logUtil}->putF("Cost: " . $downgradeCost, $self, "getDowngradeCost");
        return unpack('l', pack('L', (int($downgradeCost * 9 / 10)) & 0xffffffff));
}


sub getUpgradeCost {
    my ($self) = @_;
    return $self->SUPER::getUpgradeCost(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getUpgradeCost');
        my $upgradeCost = 'org::allbinary::game::layer::RTSLayerUtil'->getInstance()->getCostExponential(int((($self->getLevel() + 1) * $self->getBuildingLevelCost())));
        return unpack('l', pack('L', ($upgradeCost) & 0xffffffff));
}


sub downgrade {
    my ($self) = @_;
    return $self->SUPER::downgrade(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::downgrade');
        $self->SUPER::downgrade();
        $self->setProductivity($self->getProductivity() - 1);
        $self->setEfficiency($self->getEfficiency() - $self->calculateEfficiency());
        $self->getHealthInterface()->setMaxHealth($self->getHealthInterface()->getMaxHealth() - (($self->getLevel() + 1) * 100));
}


sub upgrade {
    my ($self) = @_;
    return $self->SUPER::upgrade(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::upgrade');
        $self->SUPER::upgrade();
        $self->setProductivity($self->getProductivity() + 1);
        $self->setEfficiency($self->getEfficiency() + $self->calculateEfficiency());
        $self->getHealthInterface()->setMaxHealth($self->getHealthInterface()->getMaxHealth() + ($self->getLevel() * 100));
}


sub getBuildingLevelCost {
    my ($self) = @_;
    return $self->SUPER::getBuildingLevelCost(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBuildingLevelCost');
        return unpack('l', pack('L', ($self->{buildingLevelCost}) & 0xffffffff));
}


sub setBuildingLevelCost {
    my ($self, $buildingLevelCost) = @_;
    return $self->SUPER::setBuildingLevelCost(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setBuildingLevelCost');
        $self->{buildingLevelCost} = $buildingLevelCost;
}


sub getProductivity {
    my ($self) = @_;
    return $self->SUPER::getProductivity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getProductivity');
        return unpack('l', pack('L', ($self->{productivity}) & 0xffffffff));
}


sub setProductivity {
    my ($self, $productivity) = @_;
    return $self->SUPER::setProductivity(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setProductivity');
        $self->{productivity} = $productivity;
}


sub getEfficiency {
    my ($self) = @_;
    return $self->SUPER::getEfficiency(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getEfficiency');
        return unpack('l', pack('L', ($self->{efficiency}) & 0xffffffff));
}


sub setEfficiency {
    my ($self, $efficiency) = @_;
    return $self->SUPER::setEfficiency(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setEfficiency');
        $self->{efficiency} = $efficiency;
}


# throws Exception
sub generateMoveOutOfBuildAreaPaths {
    my ($self) = @_;
    return $self->SUPER::generateMoveOutOfBuildAreaPaths(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::generateMoveOutOfBuildAreaPaths');
        my $occupyList = $self->{geographicMapCellPositionAreaBase}->getOccupyingGeographicMapCellPositionList();
        my $surroundList = $self->{geographicMapCellPositionAreaBase}->getSurroundingGeographicMapCellPositionList();
        my $NO_DIRECTION = 'org::allbinary::direction::DirectionFactory'->getInstance()->{NO_DIRECTION};
        my $geographicMapDirectionUtil = 'org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil'->getInstance();
        my $pathsList = undef;
        my $occupyGeographicMapCellPosition = undef;
        my $surroundGeographicMapCellPosition = undef;
        my $list = undef;
        for (my $index2 = $occupyList->size() - 1; $index2 >= 0; $index2--) {
            $pathsList = 'org::allbinary::util::BasicArrayListD'->new();
            $occupyGeographicMapCellPosition = $occupyList->get($index2);
            for (my $index = $surroundList->size() - 1; $index >= 0; $index--) {
                $surroundGeographicMapCellPosition = $surroundList->get($index);
                if (!java::lang::Object::jsame($geographicMapDirectionUtil->getEightDirectionFromCellPositionToAdjacentCellPosition($surroundGeographicMapCellPosition, $occupyGeographicMapCellPosition), $NO_DIRECTION)
            ) {
                    $list = 'org::allbinary::util::BasicArrayListS'->new(1);
                    $list->add($surroundGeographicMapCellPosition);
                    $pathsList->add($list);
                }
            }
            $self->{pathsHashtable}->put($occupyGeographicMapCellPosition, $pathsList);
        }
}


sub getMoveOutOfBuildAreaPath {
    my ($self, $geographicMapCellPosition) = @_;
    return $self->SUPER::getMoveOutOfBuildAreaPath(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::getMoveOutOfBuildAreaPath');
        my $pathsList = $self->{pathsHashtable}->get($geographicMapCellPosition);
        return $pathsList;
}


sub getEndGeographicMapCellPositionList {
    my ($self) = @_;
    return $self->SUPER::getEndGeographicMapCellPositionList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getEndGeographicMapCellPositionList');
        return $self->{geographicMapCellPositionAreaBase}->getSurroundingGeographicMapCellPositionList();
}


sub shouldHandleStartSameAsEnd {
    my ($self) = @_;
    return $self->SUPER::shouldHandleStartSameAsEnd(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::shouldHandleStartSameAsEnd');
        return 0;
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        if ($self->isVisible()) {
            $self->SUPER::paint($graphics);
            $self->{damageFloatersPaintableInterface}->paint($graphics);
            $self->{healthBar}->paint($graphics);
        }
}


# throws Exception
sub damage {
    my ($self, $damage, $damageType) = @_;
    return $self->SUPER::damage(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::damage');
        $self->SUPER::damage($damage, $damageType);
        $self->{damageFloaters}->add($damage);
        if ($damage > 0) {
            $self->getHealthInterface()->damage($damage);
        }
}


# throws Exception
sub getDamage {
    my ($self, $damageType) = @_;
    return $self->SUPER::getDamage(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getDamage');
        return 0;
}


sub addVisibility {
    my ($self) = @_;
    return $self->SUPER::addVisibility(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addVisibility');
        my $geographicMapCellPositionArea = $self->{geographicMapCellPositionAreaBase};
        my $occupyList = $geographicMapCellPositionArea->getOccupyingGeographicMapCellPositionList();
        'org::allbinary::game::input::form::VisibleCellPositionsSingleton'->getInstance()->addStationaryCellPositions($occupyList);
        my $surroundList = $geographicMapCellPositionArea->getSurroundingGeographicMapCellPositionList();
        'org::allbinary::game::input::form::VisibleCellPositionsSingleton'->getInstance()->addStationaryCellPositions($surroundList);
}


sub removeVisibility {
    my ($self) = @_;
    return $self->SUPER::removeVisibility(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::removeVisibility');
        my $occupyList = $self->{geographicMapCellPositionAreaBase}->getOccupyingGeographicMapCellPositionList();
        'org::allbinary::game::input::form::VisibleCellPositionsSingleton'->getInstance()->removeStationaryCellPositions($occupyList);
        my $surroundList = $self->{geographicMapCellPositionAreaBase}->getSurroundingGeographicMapCellPositionList();
        'org::allbinary::game::input::form::VisibleCellPositionsSingleton'->getInstance()->removeStationaryCellPositions($surroundList);
}


# throws Exception
sub setDestroyed {
    my ($self, $destroyed) = @_;
    return $self->SUPER::setDestroyed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDestroyed');
        $self->SUPER::setDestroyed($destroyed);
        if ($self->isDestroyed()) {
            'org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory'->getInstance()->removeAll($self);
            'org::allbinary::game::tracking::TrackingEventHandler'->getInstance()->removeListener($self);
            if ($self->{local}) {
                $self->removeVisibility();
            }
            if (!($self->getHealthInterface()->isAlive())) {
                my $damage = $self->getHealthInterface()->getMaxHealth();
                if ($damage > 10) {
                    'org::allbinary::media::audio::SecondaryPlayerQueueFactory'->getInstance()->add('org::allbinary::ag::weapon::media::audio::ExplosionBasicSound'->getInstance());
                    if ($damage < 100) {
                        $self->{shakeListener}->onSmallShakeEvent();
                        $self->{vibration}->vibrate($self->{duration}, 0, 0);
                    } elsif ($damage < 1000) {
                        $self->{shakeListener}->onMediumShakeEvent();
                        $self->{vibration}->vibrate($self->{duration} * 2, 0, 0);
                    } elsif ($damage < 3000) {
                        $self->{shakeListener}->onLargeShakeEvent();
                        $self->{vibration}->vibrate($self->{duration} * 4, 0, 0);
                    }
                }
            }
        }
}


sub createHudPaintable {
    my ($self) = @_;
    return $self->SUPER::createHudPaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createHudPaintable');
        my $buildingInfoHudPaintable = 'org::allbinary::game::layer::building::BuildingInfoHudPaintable'->getInstance();
        $buildingInfoHudPaintable->setBasicColorP($self->{allBinaryGameLayerManagerP}->getForegroundBasicColor());
        $buildingInfoHudPaintable->setRtsLayer($self);
        return $buildingInfoHudPaintable;
}


sub getHudPaintable {
    my ($self) = @_;
    return $self->SUPER::getHudPaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHudPaintable');
        my $buildingInfoHudPaintable = 'org::allbinary::game::layer::building::BuildingInfoHudPaintable'->getInstance();
        return $buildingInfoHudPaintable;
}


sub getType {
    my ($self) = @_;
    return $self->SUPER::getType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getType');
        return unpack('l', pack('L', ('org::allbinary::game::layer::building::BuildingLayer'->getStaticType()) & 0xffffffff));
}


sub getStaticType {
    my ($class) = @_;
        return 2;
}


sub getRotationAnimationInterface {
    my ($self) = @_;
    return $self->SUPER::getRotationAnimationInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRotationAnimationInterface');
        return $self->SUPER::getRotationAnimationInterface();
}


sub setFrame {
    my ($self, $index) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        $self->SUPER::setFrame($index);
}

use java::lang::Object ();
use javax::microedition::lcdui::Graphics ();
use org::allbinary::ag::weapon::media::audio::ExplosionBasicSound ();
use org::allbinary::animation::NullAnimationFactory ();
use org::allbinary::animation::NullIndexedAnimationFactory ();
use org::allbinary::game::identification::GroupFactory ();
use org::allbinary::game::input::form::NullRTSFormInputFactory ();
use org::allbinary::game::input::form::RTSFormInput ();
use org::allbinary::game::input::form::VisibleCellPositionsSingleton ();
use org::allbinary::game::layer::AdvancedRTSGameLayer ();
use org::allbinary::game::layer::AdvancedRTSPlayerLayerInterface ();
use org::allbinary::game::layer::AdvancedRTSProperties ();
use org::allbinary::game::layer::CollidableRTSBehavior ();
use org::allbinary::game::layer::RTSLayerUtil ();
use org::allbinary::game::layer::RTSPlayerLayerInterface ();
use org::allbinary::game::layer::SelectionHudPaintable ();
use org::allbinary::game::layer::waypoint::Waypoint ();
use org::allbinary::game::view::TileLayerPositionIntoViewPosition ();
use org::allbinary::graphics::RectangleFactory ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
use org::allbinary::animation::RotationAnimationInterfaceCompositeInterface ();
use org::allbinary::direction::Direction ();
use org::allbinary::direction::DirectionFactory ();
use org::allbinary::game::combat::damage::DamageFloaters ();
use org::allbinary::game::health::Health ();
use org::allbinary::game::identification::Group ();
use org::allbinary::game::layer::GeographicMapCellPositionAreaBase ();
use org::allbinary::game::layer::NullPathFindingLayer ();
use org::allbinary::game::tracking::TrackingEvent ();
use org::allbinary::game::tracking::TrackingEventHandler ();
use org::allbinary::game::tracking::TrackingEventListenerInterface ();
use org::allbinary::graphics::Rectangle ();
use org::allbinary::graphics::paint::Paintable ();
use org::allbinary::layer::AllBinaryLayerManager ();
use org::allbinary::media::audio::SecondaryPlayerQueueFactory ();
use org::allbinary::media::audio::SelectSound ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil ();
use org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory ();
use org::allbinary::time::TimeDelayHelper ();
use org::allbinary::util::BasicArrayListS ();
use org::allbinary::game::multiplayer::layer::RemoteInfo ();
use org::allbinary::util::ABHashtable ();
use org::allbinary::animation::RotationAnimation ();
use org::allbinary::game::layer::building::SimulatedBuildingPropertiesFactory ();
use org::allbinary::game::layer::building::BuildingInfoHudPaintable ();

1;

