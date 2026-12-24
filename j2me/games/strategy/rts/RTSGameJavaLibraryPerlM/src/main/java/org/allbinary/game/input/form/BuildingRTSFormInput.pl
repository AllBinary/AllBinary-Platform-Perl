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

package org::allbinary::game::input::form::BuildingRTSFormInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::form::RTSFormInput';


sub _init_fields {
    my ($self) = @_;
    $self->{isUnitProducer} = 0 unless exists $self->{isUnitProducer};
    $self->{buildOnPathGameNotificationEvent} = undef unless exists $self->{buildOnPathGameNotificationEvent};
    $self->{spotTakenGameNotificationEvent} = undef unless exists $self->{spotTakenGameNotificationEvent};
    $self->{selectBuildSpotGameNotificationEvent} = undef unless exists $self->{selectBuildSpotGameNotificationEvent};
    $self->{roadCollisionGameNotificationEvent} = undef unless exists $self->{roadCollisionGameNotificationEvent};
    $self->{noMoneyGameNotificationEvent} = undef unless exists $self->{noMoneyGameNotificationEvent};
    $self->{buildingCollisionGameNotificationEvent} = undef unless exists $self->{buildingCollisionGameNotificationEvent};
    $self->{structureToCloseCollisionGameNotificationEvent} = undef unless exists $self->{structureToCloseCollisionGameNotificationEvent};
    $self->{buildingGameNotificationEvent} = undef unless exists $self->{buildingGameNotificationEvent};
    $self->{mapEdgeGameNotificationEvent} = undef unless exists $self->{mapEdgeGameNotificationEvent};
    $self->{dropCellPositionHistory} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory'))->getInstance();
}


sub new {
    my ($class, $groupInterface, $isUnitProducer) = @_;
    @{$java::lang::Object::jpre{$class}}{'isUnitProducer'} = (0); my $self = $class->SUPER::new($groupInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{isUnitProducer} = $isUnitProducer;
        my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
        my $basicColorFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
        $self->{buildOnPathGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{BUILD_ON_PATH}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{PINK}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->{spotTakenGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{SPOT_TAKEN}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{PINK}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->{selectBuildSpotGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{SELECT_BUILD_SPOT}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{PINK}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->{roadCollisionGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{ROAD_COLLISION}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{PINK}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->{noMoneyGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{NO_MONEY}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{PINK}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->{buildingCollisionGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{BUILDING_COLLISION}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{PINK}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->{structureToCloseCollisionGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{STRUCTURE_TO_CLOSE}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{PINK}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->{buildingGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{BUILDING}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{PINK}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->{mapEdgeGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{MAP_EDGE}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{PINK}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
    return $self;
}


# throws Exception
sub setAllBinaryGameLayerManager {
    my ($self, $allBinaryGameLayerManager) = @_;
    return $self->SUPER::setAllBinaryGameLayerManager(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager'))) && __PACKAGE__->can('SUPER::setAllBinaryGameLayerManager');
        $self->SUPER::setAllBinaryGameLayerManager($allBinaryGameLayerManager);
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        $self->{buildOnPathGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
        $self->{spotTakenGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
        $self->{selectBuildSpotGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
        $self->{roadCollisionGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
        $self->{noMoneyGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
        $self->{buildingCollisionGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
        $self->{structureToCloseCollisionGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
        $self->{buildingGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
        $self->{mapEdgeGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
}


# throws Exception
sub processGameSpecific {
    my ($self, $associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $itemIndex) = @_;
    return $self->SUPER::processGameSpecific(@_[1..$#_]) if (@_ != 6 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::processGameSpecific');
        $self->SUPER::process($layerManager);
        $self->buildFromMotionInput($rtsPlayerLayerInterface, $layerManager, $item, $itemIndex);
}


sub isPositionBlocked {
    my ($self) = @_;
    return $self->SUPER::isPositionBlocked(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isPositionBlocked');
        return $self->{dropCellPositionHistory}->isCellPositionWithDrop($self->getSelectedGeographicCellPosition());
}


sub isDemoLocked {
    my ($self, $item) = @_;
    return $self->SUPER::isDemoLocked(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::isDemoLocked');
        my $factoryItem = $item;
        my $layerInterfaceFactoryInterface = $factoryItem->getLayerInterfaceFactoryInterface();
        if (($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LockedUtil'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LockedUtil'))->getInstance()->isLocked() && $layerInterfaceFactoryInterface->isDemoLocked()) {
            return 1;
        } else {
            return 0;
        }
}


# throws Exception
sub buildFromMotionInput {
    my ($self, $rtsPlayerLayerInterface, $layerManager, $item, $itemIndex) = @_;
    return $self->SUPER::buildFromMotionInput(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::buildFromMotionInput');
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $self->{logUtil}->putF($commonStrings->{START}, $self, "buildFromMotionInput");
        if (!defined($layerManager)) {
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
        }
        my $geographicMapCompositeInterface = $layerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        if ($self->isDemoLocked($item)) {
            $rtsPlayerLayerInterface->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::ErrorSound'} // java::lang::Object::jload('org::allbinary::media::audio::ErrorSound'))->getInstance());
            ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil'))->getInstance()->fireWithColor($geographicMapInterface->getForegroundBasicColor());
            return;
        }
        my $geographicMapCellPosition = $self->getSelectedGeographicCellPosition();
        if (!java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
            if (!($self->isPositionBlocked())) {
                my $geographicMapCellType = $geographicMapInterface->getCellTypeAt($geographicMapCellPosition);
                my $raceTrackGeographicMapCellTypeFactory = $geographicMapInterface->getGeographicMapCellTypeFactory();
                if (!($raceTrackGeographicMapCellTypeFactory->isPath($geographicMapCellType))) {
                    if (java::lang::Object::jsame(do { my $jc = $self->{newUnconstructedRTSLayerInterfaceArray}->[$itemIndex]; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
                        do { my $ja = $self->{newUnconstructedRTSLayerInterfaceArray}; my $ji = $itemIndex; $ja->[$ji] = $self->getInstance($layerManager, $item, $geographicMapCellPosition) };
                    } else {
                        my $positionedLayer = $self->{newUnconstructedRTSLayerInterfaceArray}->[$itemIndex];
                        my $cellPoint = $geographicMapCellPosition->getPoint();
                        $positionedLayer->setPosition($cellPoint->getX(), $cellPoint->getY(), $cellPoint->getZ());
                        $positionedLayer->{geographicMapCellPositionAreaBase}->update($geographicMapInterface);
                    }
                    my $rtsLayer = $self->{newUnconstructedRTSLayerInterfaceArray}->[$itemIndex];
                    $self->attemptBuild($rtsPlayerLayerInterface, $layerManager, $rtsLayer, $itemIndex);
                } else {
                    $rtsPlayerLayerInterface->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::ErrorSound'} // java::lang::Object::jload('org::allbinary::media::audio::ErrorSound'))->getInstance());
                    if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
                        ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{buildOnPathGameNotificationEvent});
                    }
                }
            } else {
                $rtsPlayerLayerInterface->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::ErrorSound'} // java::lang::Object::jload('org::allbinary::media::audio::ErrorSound'))->getInstance());
                if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
                    ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{spotTakenGameNotificationEvent});
                }
            }
        } else {
            $rtsPlayerLayerInterface->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::ErrorSound'} // java::lang::Object::jload('org::allbinary::media::audio::ErrorSound'))->getInstance());
            if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
                ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{selectBuildSpotGameNotificationEvent});
            }
        }
}


# throws Exception
sub attemptBuild {
    my ($self, $rtsPlayerLayerInterface, $layerManager, $layerInterface, $itemIndex) = @_;
    return $self->SUPER::attemptBuild(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::layer::RTSLayer'))) && __PACKAGE__->can('SUPER::attemptBuild');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Layer: ")->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($layerInterface))), $self, "attemptBuild");
        my $geographicMapCellPositionArea = $layerInterface->{geographicMapCellPositionAreaBase};
        my $occupyList = $geographicMapCellPositionArea->getOccupyingGeographicMapCellPositionList();
        if (!($self->isBuildAttemptValid($rtsPlayerLayerInterface, $layerInterface))) {
            return 0;
        }
        my $geographicMapCellType = undef;
        for (my $index = (((($occupyList->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $geographicMapCompositeInterface = $layerManager;
            my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
            $geographicMapCellType = $geographicMapInterface->getCellTypeAt($occupyList->get($index));
            my $raceTrackGeographicMapCellTypeFactory = $geographicMapInterface->getGeographicMapCellTypeFactory();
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
            $self->add($rtsPlayerLayerInterface, $layerManager, $layerInterface);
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
sub isBuildAttemptValid {
    my ($self, $rtsPlayerLayerInterface, $layerInterface) = @_;
    return $self->SUPER::isBuildAttemptValid(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::RTSLayer'))) && __PACKAGE__->can('SUPER::isBuildAttemptValid');
        my $geographicMapCellPositionArea = $layerInterface->{geographicMapCellPositionAreaBase};
        my $occupyList = $geographicMapCellPositionArea->getOccupyingGeographicMapCellPositionList();
        if ($self->{dropCellPositionHistory}->anyCellPositionWithDrop($occupyList)) {
            $rtsPlayerLayerInterface->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::ErrorSound'} // java::lang::Object::jload('org::allbinary::media::audio::ErrorSound'))->getInstance());
            if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
                ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{buildingCollisionGameNotificationEvent});
            }
            return 0;
        }
        if ($self->{isUnitProducer} && $self->{dropCellPositionHistory}->anyCellPositionWithDrop($geographicMapCellPositionArea->getSurroundingGeographicMapCellPositionList())) {
            $rtsPlayerLayerInterface->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::ErrorSound'} // java::lang::Object::jload('org::allbinary::media::audio::ErrorSound'))->getInstance());
            if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
                ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{structureToCloseCollisionGameNotificationEvent});
            }
            return 0;
        } else {
            if ($self->isSurroundingCellsOffMap($layerInterface)) {
                $rtsPlayerLayerInterface->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::ErrorSound'} // java::lang::Object::jload('org::allbinary::media::audio::ErrorSound'))->getInstance());
                if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
                    ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{mapEdgeGameNotificationEvent});
                }
                return 0;
            }
        }
        return 1;
}


# throws Exception
sub add {
    my ($self, $rtsPlayerLayerInterface, $layerManager, $layerInterface) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::layer::RTSLayer'))) && __PACKAGE__->can('SUPER::add');
        my $geographicMapCellPositionArea = $layerInterface->{geographicMapCellPositionAreaBase};
        my $occupyList = $geographicMapCellPositionArea->getOccupyingGeographicMapCellPositionList();
        $self->{dropCellPositionHistory}->addAll($occupyList, $layerInterface);
        my $rtsPlayerGameInput = $rtsPlayerLayerInterface->getPlayerGameInput();
        $rtsPlayerGameInput->setSelectedRTSLayer($layerInterface, $self->getSelectedGeographicCellPosition());
        $layerManager->append($layerInterface);
        $rtsPlayerLayerInterface->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::BuildingSound'} // java::lang::Object::jload('org::allbinary::media::audio::BuildingSound'))->getInstance());
        if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
            ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{buildingGameNotificationEvent});
        }
}


sub isSurroundingCellsOffMap {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::isSurroundingCellsOffMap(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSLayer'))) && __PACKAGE__->can('SUPER::isSurroundingCellsOffMap');
        my $geographicMapCellPositionArea = $layerInterface->{geographicMapCellPositionAreaBase};
        my $occupyList = $geographicMapCellPositionArea->getOccupyingGeographicMapCellPositionList();
        my $surroundList = $geographicMapCellPositionArea->getSurroundingGeographicMapCellPositionList();
        my $occupySize = $occupyList->size();
        my $surroundSize = $surroundList->size();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("occupySize: ");
        $stringBuffer->appendint($occupySize);
        $stringBuffer->append(" surroundSize: ");
        $stringBuffer->appendint($surroundSize);
        $stringBuffer->append(" surroundList: ");
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($surroundList));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "isSurroundingCellsOffMap");
        my $isSurroundOffMap = 0;
        if ($occupySize == 1 && $surroundSize != 8) {
            $isSurroundOffMap = 1;
        } elsif ($occupySize == 4 && $surroundSize != 12) {
            $isSurroundOffMap = 1;
        }
        if ($occupySize == 0 || $isSurroundOffMap) {
            return 1;
        } else {
            return 0;
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::RTSPlayerGameInput ();
# lazy: use org::allbinary::game::layer::DemoLockedWithCostLayerInterfaceFactoryInterface ();
# lazy: use org::allbinary::game::layer::GeographicMapCellPositionAreaBase ();
# lazy: use org::allbinary::game::layer::RTSGameStrings ();
# lazy: use org::allbinary::game::layer::RTSLayer ();
# lazy: use org::allbinary::game::layer::RTSPlayerLayerInterface ();
# lazy: use org::allbinary::game::layer::capital::Capital ();
# lazy: use org::allbinary::game::layer::item::LayerInterfaceFactoryImageItem ();
# lazy: use org::allbinary::graphics::form::item::ABCustomItem ();
# lazy: use org::allbinary::media::audio::BuildingSound ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::LockedUtil ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEvent ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEventHandler ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::media::audio::ErrorSound ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory ();
use org::allbinary::game::input::form::RTSFormInput ();

1;

