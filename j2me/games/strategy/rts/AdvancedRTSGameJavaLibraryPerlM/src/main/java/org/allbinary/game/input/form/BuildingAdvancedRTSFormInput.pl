# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify

package org::allbinary::game::input::form::BuildingAdvancedRTSFormInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::form::BuildingRTSFormInput';


sub _init_fields {
    my ($self) = @_;
    $self->{atLeastOneHouseGameNotificationEvent} = undef unless exists $self->{atLeastOneHouseGameNotificationEvent};
    $self->{BUILD_BUILDING_RTS_LAYER_EVENT} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSLayerEvent'} // java::lang::Object::jload('org::allbinary::game::layer::RTSLayerEvent'))->new(($org::allbinary::game::layer::NullPathFindingLayer::NULL_PATH_FINDING_LAYER // java::lang::Object::jstatic('org::allbinary::game::layer::NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')));
}


sub new {
    my ($class, $groupInterface, $isUnitProducer) = @_;
    my $self = $class->SUPER::new($groupInterface, $isUnitProducer);
    _init_fields($self);
        # super(...) made $self above
        my $basicColorFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
        $self->{atLeastOneHouseGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, "Build At Least One House First", ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(2), $basicColorFactory->{WHITE}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
    return $self;
}


# throws Exception
sub setAllBinaryGameLayerManager {
    my ($self, $allBinaryGameLayerManager) = @_;
    return $self->SUPER::setAllBinaryGameLayerManager(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager'))) && __PACKAGE__->can('SUPER::setAllBinaryGameLayerManager');
        $self->SUPER::setAllBinaryGameLayerManager($allBinaryGameLayerManager);
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        $self->{atLeastOneHouseGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
}


sub isPositionBlocked {
    my ($self) = @_;
    return $self->SUPER::isPositionBlocked(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isPositionBlocked');
        if (($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory'))->getInstance()->isCellPositionWithDrop($self->getSelectedGeographicCellPosition()) || ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::WaypointCellPositionHistory'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::WaypointCellPositionHistory'))->getInstance()->isCellPositionWithDrop($self->getSelectedGeographicCellPosition())) {
            return 1;
        } else {
            return 0;
        }
}


# throws Exception
sub isBuildAttemptValid {
    my ($self, $rtsPlayerLayerInterface, $layerInterface) = @_;
    return $self->SUPER::isBuildAttemptValid(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::RTSLayer'))) && __PACKAGE__->can('SUPER::isBuildAttemptValid');
        my $advancedRTSPlayerLayerInterface = $rtsPlayerLayerInterface;
        my $advancedPlayerOwnedRTSLayers = $advancedRTSPlayerLayerInterface->getAdvancedPlayerOwnedRTSLayers();
        my $totalHouses = $advancedPlayerOwnedRTSLayers->getHouseList()->size();
        if ($totalHouses < 1 && $layerInterface->getName()->indexOf(" House") < 0) {
            $rtsPlayerLayerInterface->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::ErrorSound'} // java::lang::Object::jload('org::allbinary::media::audio::ErrorSound'))->getInstance());
            if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
                ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{atLeastOneHouseGameNotificationEvent});
            }
            return 0;
        }
        return $self->SUPER::isBuildAttemptValid($rtsPlayerLayerInterface, $layerInterface);
}


# throws Exception
sub add {
    my ($self, $rtsPlayerLayerInterface, $layerManager, $layerInterface) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::layer::RTSLayer'))) && __PACKAGE__->can('SUPER::add');
        $self->{BUILD_BUILDING_RTS_LAYER_EVENT}->setRtsLayer($layerInterface);
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::building::event::BuildingEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::building::event::BuildingEventHandler'))->getInstance()->fireEvent($self->{BUILD_BUILDING_RTS_LAYER_EVENT});
        if (($rtsPlayerLayerInterface)->isLocalPlayer()) {
            ($java::lang::Object::jloaded{'org::allbinary::game::layer::building::event::LocalPlayerBuildingEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::building::event::LocalPlayerBuildingEventHandler'))->getInstance()->fireEvent($self->{BUILD_BUILDING_RTS_LAYER_EVENT});
        }
        $self->SUPER::add($rtsPlayerLayerInterface, $layerManager, $layerInterface);
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::AdvancedPlayerOwnedRTSLayers ();
# lazy: use org::allbinary::game::layer::AdvancedRTSPlayerLayerInterface ();
# lazy: use org::allbinary::game::layer::RTSLayer ();
# lazy: use org::allbinary::game::layer::RTSLayerEvent ();
# lazy: use org::allbinary::game::layer::RTSPlayerLayerInterface ();
# lazy: use org::allbinary::game::layer::building::event::BuildingEventHandler ();
# lazy: use org::allbinary::game::layer::building::event::LocalPlayerBuildingEventHandler ();
# lazy: use org::allbinary::game::layer::waypoint::WaypointCellPositionHistory ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
use org::allbinary::game::layer::NullPathFindingLayer ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEvent ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEventHandler ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::media::audio::ErrorSound ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory ();
use org::allbinary::game::input::form::BuildingRTSFormInput ();

1;

