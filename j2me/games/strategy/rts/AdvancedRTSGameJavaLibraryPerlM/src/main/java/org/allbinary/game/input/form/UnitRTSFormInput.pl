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

package org::allbinary::game::input::form::UnitRTSFormInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::form::RTSFormInput';

tie our $DECAL_ID, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(23) };

sub _init_fields {
    my ($self) = @_;
    $self->{noMoneyGameNotificationEvent} = undef unless exists $self->{noMoneyGameNotificationEvent};
    $self->{newUnitGameNotificationEvent} = undef unless exists $self->{newUnitGameNotificationEvent};
}


sub new {
    my ($class, $groupInterface) = @_;
    my $self = $class->SUPER::new($groupInterface);
    _init_fields($self);
        # super(...) made $self above
        my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
        my $basicColorFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
        $self->{noMoneyGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{NO_MONEY}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{WHITE}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->{newUnitGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{NEW_UNIT}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{WHITE}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->getHashtable()->put(($org::allbinary::game::layer::waypoint::WorkWaypoint::ID // java::lang::Object::jstatic('org::allbinary::game::layer::waypoint::WorkWaypoint', 'ID')), $smallIntegerSingletonFactory->getAt(50));
    return $self;
}


# throws Exception
sub setAllBinaryGameLayerManager {
    my ($self, $allBinaryGameLayerManager) = @_;
    return $self->SUPER::setAllBinaryGameLayerManager(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager'))) && __PACKAGE__->can('SUPER::setAllBinaryGameLayerManager');
        $self->SUPER::setAllBinaryGameLayerManager($allBinaryGameLayerManager);
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        $self->{noMoneyGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
        $self->{newUnitGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
}


# throws Exception
sub processGameSpecific {
    my ($self, $associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $itemIndex) = @_;
    return $self->SUPER::processGameSpecific(@_[1..$#_]) if (@_ != 6 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::processGameSpecific');
        $self->SUPER::process($layerManager);
        my $associatedRtsLayer2 = $associatedRtsLayer;
        my $geographicMapCellPositionArea = $associatedRtsLayer2->{geographicMapCellPositionAreaBase};
        my $geographicMapCellPosition = $geographicMapCellPositionArea->getNextSurroundingGeographicMapCellPosition();
        $self->getHashtable()->put(($org::allbinary::layer::Layer::ID // java::lang::Object::jstatic('org::allbinary::layer::Layer', 'ID')), $associatedRtsLayer);
        $self->getHashtable()->put($org::allbinary::game::input::form::UnitRTSFormInput::DECAL_ID, ($rtsPlayerLayerInterface)->getDecalBasicColor());
        if (java::lang::Object::jsame(do { my $jc = $self->{newUnconstructedRTSLayerInterfaceArray}->[$itemIndex]; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            do { my $ja = $self->{newUnconstructedRTSLayerInterfaceArray}; my $ji = $itemIndex; $ja->[$ji] = $self->getInstance($layerManager, $item, $geographicMapCellPosition) };
        } else {
            my $selectedCellPoint = $geographicMapCellPosition->getPoint();
            my $positionedLayer = $self->{newUnconstructedRTSLayerInterfaceArray}->[$itemIndex];
            $positionedLayer->setPosition($selectedCellPoint->getX(), $selectedCellPoint->getY(), $positionedLayer->getZP());
            my $geographicMapCompositeInterface = $positionedLayer->{allBinaryGameLayerManagerP};
            my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
            $positionedLayer->{geographicMapCellPositionAreaBase}->update($geographicMapInterface);
        }
        my $cellPoint = $geographicMapCellPosition->getMidPoint();
        my $rtsLayer = $self->{newUnconstructedRTSLayerInterfaceArray}->[$itemIndex];
        $rtsLayer->setPosition((((($cellPoint->getX() - $rtsLayer->getHalfWidth()) & 4294967295) ^ 2147483648) - 2147483648), (((($cellPoint->getY() - $rtsLayer->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648), $rtsLayer->getZP());
        $self->attemptBuild($associatedRtsLayer2, $rtsPlayerLayerInterface, $layerManager, $rtsLayer, $itemIndex);
}


# throws Exception
sub attemptBuild {
    my ($self, $associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $layerInterface, $itemIndex) = @_;
    return $self->SUPER::attemptBuild(@_[1..$#_]) if (@_ != 6 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::game::layer::RTSLayer'))) && __PACKAGE__->can('SUPER::attemptBuild');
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
            $rtsPlayerLayerInterface->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::BuildingSound'} // java::lang::Object::jload('org::allbinary::media::audio::BuildingSound'))->getInstance());
            $capital->removeMoney($cost);
            ($java::lang::Object::jloaded{'org::allbinary::game::input::form::AssignWaypointsUtil'} // java::lang::Object::jload('org::allbinary::game::input::form::AssignWaypointsUtil'))->getInstance()->set($layerInterface, $associatedRtsLayer);
            $layerManager->appendAt($layerInterface, ($org::allbinary::game::input::form::PlayersSingletonFactory::total // java::lang::Object::jstatic('org::allbinary::game::input::form::PlayersSingletonFactory', 'total')));
            my $advancedRTSPlayerLayerInterface = $rtsPlayerLayerInterface;
            my $advancedPlayerOwnedRTSLayers = $advancedRTSPlayerLayerInterface->getAdvancedPlayerOwnedRTSLayers();
            $advancedPlayerOwnedRTSLayers->addUnit($layerInterface);
            if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
                ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{newUnitGameNotificationEvent});
            }
        } else {
            $rtsPlayerLayerInterface->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::ErrorSound'} // java::lang::Object::jload('org::allbinary::media::audio::ErrorSound'))->getInstance());
            if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
                ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{noMoneyGameNotificationEvent});
            }
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::form::item::ABCustomItem ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::game::layer::AdvancedPlayerOwnedRTSLayers ();
# lazy: use org::allbinary::game::layer::AdvancedRTSGameLayer ();
# lazy: use org::allbinary::game::layer::AdvancedRTSPlayerLayerInterface ();
# lazy: use org::allbinary::game::layer::RTSGameStrings ();
# lazy: use org::allbinary::game::layer::RTSLayer ();
# lazy: use org::allbinary::game::layer::RTSPlayerLayerInterface ();
# lazy: use org::allbinary::game::layer::capital::Capital ();
# lazy: use org::allbinary::game::layer::unit::UnitLayer ();
use org::allbinary::game::layer::waypoint::WorkWaypoint ();
# lazy: use org::allbinary::media::audio::BuildingSound ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GeographicMapCellPositionAreaBase ();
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
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
use org::allbinary::game::input::form::RTSFormInput ();
# lazy: use org::allbinary::game::input::form::AssignWaypointsUtil ();
use org::allbinary::game::input::form::PlayersSingletonFactory ();

1;

