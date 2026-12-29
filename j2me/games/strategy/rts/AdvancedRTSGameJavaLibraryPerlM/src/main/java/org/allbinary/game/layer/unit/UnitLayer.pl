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

package org::allbinary::game::layer::unit::UnitLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'org::allbinary::game::layer::AdvancedRTSGameLayer','org::allbinary::game::layer::building::event::BuildingEventListenerInterface','org::allbinary::game::tracking::TrackingEventListenerInterface';

tie our $partialPositionList, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(4) };
our $SENSOR_RANGE_MULTIPLIER = 6;
our $MOVE = "Moving";

sub _init_fields {
    my ($self) = @_;
    $self->{basicColorFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
    $self->{groupCommonFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::identification::GroupCommonFactory'} // java::lang::Object::jload('org::allbinary::game::identification::GroupCommonFactory'))->getInstance();
    $self->{layerPartialCellPositionsUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil'} // java::lang::Object::jload('org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil'))->getInstance();
    $self->{layerDistanceUtil_pUnitLayer} = ($java::lang::Object::jloaded{'org::allbinary::math::LayerDistanceUtil'} // java::lang::Object::jload('org::allbinary::math::LayerDistanceUtil'))->getInstance();
    $self->{angleFactory} = ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance();
    $self->{cellPositionFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::CellPositionFactory'} // java::lang::Object::jload('org::allbinary::graphics::CellPositionFactory'))->getInstance();
    $self->{maxResourceLoad} = 0 unless exists $self->{maxResourceLoad};
    $self->{vehicleProperties} = undef unless exists $self->{vehicleProperties};
    $self->{accelerationBasicDecimal} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::BasicDecimal'} // java::lang::Object::jload('org::allbinary::logic::math::BasicDecimal'))->new(1600);
    $self->{decelerationBasicDecimal} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::BasicDecimal'} // java::lang::Object::jload('org::allbinary::logic::math::BasicDecimal'))->new(-1000);
    $self->{trackingEvent} = undef unless exists $self->{trackingEvent};
    $self->{damageFloaters} = undef unless exists $self->{damageFloaters};
    $self->{damageFloatersPaintableInterface} = undef unless exists $self->{damageFloatersPaintableInterface};
    $self->{healthBar} = undef unless exists $self->{healthBar};
    $self->{moveSoundInterface} = undef unless exists $self->{moveSoundInterface};
    $self->{initResourceAnimation} = undef unless exists $self->{initResourceAnimation};
    $self->{resourceAnimation} = ($java::lang::Object::jloaded{'org::allbinary::animation::NullIndexedAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullIndexedAnimationFactory'))->getFactoryInstance()->getInstance(0);
    $self->{initPathAnimation} = undef unless exists $self->{initPathAnimation};
    $self->{pathAnimation} = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0);
    $self->{captionAnimationHelper} = ($java::lang::Object::jloaded{'org::allbinary::animation::caption::CaptionAnimationHelper'} // java::lang::Object::jload('org::allbinary::animation::caption::CaptionAnimationHelper'))->new(($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->get(($java::lang::Object::jloaded{'org::allbinary::game::layer::LayerCaptionResources'} // java::lang::Object::jload('org::allbinary::game::layer::LayerCaptionResources'))->getInstance()->{RESOURCE})->getInstance(0), -23, -25, 6, 0);
    $self->{decalAnimation} = undef unless exists $self->{decalAnimation};
    $self->{waypointLayerInterfaceFactoryInterface} = undef unless exists $self->{waypointLayerInterfaceFactoryInterface};
    $self->{resourceLoad} = 0;
    $self->{weaponRange} = 0 unless exists $self->{weaponRange};
    $self->{rtsLogHelper} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSLayerLogHelper'} // java::lang::Object::jload('org::allbinary::game::layer::RTSLayerLogHelper'))->getInstance();
    $self->{rotationAnimationInterfaceP} = undef unless exists $self->{rotationAnimationInterfaceP};
    $self->{movementAngle} = $self->{angleFactory}->{NOT_ANGLE};
    $self->{steeringInsideGeographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
    $self->{sensorGeographicMapCellPositionList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{CAPITAL_EVENT} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::capital::event::CapitalEvent'} // java::lang::Object::jload('org::allbinary::game::layer::capital::event::CapitalEvent'))->new($self);
}


sub new {
    my ($class, $remoteInfo, $parentLayer, $advancedRTSProperties, $groupInterface, $rootName, $name, $vehicleProperties, $healthInterface, $maxResourceLoad, $moveSoundInterface, $waypointLayerInterfaceFactoryInterface, $animationInterfaceFactoryInterface, $emptyAnimationInterfaceFactoryInterface, $baseAnimationInterfaceFactoryInterface, $buildAnimationInterfaceFactoryInterface, $verticleBuildAnimationInterfaceFactoryInterface, $decalAnimationInterfaceFactoryInterface, $resourceAnimationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $direction, $x, $y, $z, $viewPosition) = @_;
    @{$java::lang::Object::jpre{$class}}{'maxResourceLoad', 'resourceLoad', 'weaponRange'} = (0, 0, 0); my $self = $class->SUPER::new($remoteInfo, $parentLayer, $advancedRTSProperties, $groupInterface, $rootName, $name, $healthInterface, ($java::lang::Object::jloaded{'org::allbinary::game::input::form::WaypointRTSFormInput'} // java::lang::Object::jload('org::allbinary::game::input::form::WaypointRTSFormInput'))->new($groupInterface, 1), $animationInterfaceFactoryInterface, $emptyAnimationInterfaceFactoryInterface, $baseAnimationInterfaceFactoryInterface, $buildAnimationInterfaceFactoryInterface, $verticleBuildAnimationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y, $viewPosition);
    _init_fields($self);
        # super(...) made $self above
        $self->setCollidableInferface(($java::lang::Object::jloaded{'org::allbinary::game::layer::unit::CollidableUnitBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::unit::CollidableUnitBehavior'))->new(1));
        $self->{waypointLayerInterfaceFactoryInterface} = $waypointLayerInterfaceFactoryInterface;
        $self->{maxResourceLoad} = int($maxResourceLoad // java::lang::Object::jnpe());
        $self->{moveSoundInterface} = $moveSoundInterface;
        if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))->getInstance()->{DAMAGE_FLOATERS})) {
            $self->{damageFloaters} = ($java::lang::Object::jloaded{'org::allbinary::game::combat::damage::PtsDamageFloaters'} // java::lang::Object::jload('org::allbinary::game::combat::damage::PtsDamageFloaters'))->new($self);
            $self->{damageFloatersPaintableInterface} = $self->{damageFloaters};
        } else {
            $self->{damageFloatersPaintableInterface} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
            $self->{damageFloaters} = ($java::lang::Object::jloaded{'org::allbinary::game::combat::damage::DamageFloaters'} // java::lang::Object::jload('org::allbinary::game::combat::damage::DamageFloaters'))->new();
        }
        if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))->getInstance()->{HEALTH_BARS})) {
            $self->{healthBar} = ($java::lang::Object::jloaded{'org::allbinary::game::health::HealthBar'} // java::lang::Object::jload('org::allbinary::game::health::HealthBar'))->new($self, $self->getHealthInterface(), ($java::lang::Object::jloaded{'org::allbinary::game::health::HealthBarTwodAnimation'} // java::lang::Object::jload('org::allbinary::game::health::HealthBarTwodAnimation'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::graphics::hud::BasicHudFactory'} // java::lang::Object::jload('org::allbinary::game::graphics::hud::BasicHudFactory'))->getInstance()->{BOTTOMLEFT}), -1);
        } else {
            $self->{healthBar} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
        }
        $self->{decalAnimation} = $decalAnimationInterfaceFactoryInterface->getInstance(0);
        $self->{initResourceAnimation} = $resourceAnimationInterfaceFactoryInterface->getInstance(0);
        $self->{initResourceAnimation}->setFrameByDirection($direction);
        $self->{decalAnimation}->setFrameByDirection($direction);
        $self->{rotationAnimationInterfaceP} = $self->{indexedButShouldBeRotationAnimationInterface};
        $self->{rotationAnimationInterfaceP}->setFrameByDirection($direction);
        $self->setMaxLevel(12);
        $self->{vehicleProperties} = $vehicleProperties;
        $self->{trackingEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEvent'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEvent'))->new($self);
        $self->{initPathAnimation} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::PathAnimation'} // java::lang::Object::jload('org::allbinary::game::layer::PathAnimation'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::LinePathRelativeAnimation'} // java::lang::Object::jload('org::allbinary::game::layer::LinePathRelativeAnimation'))->getInstance());
    return $self;
}


# throws Exception
sub setAllBinaryGameLayerManager {
    my ($self, $allBinaryGameLayerManager) = @_;
    return $self->SUPER::setAllBinaryGameLayerManager(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager'))) && __PACKAGE__->can('SUPER::setAllBinaryGameLayerManager');
        $self->SUPER::setAllBinaryGameLayerManager($allBinaryGameLayerManager);
        $self->{initPathAnimation}->setAllBinaryGameLayerManager($allBinaryGameLayerManager);
}


# throws Exception
sub updateWaypointBehavior {
    my ($self, $geographicMapInterface) = @_;
    return $self->SUPER::updateWaypointBehavior(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap'))) && __PACKAGE__->can('SUPER::updateWaypointBehavior');
        my $hashtable = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
        $hashtable->put($self->{groupCommonFactory}->{ID}, $self->getGroupInterface());
        $hashtable->put(($org::allbinary::layer::Layer::ID // java::lang::Object::jstatic('org::allbinary::layer::Layer', 'ID')), $self);
        $hashtable->put(($org::allbinary::game::layer::AllBinaryGameLayerManager::ID // java::lang::Object::jstatic('org::allbinary::game::layer::AllBinaryGameLayerManager', 'ID')), $self->{allBinaryGameLayerManagerP});
        $self->setWaypointBehavior(($java::lang::Object::jloaded{'org::allbinary::game::layer::unit::UnitWaypointBehavior2'} // java::lang::Object::jload('org::allbinary::game::layer::unit::UnitWaypointBehavior2'))->new($self, $self->{waypointLayerInterfaceFactoryInterface}->getNextInstance($hashtable, $self->{x}, $self->{y}, $self->{z})));
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $waypoint = (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML() ? ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::MultipassNoCacheWaypoint'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::MultipassNoCacheWaypoint'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::media::audio::AttackSound'} // java::lang::Object::jload('org::allbinary::media::audio::AttackSound'))->getInstance()) : ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::NoCacheWaypoint'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::NoCacheWaypoint'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::media::audio::AttackSound'} // java::lang::Object::jload('org::allbinary::media::audio::AttackSound'))->getInstance()));
        $self->getWaypointBehavior()->setWaypoint($waypoint);
        $self->SUPER::updateWaypointBehavior($geographicMapInterface);
        $self->initRangeHack();
}


# throws Exception
sub construct {
    my ($self, $rtsPlayerLayerInterface) = @_;
    return $self->SUPER::construct(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSPlayerLayerInterface'))) && __PACKAGE__->can('SUPER::construct');
        $self->SUPER::construct($rtsPlayerLayerInterface);
        ($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEventHandler'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEventHandler'))->getInstance()->addListenerInterface($self);
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory'))->getInstance($self->getGroupInterface()->[0])->addListenerInterface($self->getUnitWaypointBehavior());
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::building::event::BuildingEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::building::event::BuildingEventHandler'))->getInstance()->addListenerInterface($self);
        $self->getUnitWaypointBehavior()->setCurrentPathGeographicMapCellPosition($self->getCurrentGeographicMapCellPosition());
        $self->updateSensorGeographicMapCellPositionList();
        $self->getUnitWaypointBehavior()->setLastPathGeographicMapCellPosition($self->getUnitWaypointBehavior()->getCurrentPathGeographicMapCellPosition());
}


# throws Exception
sub updateSensorGeographicMapCellPositionList {
    my ($self) = @_;
    return $self->SUPER::updateSensorGeographicMapCellPositionList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateSensorGeographicMapCellPositionList');
        if (($java::lang::Object::jloaded{'org::allbinary::game::input::form::VisibleCellPositionsSingleton'} // java::lang::Object::jload('org::allbinary::game::input::form::VisibleCellPositionsSingleton'))->getInstance()->shouldProcess()) {
            my $currentGeographicMapCellPosition = $self->getCurrentGeographicMapCellPosition();
            $self->{sensorGeographicMapCellPositionList}->clear();
            $self->{sensorGeographicMapCellPositionList}->add($currentGeographicMapCellPosition);
            my $sensorRange = $self->{weaponRange} * $org::allbinary::game::layer::unit::UnitLayer::SENSOR_RANGE_MULTIPLIER;
            my $geographicMapCompositeInterface = $self->{allBinaryGameLayerManagerP};
            my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
            my $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer();
            my $totalCells = int((((((int($sensorRange / $tiledLayer->getCellHeight())) & 4294967295) ^ 2147483648) - 2147483648)) / 2);
            my $geographicMapCellPositionFactory = $geographicMapInterface->getGeographicMapCellPositionFactory();
            my $column = $currentGeographicMapCellPosition->getColumn();
            my $row = $currentGeographicMapCellPosition->getRow();
            my $lastColumn = (((($column + $totalCells) & 4294967295) ^ 2147483648) - 2147483648);
            my $lastRow = (((($row + $totalCells) & 4294967295) ^ 2147483648) - 2147483648);
            if ($lastColumn > $tiledLayer->getColumns()) {
                $lastColumn = $tiledLayer->getColumns();
            }
            if ($lastRow > $tiledLayer->getRows()) {
                $lastRow = $tiledLayer->getRows();
            }
            my $firstColumn = (((($column - $totalCells) & 4294967295) ^ 2147483648) - 2147483648);
            my $firstRow = (((($row - $totalCells) & 4294967295) ^ 2147483648) - 2147483648);
            if ($firstColumn < 0) {
                $firstColumn = 0;
            }
            if ($firstRow < 0) {
                $firstRow = 0;
            }
            for (my $index = (((($lastColumn - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= $firstColumn; $index--) {
                for (my $index2 = (((($lastRow - 1) & 4294967295) ^ 2147483648) - 2147483648); $index2 >= $firstRow; $index2--) {
                    my $geographicMapCellPosition = $geographicMapCellPositionFactory->getAt($index, $index2);
                    if (!($self->{sensorGeographicMapCellPositionList}->contains($geographicMapCellPosition))) {
                        $self->{sensorGeographicMapCellPositionList}->add($geographicMapCellPosition);
                    }
                }
            }
        }
}


sub getSensorGeographicMapCellPositionList {
    my ($self) = @_;
    return $self->SUPER::getSensorGeographicMapCellPositionList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSensorGeographicMapCellPositionList');
        return $self->{sensorGeographicMapCellPositionList};
}


sub select {
    my ($self) = @_;
    return $self->SUPER::select(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::select');
        $self->{pathAnimation} = $self->{initPathAnimation};
        $self->SUPER::select();
}


sub deselect {
    my ($self) = @_;
    return $self->SUPER::deselect(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::deselect');
        $self->{pathAnimation} = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0);
        $self->SUPER::deselect();
}


sub setSelected {
    my ($self, $selected) = @_;
    return $self->SUPER::setSelected(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSelected');
        $self->SUPER::setSelected($selected);
        if ($selected) {
            if ($self->{debug}) {
                $self->{rtsLogHelper} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSLayerSelectedLogHelper'} // java::lang::Object::jload('org::allbinary::game::layer::RTSLayerSelectedLogHelper'))->getInstance();
            }
            $self->{rtsLayer2LogHelper} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSLayer2SelectedLogHelper'} // java::lang::Object::jload('org::allbinary::game::layer::RTSLayer2SelectedLogHelper'))->getInstance();
        } else {
            if ($self->{debug}) {
                $self->{rtsLogHelper} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSLayerLogHelper'} // java::lang::Object::jload('org::allbinary::game::layer::RTSLayerLogHelper'))->getInstance();
            }
            $self->{rtsLayer2LogHelper} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSLayer2LogHelper'} // java::lang::Object::jload('org::allbinary::game::layer::RTSLayer2LogHelper'))->getInstance();
        }
}


# throws Exception
sub setClosestGeographicMapCellHistory {
    my ($self, $pathsList) = @_;
    return $self->SUPER::setClosestGeographicMapCellHistory(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setClosestGeographicMapCellHistory');
        $self->{rtsLogHelper}->setClosestGeographicMapCellHistory($self, $pathsList);
        my $closestIndex = -1;
        my $shortestDistance = 2147483647;
        my $currentDistance = 2147483647;
        for (my $index = (((($pathsList->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $geographicMapCellPositionBasicArrayList = $pathsList->get($index);
            my $geographicMapCellPosition = $geographicMapCellPositionBasicArrayList->get((((($geographicMapCellPositionBasicArrayList->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
            $currentDistance = $self->{layerDistanceUtil_pUnitLayer}->getDistanceAt($self, $geographicMapCellPosition->getMidPoint());
            if ($currentDistance < $shortestDistance) {
                $shortestDistance = $currentDistance;
                $closestIndex = $index;
            }
        }
        if ($closestIndex >= 0) {
            my $geographicMapCellPositionBasicArrayList = $pathsList->get($closestIndex);
            my $geographicMapCellPosition = $geographicMapCellPositionBasicArrayList->get(0);
            $self->teleportTo($geographicMapCellPosition);
        }
}


# throws Exception
sub init {
    my ($self, $geographicMapCellHistory, $geographicMapCellPositionBasicArrayList) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellHistory')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::init');
        $geographicMapCellHistory->trackAll($geographicMapCellPositionBasicArrayList);
}


sub onMovement {
    my ($self, $trackingEvent) = @_;
    return $self->SUPER::onMovement(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::tracking::TrackingEvent'))) && __PACKAGE__->can('SUPER::onMovement');
        try {
            my $layerInterface = $trackingEvent->getLayerInterface();
            if (!java::lang::Object::jsame(do { my $jc = $layerInterface->getGroupInterface()->[0]; $jc }, $self->getGroupInterface()->[0])
            ) {
                $self->getUnitWaypointBehavior()->getPossibleTargetList()->add($layerInterface);
                $layerInterface->onMovementFound($self->getTrackingEvent());
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "onMovement", $e);
            } else { die $jexception; }}
}


# throws Exception
sub onMovementFound {
    my ($self, $trackingEvent) = @_;
    return $self->SUPER::onMovementFound(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::tracking::TrackingEvent'))) && __PACKAGE__->can('SUPER::onMovementFound');
        my $layerInterface = $trackingEvent->getLayerInterface();
        if (!java::lang::Object::jsame(do { my $jc = $layerInterface->getGroupInterface()->[0]; $jc }, $self->getGroupInterface()->[0])
            ) {
            $self->getUnitWaypointBehavior()->getPossibleTargetList()->add($layerInterface);
        }
}


sub initRangeHack {
    my ($self) = @_;
    return $self->SUPER::initRangeHack(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initRangeHack');
        my $basicWeaponPart = $self->getPartInterfaceArray()->[0];
        my $weaponProperties = $basicWeaponPart->getWeaponProperties();
        $self->{weaponRange} = $weaponProperties->getRange();
        $self->{initRangeAnimation} = ($java::lang::Object::jloaded{'org::allbinary::animation::vector::AdjustedCircleAnimation'} // java::lang::Object::jload('org::allbinary::animation::vector::AdjustedCircleAnimation'))->createW($self->{weaponRange}, $self->{weaponRange}, $self->getWidth(), $self->{basicColorFactory}->{GREEN});
        my $sensorRange = $self->{weaponRange} * $org::allbinary::game::layer::unit::UnitLayer::SENSOR_RANGE_MULTIPLIER;
        $self->{initSensorRangeAnimation} = ($java::lang::Object::jloaded{'org::allbinary::animation::vector::AdjustedCircleAnimation'} // java::lang::Object::jload('org::allbinary::animation::vector::AdjustedCircleAnimation'))->createW($sensorRange, $sensorRange, $self->getWidth(), $self->{basicColorFactory}->{RED});
        $self->getUnitWaypointBehavior()->initRange($self->{weaponRange});
        do { my $jo = $self->{fireTimeHelper}; $jo->{delay} = ((((($weaponProperties->getReloadTime()) & 4294967295) ^ 2147483648) - 2147483648)) };
}


# throws Exception
sub processBuiltTick {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processBuiltTick(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processBuiltTick');
        if (!($self->getHealthInterface()->isAlive())) {
            if ($self->isReadyForExplosion()) {
                my $currentFrame = $self->{destroyAnimationInterface}->getFrame();
                my $size = (((($self->{destroyAnimationInterface}->getSize() - 1) & 4294967295) ^ 2147483648) - 2147483648);
                if ($currentFrame == $size) {
                    if (!($self->getHealthInterface()->isAlive())) {
                        $self->setDestroyed(1);
                    }
                } else {
                    $self->{destroyAnimationInterface}->nextFrame();
                }
            } else {
                $self->setAnimationInterface($self->{destroyAnimationInterface});
                ($java::lang::Object::jloaded{'org::allbinary::media::audio::SecondaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::SecondaryPlayerQueueFactory'))->getInstance()->add(($java::lang::Object::jloaded{'org::allbinary::ag::weapon::media::audio::ExplosionBasicSound'} // java::lang::Object::jload('org::allbinary::ag::weapon::media::audio::ExplosionBasicSound'))->getInstance());
                $self->{shakeListener}->onSmallShakeEvent();
                $self->{vibration}->vibrate($self->{duration}, 0, 0);
                $self->setReadyForExplosion(1);
            }
        } else {
            $self->SUPER::processBuiltTick($allBinaryLayerManager);
        }
        $self->{captionAnimationHelper}->tick();
        $self->getUnitWaypointBehavior()->processTick($allBinaryLayerManager);
}


sub teleportTo {
    my ($self, $geographicMapCellPosition) = @_;
    return $self->SUPER::teleportTo(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::teleportTo');
        my $point = $geographicMapCellPosition->getMidPoint();
        $self->setPosition((((($point->getX() - $self->getHalfWidth()) & 4294967295) ^ 2147483648) - 2147483648), (((($point->getY() - $self->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648), $self->{z});
}


# throws Exception
sub getCurrentGeographicMapCellPosition {
    my ($self) = @_;
    return $self->SUPER::getCurrentGeographicMapCellPosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentGeographicMapCellPosition');
        my $geographicMapCompositeInterface = $self->{allBinaryGameLayerManagerP};
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        my $geographicMapCellPosition = $geographicMapInterface->getCellPositionAtXY((((((0 + $self->{x}) + $self->getHalfWidth()) & 4294967295) ^ 2147483648) - 2147483648), (((((0 + $self->{y}) + $self->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648));
        my $raceTrackGeographicMap = $geographicMapInterface;
        if (!($raceTrackGeographicMap->isValid($geographicMapCellPosition))) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Position is not really on the map: " . ($geographicMapCellPosition // 'null'));
        }
        return $geographicMapCellPosition;
}


# throws Exception
sub fire {
    my ($self, $layerManager, $gameKeyEvent) = @_;
    return $self->SUPER::fire(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::fire');
        if ($self->{fireTimeHelper}->isTimeTNT()) {
            $self->fireAll($layerManager);
        } else {
            $self->reload();
        }
}


# throws Exception
sub left {
    my ($self) = @_;
    return $self->SUPER::left(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::left');
        $self->{initResourceAnimation}->previousRotation();
        $self->{decalAnimation}->previousRotation();
        $self->{rotationAnimationInterfaceP}->previousRotation();
}


# throws Exception
sub right {
    my ($self) = @_;
    return $self->SUPER::right(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::right');
        $self->{initResourceAnimation}->nextRotation();
        $self->{decalAnimation}->nextRotation();
        $self->{rotationAnimationInterfaceP}->nextRotation();
}


sub down {
    my ($self) = @_;
    return $self->SUPER::down(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::down');
        my $velocityProperties = $self->getVehicleProperties()->getVelocityProperties();
        if (!($velocityProperties->isOverXYMaxForwardVelocity())) {
            $self->accelerate($self->{decelerationBasicDecimal});
        }
}


sub up {
    my ($self) = @_;
    return $self->SUPER::up(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::up');
        my $velocityProperties = $self->getVehicleProperties()->getVelocityProperties();
        if (!($velocityProperties->isOverXYMaxForwardVelocity())) {
            $self->accelerate($self->{accelerationBasicDecimal});
        }
}


sub initInputProcessors {
    my ($self) = @_;
    return $self->SUPER::initInputProcessors(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initInputProcessors');
        do { my $ja = $self->{inputProcessorArray}; my $ji = ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::SpecialRightGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::SpecialRightGameInputProcessor'))->new($self) };
        do { my $ja = $self->{inputProcessorArray}; my $ji = ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::SpecialLeftGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::SpecialLeftGameInputProcessor'))->new($self) };
        do { my $ja = $self->{inputProcessorArray}; my $ji = ($javax::microedition::lcdui::Canvas::KEY_NUM0 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM0')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::SpecialFireGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::SpecialFireGameInputProcessor'))->new($self) };
        $self->{inputProcessorArray}->[($javax::microedition::lcdui::Canvas::KEY_POUND // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_POUND'))] = $self->{inputProcessorArray}->[($javax::microedition::lcdui::Canvas::KEY_NUM0 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM0'))];
        do { my $ja = $self->{inputProcessorArray}; my $ji = ($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::SpecialDownGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::SpecialDownGameInputProcessor'))->new($self) };
        do { my $ja = $self->{inputProcessorArray}; my $ji = ($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::SpecialUpGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::special::SpecialUpGameInputProcessor'))->new($self) };
        $self->SUPER::initInputProcessors();
}


# throws Exception
sub processInput {
    my ($self, $layerManager) = @_;
    return $self->SUPER::processInput(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processInput');
        my $list = $self->getGameKeyEventList();
        my $size = $list->size();
        for (my $index = 0; $index < $size; $index++) {
            my $anyType = $list->get($index);
            my $key = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventUtil'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventUtil'))->getKey($anyType);
            $self->{inputProcessorArray}->[$key]->processEvent($layerManager, ($org::allbinary::game::input::event::GameKeyEvent::NONE // java::lang::Object::jstatic('org::allbinary::game::input::event::GameKeyEvent', 'NONE')));
        }
        $list->clear();
        $self->groundFriction();
        $self->move();
}


sub accelerate {
    my ($self, $accelerate) = @_;
    return $self->SUPER::accelerate(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::math::BasicDecimal'))) && __PACKAGE__->can('SUPER::accelerate');
        $self->getVehicleProperties()->getVelocityProperties()->addVelocityi($accelerate->getUnscaled(), $self->{rotationAnimationInterfaceP}->getAngleInfoP()->getAngle(), 90);
}


# throws Exception
sub fireAll {
    my ($self, $layerManager) = @_;
    return $self->SUPER::fireAll(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::fireAll');
        my $angleInfo = $self->{rotationAnimationInterfaceP}->getAngleInfoP();
        my $angle = ((((($angleInfo->getAngle() + $self->{slightAngle}) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{hashtable}->put(($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(1), ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->getAt($angle)->getValue()));
        my $salvoInterface = $self->getPartInterfaceArray()->[0];
        $salvoInterface->process($layerManager, ((int($angle) + 32768) % 65536 - 32768), ((int(90) + 32768) % 65536 - 32768));
}


sub downgrade {
    my ($self) = @_;
    return $self->SUPER::downgrade(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::downgrade');
        if ($self->getLevel() > 1) {
            $self->SUPER::downgrade();
        }
}


sub upgrade {
    my ($self) = @_;
    return $self->SUPER::upgrade(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::upgrade');
        $self->SUPER::upgrade();
        $self->initRangeHack();
}


sub groundFriction {
    my ($self) = @_;
    return $self->SUPER::groundFriction(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::groundFriction');
        my $vehicleFrictionProperties = $self->getVehicleProperties()->getVehicleFrictionProperties();
        $self->getVehicleProperties()->getVehicleFrictionProperties()->friction($self->getVehicleProperties()->getVelocityProperties(), $vehicleFrictionProperties->getTireFrictionNominator());
}


# throws Exception
sub trackTo {
    my ($self, $reason) = @_;
    return $self->SUPER::trackTo(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::trackTo');
        my $waypointBehaviorBase = $self->{waypointBehaviorBase};
        my $nextUnvisitedPathGeographicMapCellPosition = $waypointBehaviorBase->getNextUnvisitedPathGeographicMapCellPosition();
        my $point = $nextUnvisitedPathGeographicMapCellPosition->getMidPoint();
        my $dx = ((((($self->getXP() + $self->getHalfWidth()) - $point->getX()) & 4294967295) ^ 2147483648) - 2147483648);
        my $dy = ((((($self->getYP() + $self->getHalfHeight()) - $point->getY()) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{rtsLogHelper}->trackTo($self, $nextUnvisitedPathGeographicMapCellPosition, $dx, $dy, $reason);
        $self->trackToDXY($dx, $dy);
}


# throws Exception
sub trackToDXY {
    my ($self, $dx, $dy) = @_;
    return $self->SUPER::trackToDXY(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::trackToDXY');
        my $angleOfTarget = 0;
        $self->trackToDXYTargetAngle($dx, $dy, $angleOfTarget);
}


# throws Exception
sub turnTo {
    my ($self, $dx, $dy, $targetAngle) = @_;
    return $self->SUPER::turnTo(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::turnTo');
        my $waypointBehaviorBase = $self->{waypointBehaviorBase};
        my $nextUnvisitedPathGeographicMapCellPosition = $waypointBehaviorBase->getNextUnvisitedPathGeographicMapCellPosition();
        my $evading = 0;
        if (java::lang::Object::jsame($self->getUnitWaypointBehavior()->getSensorAction(), ($java::lang::Object::jloaded{'org::allbinary::game::layer::SensorActionFactory'} // java::lang::Object::jload('org::allbinary::game::layer::SensorActionFactory'))->getInstance()->{EVADE})
            ) {
            $self->{rtsLogHelper}->evade($self);
            $evading = 1;
            $targetAngle = (((($targetAngle + (180)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        my $angleInfo = $self->{rotationAnimationInterfaceP}->getAngleInfoP();
        my $angle = ($java::lang::Object::jloaded{'org::allbinary::math::FrameUtil'} // java::lang::Object::jload('org::allbinary::math::FrameUtil'))->getInstance()->adjustAngleToFrameAngle((((($angleInfo->getAngle() - 270) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{rtsLogHelper}->turnTo($self, $dx, $dy, $angleInfo, $angle, $self->{movementAngle}, $evading, $targetAngle);
        my $gameKeyEventFactory = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance();
        if ($dx == 0 && $dy == 0) {
            $self->{rtsLogHelper}->doneMoving($self);
            return 1;
        } elsif (($self->{movementAngle}->getValue()) == $angle) {
            if ($dx > 0 && java::lang::Object::jsame($self->{movementAngle}, $self->{angleFactory}->{LEFT})
            ) {
                $self->{rtsLogHelper}->movingLeft($self);
                return 0;
            }
            if ($dx < 0 && java::lang::Object::jsame($self->{movementAngle}, $self->{angleFactory}->{RIGHT})
            ) {
                $self->{rtsLogHelper}->movingRight($self);
                return 0;
            }
            if ($dy > 0 && java::lang::Object::jsame($self->{movementAngle}, $self->{angleFactory}->{UP})
            ) {
                $self->{rtsLogHelper}->movingUp($self);
                return 0;
            }
            if ($dy < 0 && java::lang::Object::jsame($self->{movementAngle}, $self->{angleFactory}->{DOWN})
            ) {
                $self->{rtsLogHelper}->movingDown($self);
                return 0;
            }
            $self->{rtsLogHelper}->currentMoveEnded($self);
            if (java::lang::Object::jsame($self->{movementAngle}, $self->{angleFactory}->{LEFT})
             || java::lang::Object::jsame($self->{movementAngle}, $self->{angleFactory}->{RIGHT})
            ) {
                $self->handleDeltalY($dx, $dy);
            } elsif (java::lang::Object::jsame($self->{movementAngle}, $self->{angleFactory}->{UP})
             || java::lang::Object::jsame($self->{movementAngle}, $self->{angleFactory}->{DOWN})
            ) {
                $self->handleDeltalX($dx, $dy);
            }
            return 1;
        } else {
            if (!java::lang::Object::jsame($nextUnvisitedPathGeographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
                if (!java::lang::Object::jsame($self->{steeringInsideGeographicMapCellPosition}, $nextUnvisitedPathGeographicMapCellPosition)
            ) {
                    if (((((abs($dx)) & 4294967295) ^ 2147483648) - 2147483648) > ((((abs($dy)) & 4294967295) ^ 2147483648) - 2147483648) && $dy != 0) {
                        $self->handleDeltalY($dx, $dy);
                    } elsif ($dx != 0) {
                        $self->handleDeltalX($dx, $dy);
                    } else {
                        $self->handleDeltalY($dx, $dy);
                    }
                }
                my $deltaAngle2 = (((($self->{movementAngle}->getValue() - $angle) & 4294967295) ^ 2147483648) - 2147483648);
                if ($deltaAngle2 > 0) {
                    $self->{rtsLogHelper}->rotateRight($self);
                    $self->getGameKeyEventList()->add($gameKeyEventFactory->getInstanceForKey($self, ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'))));
                } else {
                    $self->{rtsLogHelper}->rotateLeft($self);
                    $self->getGameKeyEventList()->add($gameKeyEventFactory->getInstanceForKey($self, ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT'))));
                }
                return 1;
            } else {
                $self->{rtsLogHelper}->noRotation($self);
            }
            return 0;
        }
}


sub handleDeltalX {
    my ($self, $dx, $dy) = @_;
    return $self->SUPER::handleDeltalX(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::handleDeltalX');
        my $waypointBehaviorBase = $self->{waypointBehaviorBase};
        my $nextUnvisitedPathGeographicMapCellPosition = $waypointBehaviorBase->getNextUnvisitedPathGeographicMapCellPosition();
        if ($dx > 0) {
            $self->{movementAngle} = $self->{angleFactory}->{LEFT};
            $self->{steeringInsideGeographicMapCellPosition} = $nextUnvisitedPathGeographicMapCellPosition;
        } else {
            $self->{movementAngle} = $self->{angleFactory}->{RIGHT};
            $self->{steeringInsideGeographicMapCellPosition} = $nextUnvisitedPathGeographicMapCellPosition;
        }
        $self->{rtsLogHelper}->handle($self, $self->{movementAngle});
}


sub handleDeltalY {
    my ($self, $dx, $dy) = @_;
    return $self->SUPER::handleDeltalY(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::handleDeltalY');
        my $waypointBehaviorBase = $self->{waypointBehaviorBase};
        my $nextUnvisitedPathGeographicMapCellPosition = $waypointBehaviorBase->getNextUnvisitedPathGeographicMapCellPosition();
        if ($dy > 0) {
            $self->{movementAngle} = $self->{angleFactory}->{UP};
            $self->{steeringInsideGeographicMapCellPosition} = $nextUnvisitedPathGeographicMapCellPosition;
        } else {
            $self->{movementAngle} = $self->{angleFactory}->{DOWN};
            $self->{steeringInsideGeographicMapCellPosition} = $nextUnvisitedPathGeographicMapCellPosition;
        }
        $self->{rtsLogHelper}->handle($self, $self->{movementAngle});
}


# throws Exception
sub trackToDXYTargetAngle {
    my ($self, $dx, $dy, $targetAngle) = @_;
    return $self->SUPER::trackToDXYTargetAngle(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::trackToDXYTargetAngle');
        my $list = $self->getUnitWaypointBehavior()->getSteeringVisitorList();
        if ($list->size() > 0) {
            for (my $index = (((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
                my $steeringVisitor = $list->get($index);
                my $anyType = $steeringVisitor->visit($self);
                if (!defined($anyType)) {
                    $list->removeAt($index);
                }
            }
            $self->fireOrMove();
        } elsif (!($self->turnTo($dx, $dy, $targetAngle))) {
            $self->fireOrMove();
        }
}


# throws Exception
sub fireOrMove {
    my ($self) = @_;
    return $self->SUPER::fireOrMove(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::fireOrMove');
        my $gameKeyEventFactory = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance();
        if ($self->getUnitWaypointBehavior()->needToMove()) {
            $self->{rtsLayer2LogHelper}->steeringUp($self);
            if ($self->{showMoreCaptionStates} && !($self->{captionAnimationHelper}->isShowing())) {
                $self->{captionAnimationHelper}->update($org::allbinary::game::layer::unit::UnitLayer::MOVE, $self->{basicColorFactory}->{GREEN});
            }
            $self->getGameKeyEventList()->add($gameKeyEventFactory->getInstanceForKey($self, ($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP'))));
        } else {
            $self->{captionAnimationHelper}->update(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{FIRE}, $self->{basicColorFactory}->{RED});
            $self->{rtsLayer2LogHelper}->steeringFireOrStop($self);
            $self->allStop();
            $self->getGameKeyEventList()->add($gameKeyEventFactory->getInstanceForKey($self, ($javax::microedition::lcdui::Canvas::KEY_NUM0 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM0'))));
            ($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEventHandler'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEventHandler'))->getInstance()->fireEvent($self->getTrackingEvent());
        }
}


sub move {
    my ($self) = @_;
    return $self->SUPER::move(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::move');
        try {
            my $velocityProperties = $self->getVehicleProperties()->getVelocityProperties();
            my $velocityXScaled = $velocityProperties->getVelocityXBasicDecimalP()->getScaled();
            my $velocityYScaled = $velocityProperties->getVelocityYBasicDecimalP()->getScaled();
            $self->getUnitWaypointBehavior()->move();
            if ($velocityXScaled != 0 || $velocityYScaled != 0) {
                $self->getUnitWaypointBehavior()->setMoving(1);
                my $geographicMapCompositeInterface = $self->{allBinaryGameLayerManagerP};
                my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
                $self->{layerPartialCellPositionsUtil}->getAllDXY($geographicMapInterface, $self, (((($velocityXScaled) & 4294967295) ^ 2147483648) - 2147483648), (((($velocityYScaled) & 4294967295) ^ 2147483648) - 2147483648), 'org::allbinary::game::layer::unit::UnitLayer'->getPartialpositionlist());
                my $cellPosition = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory'))->getInstance()->getCellPositionWithDrop('org::allbinary::game::layer::unit::UnitLayer'->getPartialpositionlist());
                if (java::lang::Object::jsame($cellPosition, $self->{cellPositionFactory}->{NONE})
            ) {
                    my $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer();
                    my $tiledLayerUtil = ($java::lang::Object::jloaded{'org::allbinary::game::layer::TiledLayerUtil'} // java::lang::Object::jload('org::allbinary::game::layer::TiledLayerUtil'))->getInstance();
                    my $x = (((($self->{x} + (((($velocityXScaled) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
                    my $y = (((($self->{y} + (((($velocityYScaled) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
                    $x = $tiledLayerUtil->keepOnMapX($tiledLayer, $x, $self->getWidth());
                    $y = $tiledLayerUtil->keepOnMapY($tiledLayer, $y, $self->getHeight());
                    $self->setPosition($x, $y, $self->{z});
                } else {
                    my $allbinaryLayer = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory'))->getInstance()->getLayerInterface($cellPosition);
                    $self->getUnitWaypointBehavior()->setMovingFromStopped(0);
                    $self->getUnitWaypointBehavior()->addBuildingChase($allbinaryLayer, $cellPosition);
                }
            }
            if ($self->getUnitWaypointBehavior()->isMoving()) {
                ($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEventHandler'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEventHandler'))->getInstance()->fireEvent($self->getTrackingEvent());
            } else {
                $self->getUnitWaypointBehavior()->setMovingFromStopped(0);
            }
            if ($self->getUnitWaypointBehavior()->isMovingFromStopped() && $self->isVisible()) {
                ($java::lang::Object::jloaded{'org::allbinary::media::audio::SecondaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::SecondaryPlayerQueueFactory'))->getInstance()->add($self->{moveSoundInterface});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "move", $e);
            } else { die $jexception; }}
}


sub allStop {
    my ($self) = @_;
    return $self->SUPER::allStop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::allStop');
        my $velocityProperties = $self->getVehicleProperties()->getVelocityProperties();
        $velocityProperties->getVelocityXBasicDecimalP()->setint(0);
        $velocityProperties->getVelocityYBasicDecimalP()->setint(0);
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        if ($self->isVisible()) {
            $self->SUPER::paint($graphics);
            my $viewPosition = $self->getViewPosition();
            my $viewX = $viewPosition->getX();
            my $viewY = $viewPosition->getY();
            $self->{decalAnimation}->paintXY($graphics, $viewX, $viewY);
            $self->{rangeAnimation}->paintXY($graphics, $viewX, $viewY);
            $self->{sensorRangeAnimation}->paintXY($graphics, $viewX, $viewY);
            $self->{damageFloatersPaintableInterface}->paint($graphics);
            $self->{healthBar}->paint($graphics);
            $self->{captionAnimationHelper}->paintXY($graphics, $viewX, $viewY);
            $self->{pathAnimation}->paintXY($graphics, $viewX, $viewY);
            $self->{resourceAnimation}->paintXY($graphics, $viewX, $viewY);
        }
}


# throws Exception
sub onBuildingEvent {
    my ($self, $event) = @_;
    return $self->SUPER::onBuildingEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSLayerEvent'))) && __PACKAGE__->can('SUPER::onBuildingEvent');
        my $buildingLayer = $event->getRtsLayer();
        $self->getUnitWaypointBehavior()->moveAwayFromBuilding($buildingLayer);
}


sub getVehicleProperties {
    my ($self) = @_;
    return $self->SUPER::getVehicleProperties(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getVehicleProperties');
        return $self->{vehicleProperties};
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


# throws Exception
sub setDestroyed {
    my ($self, $destroyed) = @_;
    return $self->SUPER::setDestroyed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDestroyed');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "setDestroyed");
        $self->SUPER::setDestroyed($destroyed);
        if ($self->isDestroyed()) {
            ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory'))->getInstance($self->getGroupInterface()->[0])->removeListener($self->getUnitWaypointBehavior());
            ($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEventHandler'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEventHandler'))->getInstance()->removeListener($self);
            ($java::lang::Object::jloaded{'org::allbinary::game::layer::building::event::BuildingEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::building::event::BuildingEventHandler'))->getInstance()->removeListener($self);
            if (!($self->getHealthInterface()->isAlive())) {
                my $damage = $self->getHealthInterface()->getMaxHealth();
                if ($damage > 10) {
                    ($java::lang::Object::jloaded{'org::allbinary::media::audio::SecondaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::SecondaryPlayerQueueFactory'))->getInstance()->add(($java::lang::Object::jloaded{'org::allbinary::ag::weapon::media::audio::ExplosionBasicSound'} // java::lang::Object::jload('org::allbinary::ag::weapon::media::audio::ExplosionBasicSound'))->getInstance());
                    if ($damage < 100) {
                        $self->{shakeListener}->onSmallShakeEvent();
                        $self->{vibration}->vibrate($self->{duration}, 0, 0);
                    } elsif ($damage < 1000) {
                        $self->{shakeListener}->onMediumShakeEvent();
                        $self->{vibration}->vibrate((((($self->{duration} * 2) & 4294967295) ^ 2147483648) - 2147483648), 0, 0);
                    } elsif ($damage < 3000) {
                        $self->{shakeListener}->onLargeShakeEvent();
                        $self->{vibration}->vibrate((((($self->{duration} * 4) & 4294967295) ^ 2147483648) - 2147483648), 0, 0);
                    }
                }
            }
        }
}


sub getLoad {
    my ($self) = @_;
    return $self->SUPER::getLoad(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLoad');
        return $self->{resourceLoad};
}


# throws Exception
sub clearResourceAnimation {
    my ($self) = @_;
    return $self->SUPER::clearResourceAnimation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clearResourceAnimation');
        $self->{resourceAnimation} = ($java::lang::Object::jloaded{'org::allbinary::animation::NullIndexedAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullIndexedAnimationFactory'))->getFactoryInstance()->getInstance(0);
}


# throws Exception
sub setLoad {
    my ($self, $resource) = @_;
    return $self->SUPER::setLoad(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setLoad');
        if ($resource > 0) {
            $self->{resourceAnimation} = $self->{initResourceAnimation};
        } else {
            $self->clearResourceAnimation();
        }
        $self->{resourceLoad} = $resource;
}


sub addLoad {
    my ($self, $resource) = @_;
    return $self->SUPER::addLoad(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addLoad');
        $self->{resourceLoad} = (((($self->{resourceLoad} + ($resource)) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws Exception
sub handleCost {
    my ($self, $ownerLayer) = @_;
    return $self->SUPER::handleCost(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::handleCost');
        if ($self->getLoad() > 0) {
            $self->{CAPITAL_EVENT}->setValue($self->getLoad());
            ($java::lang::Object::jloaded{'org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory'} // java::lang::Object::jload('org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory'))->getInstance($ownerLayer->getGroupInterface()->[0])->fireEvent($self->{CAPITAL_EVENT});
            $self->setLoad(0);
        }
}


sub createHudPaintable {
    my ($self) = @_;
    return $self->SUPER::createHudPaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createHudPaintable');
        my $rtsLayerHudPaintable = ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSLayerHudPaintable'} // java::lang::Object::jload('org::allbinary::game::layer::RTSLayerHudPaintable'))->getInstance();
        $rtsLayerHudPaintable->setBasicColorP($self->{allBinaryGameLayerManagerP}->getForegroundBasicColor());
        $rtsLayerHudPaintable->setRtsLayer($self);
        return $rtsLayerHudPaintable;
}


sub getHudPaintable {
    my ($self) = @_;
    return $self->SUPER::getHudPaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHudPaintable');
        my $rtsLayerHudPaintable = ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSLayerHudPaintable'} // java::lang::Object::jload('org::allbinary::game::layer::RTSLayerHudPaintable'))->getInstance();
        return $rtsLayerHudPaintable;
}


sub getType {
    my ($self) = @_;
    return $self->SUPER::getType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getType');
        return 1;
}


sub getStaticType {
    my ($class) = @_;
        return 1;
}


sub getUnitWaypointBehavior {
    my ($self) = @_;
    return $self->SUPER::getUnitWaypointBehavior(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getUnitWaypointBehavior');
        return $self->getWaypointBehavior();
}


sub getTrackingEvent {
    my ($self) = @_;
    return $self->SUPER::getTrackingEvent(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTrackingEvent');
        return $self->{trackingEvent};
}


sub getCaptionAnimationHelper {
    my ($self) = @_;
    return $self->SUPER::getCaptionAnimationHelper(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCaptionAnimationHelper');
        return $self->{captionAnimationHelper};
}


sub isSelfUpgradeable {
    my ($self) = @_;
    return $self->SUPER::isSelfUpgradeable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isSelfUpgradeable');
        return 0;
}


sub getMaxResourceLoad {
    my ($self) = @_;
    return $self->SUPER::getMaxResourceLoad(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMaxResourceLoad');
        return $self->{maxResourceLoad};
}


sub getPartialpositionlist {
    my ($class) = @_;
        return $org::allbinary::game::layer::unit::UnitLayer::partialPositionList;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Canvas ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::ag::weapon::media::audio::ExplosionBasicSound ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::animation::NullIndexedAnimationFactory ();
# lazy: use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::RotationAnimation ();
# lazy: use org::allbinary::animation::caption::CaptionAnimationHelper ();
# lazy: use org::allbinary::animation::caption::CaptionAnimationHelperBase ();
# lazy: use org::allbinary::animation::vector::AdjustedCircleAnimation ();
# lazy: use org::allbinary::direction::Direction ();
# lazy: use org::allbinary::game::combat::damage::DamageFloaters ();
# lazy: use org::allbinary::game::combat::damage::PtsDamageFloaters ();
# lazy: use org::allbinary::game::combat::weapon::WeaponProperties ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFactory ();
# lazy: use org::allbinary::game::graphics::hud::BasicHudFactory ();
# lazy: use org::allbinary::game::health::Health ();
# lazy: use org::allbinary::game::health::HealthBar ();
# lazy: use org::allbinary::game::health::HealthBarTwodAnimation ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::identification::GroupCommonFactory ();
use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::input::event::GameKeyEventFactory ();
# lazy: use org::allbinary::game::input::event::GameKeyEventUtil ();
# lazy: use org::allbinary::game::input::form::VisibleCellPositionsSingleton ();
# lazy: use org::allbinary::game::input::form::WaypointRTSFormInput ();
use org::allbinary::game::layer::AdvancedRTSGameLayer ();
# lazy: use org::allbinary::game::layer::AdvancedRTSProperties ();
use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::game::layer::LayerCaptionResources ();
# lazy: use org::allbinary::game::layer::LinePathRelativeAnimation ();
# lazy: use org::allbinary::game::layer::PathAnimation ();
# lazy: use org::allbinary::game::layer::PathFindingLayerInterface ();
# lazy: use org::allbinary::game::layer::RTSLayer2LogHelper ();
# lazy: use org::allbinary::game::layer::RTSLayer2SelectedLogHelper ();
# lazy: use org::allbinary::game::layer::RTSLayerEvent ();
# lazy: use org::allbinary::game::layer::RTSLayerHudPaintable ();
# lazy: use org::allbinary::game::layer::RTSLayerLogHelper ();
# lazy: use org::allbinary::game::layer::RTSLayerSelectedLogHelper ();
# lazy: use org::allbinary::game::layer::RTSPlayerLayerInterface ();
# lazy: use org::allbinary::game::layer::SelectionHudPaintable ();
# lazy: use org::allbinary::game::layer::SensorActionFactory ();
# lazy: use org::allbinary::game::layer::SteeringVisitor ();
# lazy: use org::allbinary::game::layer::TiledLayerUtil ();
# lazy: use org::allbinary::game::layer::VehicleFrictionProperties ();
# lazy: use org::allbinary::game::layer::VehicleProperties ();
# lazy: use org::allbinary::game::layer::WaypointBehaviorBase ();
# lazy: use org::allbinary::game::layer::building::BuildingLayer ();
# lazy: use org::allbinary::game::layer::building::event::BuildingEventHandler ();
use org::allbinary::game::layer::building::event::BuildingEventListenerInterface ();
# lazy: use org::allbinary::game::layer::capital::event::CapitalEvent ();
# lazy: use org::allbinary::game::layer::capital::event::CapitalEventHandlerFactory ();
# lazy: use org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil ();
# lazy: use org::allbinary::game::layer::special::SpecialDownGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialFireGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialLeftGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialRightGameInputProcessor ();
# lazy: use org::allbinary::game::layer::special::SpecialUpGameInputProcessor ();
# lazy: use org::allbinary::game::layer::waypoint::MultipassNoCacheWaypoint ();
# lazy: use org::allbinary::game::layer::waypoint::NoCacheWaypoint ();
# lazy: use org::allbinary::game::layer::waypoint::WaypointBase ();
# lazy: use org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory ();
# lazy: use org::allbinary::game::multiplayer::layer::RemoteInfo ();
# lazy: use org::allbinary::game::part::weapon::BasicWeaponPart ();
# lazy: use org::allbinary::game::part::weapon::SalvoInterface ();
# lazy: use org::allbinary::game::physics::velocity::VelocityProperties ();
# lazy: use org::allbinary::game::tracking::TrackingEvent ();
# lazy: use org::allbinary::game::tracking::TrackingEventHandler ();
use org::allbinary::game::tracking::TrackingEventListenerInterface ();
# lazy: use org::allbinary::graphics::CellPositionFactory ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::paint::NullPaintable ();
# lazy: use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
use org::allbinary::layer::Layer ();
# lazy: use org::allbinary::layer::LayerInterfaceFactoryInterface ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::math::BasicDecimal ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::math::FrameUtil ();
# lazy: use org::allbinary::math::LayerDistanceUtil ();
# lazy: use org::allbinary::math::NamedAngle ();
# lazy: use org::allbinary::media::audio::AttackSound ();
# lazy: use org::allbinary::media::audio::SecondaryPlayerQueueFactory ();
# lazy: use org::allbinary::media::audio::Sound ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellHistory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::BasicArrayListS ();
# lazy: use org::allbinary::view::ViewPositionBase ();
# lazy: use org::allbinary::game::layer::unit::CollidableUnitBehavior ();
# lazy: use org::allbinary::game::layer::unit::UnitWaypointBehavior2 ();

1;

