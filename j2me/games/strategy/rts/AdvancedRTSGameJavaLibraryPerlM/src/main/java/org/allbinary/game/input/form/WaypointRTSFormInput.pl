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

package org::allbinary::game::input::form::WaypointRTSFormInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::form::RTSFormInput';


sub _init_fields {
    my ($self) = @_;
    $self->{WAYPOINT_EVENT} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSLayerEvent'} // java::lang::Object::jload('org::allbinary::game::layer::RTSLayerEvent'))->new(($org::allbinary::game::layer::NullRTSLayer::NULL_RTS_LAYER // java::lang::Object::jstatic('org::allbinary::game::layer::NullRTSLayer', 'NULL_RTS_LAYER')));
    $self->{dragToSpotGameNotificationEvent} = undef unless exists $self->{dragToSpotGameNotificationEvent};
    $self->{spotTakenGameNotificationEvent} = undef unless exists $self->{spotTakenGameNotificationEvent};
    $self->{buildingCollisionGameNotificationEvent} = undef unless exists $self->{buildingCollisionGameNotificationEvent};
    $self->{roadCollisionGameNotificationEvent} = undef unless exists $self->{roadCollisionGameNotificationEvent};
    $self->{newWaypointGameNotificationEvent} = undef unless exists $self->{newWaypointGameNotificationEvent};
    $self->{noMoneyGameNotificationEvent} = undef unless exists $self->{noMoneyGameNotificationEvent};
    $self->{isPrimaryWaypointCreator} = 0 unless exists $self->{isPrimaryWaypointCreator};
    $self->{stickyAssociatedRtsLayer} = ($org::allbinary::game::layer::NullPathFindingLayer::NULL_PATH_FINDING_LAYER // java::lang::Object::jstatic('org::allbinary::game::layer::NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'));
}


sub new {
    my ($class, $groupInterface, $isPrimaryWaypointCreator) = @_;
    @{$java::lang::Object::jpre{$class}}{'isPrimaryWaypointCreator'} = (0); my $self = $class->SUPER::new($groupInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{isPrimaryWaypointCreator} = $isPrimaryWaypointCreator;
        my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
        my $basicColorFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
        $self->{dragToSpotGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{DRAG_TO_SPOT}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{WHITE}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->{spotTakenGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{SPOT_TAKEN}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{WHITE}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->{buildingCollisionGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{BUILDING_COLLISION}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{WHITE}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->{roadCollisionGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{ROAD_COLLISION}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{WHITE}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->{newWaypointGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{NEW_WAYPOINT}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{WHITE}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->{noMoneyGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{NO_MONEY}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{WHITE}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
    return $self;
}


# throws Exception
sub setAllBinaryGameLayerManager {
    my ($self, $allBinaryGameLayerManager) = @_;
    return $self->SUPER::setAllBinaryGameLayerManager(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager'))) && __PACKAGE__->can('SUPER::setAllBinaryGameLayerManager');
        $self->SUPER::setAllBinaryGameLayerManager($allBinaryGameLayerManager);
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        $self->{dragToSpotGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
        $self->{spotTakenGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
        $self->{buildingCollisionGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
        $self->{roadCollisionGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
        $self->{newWaypointGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
        $self->{noMoneyGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
}


# throws Exception
sub processAtPoint {
    my ($self, $associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point) = @_;
    return $self->SUPER::processAtPoint(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::graphics::GPoint'))) && __PACKAGE__->can('SUPER::processAtPoint');
        $self->SUPER::process($layerManager);
        if ($self->isStickyItemSelected() || java::lang::Object::jsame($associatedRtsLayer, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            if ($self->isStickyItemSelected() && java::lang::Object::jsame($associatedRtsLayer, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
                my $geographicMapCompositeInterface = $layerManager;
                my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
                my $allBinaryTiledLayer = $geographicMapInterface->getAllBinaryTiledLayer();
                my $x = (((($point->getX() + $allBinaryTiledLayer->getXP()) & 4294967295) ^ 2147483648) - 2147483648);
                my $y = (((($point->getY() + $allBinaryTiledLayer->getYP()) & 4294967295) ^ 2147483648) - 2147483648);
                my $geographicMapCellPosition = $geographicMapInterface->getCellPositionAtXY($x, $y);
                $self->processCellPosition($rtsPlayerLayerInterface, $layerManager, $geographicMapCellPosition);
            } else {
                if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
                    ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{dragToSpotGameNotificationEvent});
                }
            }
        } else {
            if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
                ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{spotTakenGameNotificationEvent});
            }
        }
}


# throws Exception
sub processCellPosition {
    my ($self, $rtsPlayerLayerInterface, $layerManager, $geographicMapCellPosition) = @_;
    return $self->SUPER::processCellPosition(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::processCellPosition');
        my $itemIndex = $self->getSelectedStickyItemIndex();
        if (java::lang::Object::jsame(do { my $jc = $self->{newUnconstructedRTSLayerInterfaceArray}->[$itemIndex]; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            do { my $ja = $self->{newUnconstructedRTSLayerInterfaceArray}; my $ji = $itemIndex; $ja->[$ji] = $self->getInstance($layerManager, $self->getSelectedStickyItem(), $geographicMapCellPosition) };
        } else {
            my $cellPoint = $geographicMapCellPosition->getPoint();
            my $rtsLayer = $self->{newUnconstructedRTSLayerInterfaceArray}->[$itemIndex];
            $rtsLayer->setPosition($cellPoint->getX(), $cellPoint->getY(), $rtsLayer->getZP());
            my $geographicMapCompositeInterface = $rtsLayer->{allBinaryGameLayerManagerP};
            my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
            $rtsLayer->{geographicMapCellPositionAreaBase}->update($geographicMapInterface);
        }
        $self->attemptBuild($rtsPlayerLayerInterface, $layerManager, $self->{newUnconstructedRTSLayerInterfaceArray}->[$itemIndex], $itemIndex);
}


# throws Exception
sub processStickyGameSpecific {
    my ($self, $associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index) = @_;
    return $self->SUPER::processStickyGameSpecific(@_[1..$#_]) if (@_ != 6 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::processStickyGameSpecific');
        $self->{logUtil}->putF("Set Sticking Item: " . ($item // 'null'), $self, "processSticky");
        $self->setSelectedStickyItem($item);
        $self->setSelectedStickyItemIndex($index);
        $self->setStickyItemSelected(1);
        $self->{stickyAssociatedRtsLayer} = $associatedRtsLayer;
        $self->getHashtable()->put(($org::allbinary::layer::Layer::ID // java::lang::Object::jstatic('org::allbinary::layer::Layer', 'ID')), $associatedRtsLayer);
}


# throws Exception
sub attemptBuild {
    my ($self, $rtsPlayerLayerInterface, $layerManager, $layerInterface, $itemIndex) = @_;
    return $self->SUPER::attemptBuild(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::layer::RTSLayer'))) && __PACKAGE__->can('SUPER::attemptBuild');
        $self->{logUtil}->putF("Layer: " . ($layerInterface // 'null'), $self, "attemptBuild");
        if (!defined($layerInterface)) {
            $self->{logUtil}->put("Layer was null", $self, "attemptBuild", java::lang::Throwable::jnew('java::lang::Exception'));
            return 0;
        }
        my $geographicMapCellPositionArea = $layerInterface->{geographicMapCellPositionAreaBase};
        my $list = $geographicMapCellPositionArea->getOccupyingGeographicMapCellPositionList();
        if (($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory'))->getInstance()->anyCellPositionWithDrop($list) || ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::WaypointCellPositionHistory'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::WaypointCellPositionHistory'))->getInstance()->anyCellPositionWithDrop($list)) {
            $rtsPlayerLayerInterface->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::ErrorSound'} // java::lang::Object::jload('org::allbinary::media::audio::ErrorSound'))->getInstance());
            if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
                ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{buildingCollisionGameNotificationEvent});
            }
            return 0;
        }
        my $geographicMapCompositeInterface = $layerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        my $raceTrackGeographicMapCellTypeFactory = $geographicMapInterface->getGeographicMapCellTypeFactory();
        my $geographicMapCellType = undef;
        for (my $index = $list->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $geographicMapCellType = $geographicMapInterface->getCellTypeAt($list->get($index));
            if ($raceTrackGeographicMapCellTypeFactory->isPath($geographicMapCellType)) {
                $rtsPlayerLayerInterface->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::ErrorSound'} // java::lang::Object::jload('org::allbinary::media::audio::ErrorSound'))->getInstance());
                if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
                    ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{roadCollisionGameNotificationEvent});
                }
                return 0;
            }
        }
        my $cost = $layerInterface->getCost();
        my $capital = $rtsPlayerLayerInterface->getCapital();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("Trying to Build: ");
        $stringBuffer->append($layerInterface->getName());
        $stringBuffer->append(" for: \$");
        $stringBuffer->appendint($cost);
        $stringBuffer->append(" with ");
        $stringBuffer->appendint($capital->getTotalMoney());
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "attemptBuild");
        if ($cost <= $capital->getTotalMoney()) {
            $layerInterface->construct($rtsPlayerLayerInterface);
            do { my $ja = $self->{newUnconstructedRTSLayerInterfaceArray}; my $ji = $itemIndex; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance() };
            $capital->removeMoney($cost);
            ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::WaypointCellPositionHistory'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::WaypointCellPositionHistory'))->getInstance()->addList($list, $layerInterface);
            my $geographicMapCellPosition = $geographicMapInterface->getCellPositionAtXY($layerInterface->getXP(), $layerInterface->getYP());
            my $waypointLayer = $layerInterface;
            $self->addWayPoint($waypointLayer);
            my $rtsPlayerGameInput = $rtsPlayerLayerInterface->getPlayerGameInput();
            $rtsPlayerGameInput->setSelectedRTSLayer($layerInterface, $geographicMapCellPosition);
            my $advancedRTSPlayerLayerInterface = $rtsPlayerLayerInterface;
            $advancedRTSPlayerLayerInterface->getAdvancedPlayerOwnedRTSLayers()->addWaypoint($layerInterface);
            $layerManager->append($layerInterface);
            my $waypointAvancedRTSGameLayer = $waypointLayer;
            $rtsPlayerLayerInterface->add($waypointAvancedRTSGameLayer->getWaypointBehavior()->getWaypoint()->getSound());
            if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
                ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{newWaypointGameNotificationEvent});
            }
            return 1;
        } else {
            $rtsPlayerLayerInterface->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::ErrorSound'} // java::lang::Object::jload('org::allbinary::media::audio::ErrorSound'))->getInstance());
            if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
                ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{noMoneyGameNotificationEvent});
            }
            return 0;
        }
}


# throws Exception
sub addWayPoint {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::addWayPoint(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::waypoint::WaypointLayer'))) && __PACKAGE__->can('SUPER::addWayPoint');
        my $stickyAssociatedAdvandedRtsLayer = $self->{stickyAssociatedRtsLayer};
        my $list = $stickyAssociatedAdvandedRtsLayer->getWaypointBehavior()->getOwnedWaypointList();
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSLayerUtil'} // java::lang::Object::jload('org::allbinary::game::layer::RTSLayerUtil'))->getInstance()->destroyAndClear($list);
        $list->add($layerInterface);
        if ($self->{isPrimaryWaypointCreator}) {
            ($java::lang::Object::jloaded{'org::allbinary::game::input::form::PrimaryWaypointHelper'} // java::lang::Object::jload('org::allbinary::game::input::form::PrimaryWaypointHelper'))->getInstance()->setWaypointLayer($layerInterface);
        }
        $self->{WAYPOINT_EVENT}->setRtsLayer($layerInterface);
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory'))->getInstance($layerInterface->getGroupInterface()->[0])->fireEvent($self->{WAYPOINT_EVENT});
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::game::input::RTSPlayerGameInput ();
# lazy: use org::allbinary::game::layer::AdvancedRTSGameLayer ();
# lazy: use org::allbinary::game::layer::AdvancedRTSPlayerLayerInterface ();
# lazy: use org::allbinary::game::layer::RTSGameStrings ();
# lazy: use org::allbinary::game::layer::RTSLayer ();
# lazy: use org::allbinary::game::layer::RTSLayerEvent ();
# lazy: use org::allbinary::game::layer::RTSLayerUtil ();
# lazy: use org::allbinary::game::layer::RTSPlayerLayerInterface ();
# lazy: use org::allbinary::game::layer::capital::Capital ();
# lazy: use org::allbinary::game::layer::waypoint::WaypointCellPositionHistory ();
# lazy: use org::allbinary::game::layer::waypoint::WaypointLayer ();
# lazy: use org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory ();
# lazy: use org::allbinary::graphics::form::item::ABCustomItem ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::game::layer::GeographicMapCellPositionAreaBase ();
use org::allbinary::game::layer::NullPathFindingLayer ();
use org::allbinary::game::layer::NullRTSLayer ();
# lazy: use org::allbinary::game::layer::PathFindingLayerInterface ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEvent ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEventHandler ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
use org::allbinary::layer::Layer ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::media::audio::ErrorSound ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory ();
use org::allbinary::game::input::form::RTSFormInput ();
# lazy: use org::allbinary::game::input::form::PrimaryWaypointHelper ();

1;

