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

package org::allbinary::game::layer::RTSLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer','org::allbinary::game::tick::TickableInterface','org::allbinary::game::input::GameInputInterface','org::allbinary::game::input::GameKeyEventSourceInterface','org::allbinary::game::layer::RTSInterface','org::allbinary::game::layer::PathFindingLayerInterface';

our $id = 0;
our $MAIN_INDEX = 0;
our $SECONDARY_INDEX = 1;

sub _init_fields {
    my ($self) = @_;
    $self->{debug} = 1;
    $self->{showMoreCaptionStates} = $self->{debug};
    $self->{inputProcessorArray} = [(undef) x (($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX})];
    $self->{rtsLayer2LogHelper} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSLayer2LogHelper'} // java::lang::Object::jload('org::allbinary::game::layer::RTSLayer2LogHelper'))->getInstance();
    $self->{waypointLogHelperP} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::WaypointLogHelper'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::WaypointLogHelper'))->getInstance();
    $self->{waypoint2LogHelperP} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::Waypoint2LogHelper'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::Waypoint2LogHelper'))->getInstance();
    $self->{waypointRunnableLogHelperP} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::WaypointRunnableLogHelper'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::WaypointRunnableLogHelper'))->getInstance();
    $self->{rtsFormInput} = undef unless exists $self->{rtsFormInput};
    $self->{verticleBuildAnimationInterface} = undef unless exists $self->{verticleBuildAnimationInterface};
    $self->{rangeAnimation} = undef unless exists $self->{rangeAnimation};
    $self->{initRangeAnimation} = undef unless exists $self->{initRangeAnimation};
    $self->{sensorRangeAnimation} = undef unless exists $self->{sensorRangeAnimation};
    $self->{initSensorRangeAnimation} = undef unless exists $self->{initSensorRangeAnimation};
    $self->{baseAnimationInterface} = undef unless exists $self->{baseAnimationInterface};
    $self->{buildFrameTimeHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(50);
    $self->{buildAnimationInterface} = undef unless exists $self->{buildAnimationInterface};
    $self->{animationInterface} = undef unless exists $self->{animationInterface};
    $self->{initAnimationInterface} = undef unless exists $self->{initAnimationInterface};
    $self->{indexedButShouldBeRotationAnimationInterface} = undef unless exists $self->{indexedButShouldBeRotationAnimationInterface};
    $self->{emptyAnimationInterface} = undef unless exists $self->{emptyAnimationInterface};
    $self->{destroyAnimationInterface} = undef unless exists $self->{destroyAnimationInterface};
    $self->{fireTimeHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(700);
    $self->{rootName} = undef unless exists $self->{rootName};
    $self->{hashtable} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
    $self->{BUILD_VALUE} = 63;
    $self->{geographicMapCellPositionAreaBase} = undef unless exists $self->{geographicMapCellPositionAreaBase};
    $self->{healthInterface} = ($org::allbinary::game::health::Health::NULL_HEALTH // java::lang::Object::jstatic('org::allbinary::game::health::Health', 'NULL_HEALTH'));
    $self->{level} = 1;
    $self->{maxLevel} = 1;
    $self->{hackVerticleBuild} = $self->{BUILD_VALUE};
    $self->{slightAngle} = 0;
    $self->{percentCompleteP} = 0 unless exists $self->{percentCompleteP};
    $self->{destroyed} = 0;
    $self->{selected} = 0;
    $self->{rtsLayerUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSLayerUtil'} // java::lang::Object::jload('org::allbinary::game::layer::RTSLayerUtil'))->getInstance();
    $self->{layerDistanceUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::LayerDistanceUtil'} // java::lang::Object::jload('org::allbinary::math::LayerDistanceUtil'))->getInstance();
}


# throws Exception
sub createSimulatedInstance {
    my ($class, $remoteInfo) = @_;
        my $nullAnimationInterfaceFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance();
        my $nullIndexedAnimationInterfaceFactoryInterface = ($java::lang::Object::jloaded{'org::allbinary::animation::NullIndexedAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullIndexedAnimationFactory'))->getFactoryInstance();
        return 'org::allbinary::game::layer::RTSLayer'->new(($org::allbinary::game::multiplayer::layer::RemoteInfo::REMOTE_INFO // java::lang::Object::jstatic('org::allbinary::game::multiplayer::layer::RemoteInfo', 'REMOTE_INFO')), ($java::lang::Object::jloaded{'org::allbinary::game::identification::GroupFactory'} // java::lang::Object::jload('org::allbinary::game::identification::GroupFactory'))->getInstance()->{NULL_GROUP_ARRAY}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($org::allbinary::game::health::Health::NULL_HEALTH // java::lang::Object::jstatic('org::allbinary::game::health::Health', 'NULL_HEALTH')), ($java::lang::Object::jloaded{'org::allbinary::game::input::form::NullRTSFormInputFactory'} // java::lang::Object::jload('org::allbinary::game::input::form::NullRTSFormInputFactory'))->getInstance(), $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, ($java::lang::Object::jloaded{'org::allbinary::animation::NullIndexedAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullIndexedAnimationFactory'))->getFactoryInstance(), ($org::allbinary::graphics::RectangleFactory::SINGLETON // java::lang::Object::jstatic('org::allbinary::graphics::RectangleFactory', 'SINGLETON')), 0, 0, ($java::lang::Object::jloaded{'org::allbinary::game::view::TileLayerPositionIntoViewPosition'} // java::lang::Object::jload('org::allbinary::game::view::TileLayerPositionIntoViewPosition'))->new());
}


sub new {
    my ($class, $remoteInfo, $groupInterface, $rootName, $name, $healthInterface, $rtsFormInput, $animationInterfaceFactoryInterface, $emptyAnimationInterfaceFactoryInterface, $baseAnimationInterfaceFactoryInterface, $buildAnimationInterfaceFactoryInterface, $verticleBuildAnimationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y, $viewPosition) = @_;
    @{$java::lang::Object::jpre{$class}}{'debug', 'showMoreCaptionStates', 'BUILD_VALUE', 'level', 'maxLevel', 'hackVerticleBuild', 'slightAngle', 'percentCompleteP', 'destroyed', 'selected'} = (0, 0, 0, 0, 0, 0, 0, 0, 0, 0); my $self = $class->SUPER::new($remoteInfo, $groupInterface, $name, $rectangle, $viewPosition);
    _init_fields($self);
        # super(...) made $self above
        $self->initInputProcessors();
        $self->{rootName} = $rootName;
        $self->{healthInterface} = $healthInterface;
        $self->{rtsFormInput} = $rtsFormInput;
        $self->setPosition($x, $y, $self->{z});
        $self->{verticleBuildAnimationInterface} = $verticleBuildAnimationInterfaceFactoryInterface->getInstance(0);
        $self->{buildAnimationInterface} = $buildAnimationInterfaceFactoryInterface->getInstance(0);
        $self->{baseAnimationInterface} = $baseAnimationInterfaceFactoryInterface->getInstance(0);
        $self->{emptyAnimationInterface} = $emptyAnimationInterfaceFactoryInterface->getInstance(0);
        $self->{indexedButShouldBeRotationAnimationInterface} = $animationInterfaceFactoryInterface->getInstance(0);
        $self->{initAnimationInterface} = $self->{indexedButShouldBeRotationAnimationInterface};
        $self->{destroyAnimationInterface} = $proceduralAnimationInterfaceFactoryInterface->getInstanceAnimation($self->{indexedButShouldBeRotationAnimationInterface});
        my $animation = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0);
        $self->{rangeAnimation} = $animation;
        $self->{initRangeAnimation} = $animation;
        $self->{sensorRangeAnimation} = $animation;
        $self->{initSensorRangeAnimation} = $animation;
        $self->{animationInterface} = $self->{initAnimationInterface};
        $self->{geographicMapCellPositionAreaBase} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GeographicMapCellPositionArea'} // java::lang::Object::jload('org::allbinary::game::layer::GeographicMapCellPositionArea'))->new($self);
    return $self;
}


# throws Exception
sub setAllBinaryGameLayerManager {
    my ($self, $allBinaryGameLayerManager) = @_;
    return $self->SUPER::setAllBinaryGameLayerManager(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAllBinaryGameLayerManager');
        $self->SUPER::setAllBinaryGameLayerManager($allBinaryGameLayerManager);
        my $geographicMapCompositeInterface = $self->{allBinaryGameLayerManagerP};
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        my $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer();
        my $viewPosition2 = $self->getViewPosition();
        $viewPosition2->setTiledLayer($tiledLayer);
        $self->updateWaypointBehavior($geographicMapInterface);
}


# throws Exception
sub updateWaypointBehavior {
    my ($self, $geographicMapInterface) = @_;
    return $self->SUPER::updateWaypointBehavior(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap'))) && __PACKAGE__->can('SUPER::updateWaypointBehavior');
        $self->{geographicMapCellPositionAreaBase}->update($geographicMapInterface);
}


# throws Exception
sub construct {
    my ($self, $rtsPlayerLayerInterface) = @_;
    return $self->SUPER::construct(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::construct');
        ($java::lang::Object::jloaded{'org::allbinary::view::event::ViewPositionEventHandler'} // java::lang::Object::jload('org::allbinary::view::event::ViewPositionEventHandler'))->getInstance()->addListener($self);
        $self->{animationInterface} = $self->{buildAnimationInterface};
        $self->{hackVerticleBuild} = 0;
}


sub select {
    my ($self) = @_;
    return $self->SUPER::select(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::select');
        $self->{rangeAnimation} = $self->{initRangeAnimation};
        $self->{sensorRangeAnimation} = $self->{initSensorRangeAnimation};
        $self->setSelected(1);
}


sub deselect {
    my ($self) = @_;
    return $self->SUPER::deselect(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::deselect');
        my $animation = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0);
        $self->{rangeAnimation} = $animation;
        $self->{sensorRangeAnimation} = $animation;
        $self->setSelected(0);
}


sub setSelected {
    my ($self, $selected) = @_;
    return $self->SUPER::setSelected(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSelected');
        $self->{selected} = $selected;
}


sub isSelected {
    my ($self) = @_;
    return $self->SUPER::isSelected(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isSelected');
        return $self->{selected};
}


sub getPercentComplete {
    my ($self) = @_;
    return $self->SUPER::getPercentComplete(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPercentComplete');
        return $self->{percentCompleteP};
}


sub getScrollSelectionForm {
    my ($self) = @_;
    return $self->SUPER::getScrollSelectionForm(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getScrollSelectionForm');
        return ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ScrollSelectionForm'} // java::lang::Object::jload('org::allbinary::graphics::form::ScrollSelectionForm'))->getNullScrollSelectionForm();
}


sub initInputProcessors {
    my ($self) = @_;
    return $self->SUPER::initInputProcessors(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initInputProcessors');
        ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputProcessorUtil'} // java::lang::Object::jload('org::allbinary::game::input::GameInputProcessorUtil'))->init($self->{inputProcessorArray});
}


# throws Exception
sub processBuiltTick {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processBuiltTick(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processBuiltTick');
        $self->{animationInterface} = $self->{indexedButShouldBeRotationAnimationInterface};
}


sub processTick {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processTick(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processTick');
        try {
            if ($self->isCompleted()) {
                $self->processBuiltTick($allBinaryLayerManager);
            } else {
                $self->build();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "processTick", $e);
            } else { die $jexception; }}
}


# throws Exception
sub processInput {
    my ($self, $layerManager) = @_;
    return $self->SUPER::processInput(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processInput');
}


sub reload {
    my ($self) = @_;
    return $self->SUPER::reload(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::reload');
}


sub onMovement {
    my ($self, $trackingEvent) = @_;
    return $self->SUPER::onMovement(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::tracking::TrackingEvent'))) && __PACKAGE__->can('SUPER::onMovement');
}


# throws Exception
sub onMovementFound {
    my ($self, $trackingEvent) = @_;
    return $self->SUPER::onMovementFound(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::tracking::TrackingEvent'))) && __PACKAGE__->can('SUPER::onMovementFound');
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->SUPER::paintFirst($graphics);
        my $viewPosition = $self->getViewPosition();
        my $viewX = $viewPosition->getX();
        my $viewY = $viewPosition->getY();
        $self->getAnimationInterface()->paintXY($graphics, $viewX, $viewY);
}


# throws Exception
sub damage {
    my ($self, $damage, $damageType) = @_;
    return $self->SUPER::damage(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::damage');
}


sub getSourceId {
    my ($self) = @_;
    return $self->SUPER::getSourceId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSourceId');
        return (((($org::allbinary::game::layer::RTSLayer::id) & 4294967295) ^ 2147483648) - 2147483648);
}


sub downgrade {
    my ($self) = @_;
    return $self->SUPER::downgrade(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::downgrade');
        $self->{rtsLayerUtil}->downgrade($self);
}


sub upgrade {
    my ($self) = @_;
    return $self->SUPER::upgrade(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::upgrade');
        $self->{rtsLayerUtil}->upgrade($self);
}


sub isCompleted {
    my ($self) = @_;
    return $self->SUPER::isCompleted(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isCompleted');
        if ($self->{hackVerticleBuild} < $self->{BUILD_VALUE}) {
            return 0;
        } else {
            return 1;
        }
}


# throws Exception
sub build {
    my ($self) = @_;
    return $self->SUPER::build(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::build');
        if ($self->{buildFrameTimeHelper}->isTimeTNT()) {
            $self->{animationInterface} = $self->{buildAnimationInterface};
            $self->{verticleBuildAnimationInterface}->nextFrame();
            (++$self->{hackVerticleBuild} > 2147483647 && ($self->{hackVerticleBuild} = -2147483648));
        }
        $self->{percentCompleteP} = ((((int(((((100 * $self->{hackVerticleBuild}) & 4294967295) ^ 2147483648) - 2147483648) / $self->{BUILD_VALUE})) & 4294967295) ^ 2147483648) - 2147483648);
        $self->getHudPaintable()->updateInfo();
}


sub isSelfUpgradeable {
    my ($self) = @_;
    return $self->SUPER::isSelfUpgradeable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isSelfUpgradeable');
        return 1;
}


sub getCost {
    my ($self) = @_;
    return $self->SUPER::getCost(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCost');
        return $self->{rtsLayerUtil}->getCost($self);
}


sub getDowngradeCost {
    my ($self) = @_;
    return $self->SUPER::getDowngradeCost(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDowngradeCost');
        return $self->{rtsLayerUtil}->getDowngradeCost($self);
}


sub getUpgradeCost {
    my ($self) = @_;
    return $self->SUPER::getUpgradeCost(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getUpgradeCost');
        return $self->{rtsLayerUtil}->getUpgradeCost($self);
}


sub isUpgradeable {
    my ($self) = @_;
    return $self->SUPER::isUpgradeable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isUpgradeable');
        if ($self->getLevel() < $self->getMaxLevel()) {
            return 1;
        } else {
            return 0;
        }
}


sub isDowngradeable {
    my ($self) = @_;
    return $self->SUPER::isDowngradeable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isDowngradeable');
        if ($self->getLevel() > 1) {
            return 1;
        } else {
            return 0;
        }
}


sub getLevel {
    my ($self) = @_;
    return $self->SUPER::getLevel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLevel');
        return $self->{level};
}


sub setLevel {
    my ($self, $level) = @_;
    return $self->SUPER::setLevel(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setLevel');
        $self->{level} = $level;
}


sub getVerticleBuildAnimationInterface {
    my ($self) = @_;
    return $self->SUPER::getVerticleBuildAnimationInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getVerticleBuildAnimationInterface');
        return $self->{verticleBuildAnimationInterface};
}


sub getAnimationInterface {
    my ($self) = @_;
    return $self->SUPER::getAnimationInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimationInterface');
        return $self->{animationInterface};
}


sub setAnimationInterface {
    my ($self, $animationInterface) = @_;
    return $self->SUPER::setAnimationInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::animation::Animation'))) && __PACKAGE__->can('SUPER::setAnimationInterface');
        $self->{animationInterface} = $animationInterface;
}


# throws Exception
sub setTarget {
    my ($self, $targetGameLayer) = @_;
    return $self->SUPER::setTarget(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTarget');
        my $anotherTargetDistance = $self->{layerDistanceUtil}->getDistance($self, $targetGameLayer);
        my $waypointBehaviorBase = $self->getWaypointBehavior();
        $waypointBehaviorBase->setTargetWithDistance($targetGameLayer, $anotherTargetDistance);
}


sub createHudPaintable {
    my ($self) = @_;
    return $self->SUPER::createHudPaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createHudPaintable');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getHudPaintable {
    my ($self) = @_;
    return $self->SUPER::getHudPaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHudPaintable');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getMaxLevel {
    my ($self) = @_;
    return $self->SUPER::getMaxLevel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMaxLevel');
        return $self->{maxLevel};
}


sub setMaxLevel {
    my ($self, $maxLevel) = @_;
    return $self->SUPER::setMaxLevel(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMaxLevel');
        $self->{maxLevel} = $maxLevel;
}


sub getHealthInterface {
    my ($self) = @_;
    return $self->SUPER::getHealthInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHealthInterface');
        return $self->{healthInterface};
}


sub setHealthInterface {
    my ($self, $healthInterface) = @_;
    return $self->SUPER::setHealthInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::health::Health'))) && __PACKAGE__->can('SUPER::setHealthInterface');
        $self->{healthInterface} = $healthInterface;
}


sub getRTSFormInput {
    my ($self) = @_;
    return $self->SUPER::getRTSFormInput(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRTSFormInput');
        return $self->{rtsFormInput};
}


# throws Exception
sub isDestroyed {
    my ($self) = @_;
    return $self->SUPER::isDestroyed(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isDestroyed');
        return $self->{destroyed};
}


# throws Exception
sub setDestroyed {
    my ($self, $destroyed) = @_;
    return $self->SUPER::setDestroyed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDestroyed');
        $self->{destroyed} = $destroyed;
        if ($self->isDestroyed()) {
            ($java::lang::Object::jloaded{'org::allbinary::game::combat::destroy::DestroyedLayerProcessor'} // java::lang::Object::jload('org::allbinary::game::combat::destroy::DestroyedLayerProcessor'))->getInstance()->add($self);
            ($java::lang::Object::jloaded{'org::allbinary::view::event::ViewPositionEventHandler'} // java::lang::Object::jload('org::allbinary::view::event::ViewPositionEventHandler'))->getInstance()->removeListener($self);
        }
}


sub getEndGeographicMapCellPositionList {
    my ($self) = @_;
    return $self->SUPER::getEndGeographicMapCellPositionList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getEndGeographicMapCellPositionList');
        return $self->{geographicMapCellPositionAreaBase}->getOccupyingGeographicMapCellPositionList();
}


sub getGeographicMapCellPositionArea {
    my ($self) = @_;
    return $self->SUPER::getGeographicMapCellPositionArea(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGeographicMapCellPositionArea');
        return $self->{geographicMapCellPositionAreaBase};
}


sub shouldHandleStartSameAsEnd {
    my ($self) = @_;
    return $self->SUPER::shouldHandleStartSameAsEnd(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::shouldHandleStartSameAsEnd');
        return 1;
}


# throws Exception
sub handleCost {
    my ($self, $ownerLayer) = @_;
    return $self->SUPER::handleCost(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::handleCost');
}


sub getWaypointBehavior {
    my ($self) = @_;
    return $self->SUPER::getWaypointBehavior(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWaypointBehavior');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getParentLayer {
    my ($self) = @_;
    return $self->SUPER::getParentLayer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getParentLayer');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getRTSLayer2LogHelper {
    my ($self) = @_;
    return $self->SUPER::getRTSLayer2LogHelper(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRTSLayer2LogHelper');
        return $self->{rtsLayer2LogHelper};
}


sub getWaypointLogHelper {
    my ($self) = @_;
    return $self->SUPER::getWaypointLogHelper(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWaypointLogHelper');
        return $self->{waypointLogHelperP};
}


sub getWaypoint2LogHelper {
    my ($self) = @_;
    return $self->SUPER::getWaypoint2LogHelper(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWaypoint2LogHelper');
        return $self->{waypoint2LogHelperP};
}


sub getWaypointRunnableLogHelper {
    my ($self) = @_;
    return $self->SUPER::getWaypointRunnableLogHelper(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWaypointRunnableLogHelper');
        return $self->{waypointRunnableLogHelperP};
}


sub shouldAddWaypointFromBuilding {
    my ($self) = @_;
    return $self->SUPER::shouldAddWaypointFromBuilding(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::shouldAddWaypointFromBuilding');
        return 0;
}


sub getCaptionAnimationHelper {
    my ($self) = @_;
    return $self->SUPER::getCaptionAnimationHelper(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCaptionAnimationHelper');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub isShowMoreCaptionStates {
    my ($self) = @_;
    return $self->SUPER::isShowMoreCaptionStates(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isShowMoreCaptionStates');
        return $self->{showMoreCaptionStates};
}


# throws Exception
sub init {
    my ($self, $geographicMapCellHistory, $geographicMapCellPositionBasicArrayList) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellHistory')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::init');
}


# throws Exception
sub getCurrentGeographicMapCellPosition {
    my ($self) = @_;
    return $self->SUPER::getCurrentGeographicMapCellPosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentGeographicMapCellPosition');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub getTopLeftGeographicMapCellPosition {
    my ($self) = @_;
    return $self->SUPER::getTopLeftGeographicMapCellPosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTopLeftGeographicMapCellPosition');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getMoveOutOfBuildAreaPath {
    my ($self, $geographicMapCellPosition) = @_;
    return $self->SUPER::getMoveOutOfBuildAreaPath(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::getMoveOutOfBuildAreaPath');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub setClosestGeographicMapCellHistory {
    my ($self, $pathsList) = @_;
    return $self->SUPER::setClosestGeographicMapCellHistory(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setClosestGeographicMapCellHistory');
}


sub teleportTo {
    my ($self, $geographicMapCellPosition) = @_;
    return $self->SUPER::teleportTo(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::teleportTo');
}


# throws Exception
sub setLoad {
    my ($self, $resource) = @_;
    return $self->SUPER::setLoad(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setLoad');
}


# throws Exception
sub getSurroundingGeographicMapCellPositionList {
    my ($self) = @_;
    return $self->SUPER::getSurroundingGeographicMapCellPositionList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSurroundingGeographicMapCellPositionList');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub trackTo {
    my ($self, $reason) = @_;
    return $self->SUPER::trackTo(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::trackTo');
}


# throws Exception
sub trackToDXY {
    my ($self, $dx, $dy) = @_;
    return $self->SUPER::trackToDXY(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::trackToDXY');
}


sub isWaypointListEmptyOrOnlyTargets {
    my ($self) = @_;
    return $self->SUPER::isWaypointListEmptyOrOnlyTargets(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isWaypointListEmptyOrOnlyTargets');
        return 0;
}


sub getTrackingEvent {
    my ($self) = @_;
    return $self->SUPER::getTrackingEvent(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTrackingEvent');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub buildingChase {
    my ($self, $allbinaryLayer, $cellPosition) = @_;
    return $self->SUPER::buildingChase(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::buildingChase');
        return 0;
}


sub allStop {
    my ($self) = @_;
    return $self->SUPER::allStop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::allStop');
}


sub getMinStaticType {
    my ($class) = @_;
        return 1;
}


sub getMaxStaticType {
    my ($class) = @_;
        return 4;
}


sub isRTSLayer {
    my ($class, $layerInterface) = @_;
        if ($layerInterface->getType() >= 'org::allbinary::game::layer::RTSLayer'->getMinStaticType() && $layerInterface->getType() <= 'org::allbinary::game::layer::RTSLayer'->getMaxStaticType()) {
            return 1;
        }
        return 0;
}


sub implmentsTickableInterface {
    my ($self) = @_;
    return $self->SUPER::implmentsTickableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::implmentsTickableInterface');
        return 1;
}


sub implmentsGameInputInterface {
    my ($self) = @_;
    return $self->SUPER::implmentsGameInputInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::implmentsGameInputInterface');
        return 1;
}


sub getRootName {
    my ($self) = @_;
    return $self->SUPER::getRootName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRootName');
        return $self->{rootName};
}


sub getRotationAnimationInterface {
    my ($self) = @_;
    return $self->SUPER::getRotationAnimationInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRotationAnimationInterface');
        return $self->{indexedButShouldBeRotationAnimationInterface};
}


sub setFrame {
    my ($self, $index) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        $self->getRotationAnimationInterface()->setFrame($index);
}


sub setRotationAnimationInterface {
    my ($self, $rotationAnimationInterface) = @_;
    return $self->SUPER::setRotationAnimationInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::animation::RotationAnimation'))) && __PACKAGE__->can('SUPER::setRotationAnimationInterface');
        $self->{indexedButShouldBeRotationAnimationInterface} = $rotationAnimationInterface;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::input::form::RTSFormInput ();
use org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::animation::NullIndexedAnimationFactory ();
# lazy: use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::RotationAnimation ();
# lazy: use org::allbinary::animation::caption::CaptionAnimationHelperBase ();
# lazy: use org::allbinary::game::combat::destroy::DestroyedLayerProcessor ();
use org::allbinary::game::health::Health ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::identification::GroupFactory ();
use org::allbinary::game::input::GameInputInterface ();
# lazy: use org::allbinary::game::input::GameInputProcessor ();
# lazy: use org::allbinary::game::input::GameInputProcessorUtil ();
use org::allbinary::game::input::GameKeyEventSourceInterface ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::game::input::form::NullRTSFormInputFactory ();
# lazy: use org::allbinary::game::layer::waypoint::Waypoint2LogHelper ();
# lazy: use org::allbinary::game::layer::waypoint::WaypointLogHelper ();
# lazy: use org::allbinary::game::layer::waypoint::WaypointRunnableLogHelper ();
use org::allbinary::game::tick::TickableInterface ();
# lazy: use org::allbinary::game::tracking::TrackingEvent ();
# lazy: use org::allbinary::game::view::TileLayerPositionIntoViewPosition ();
# lazy: use org::allbinary::graphics::Rectangle ();
use org::allbinary::graphics::RectangleFactory ();
# lazy: use org::allbinary::graphics::form::ScrollSelectionForm ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::view::event::ViewPositionEventHandler ();
use org::allbinary::game::multiplayer::layer::RemoteInfo ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::math::LayerDistanceUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellHistory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::view::ViewPositionBase ();
use org::allbinary::game::layer::RTSInterface ();
use org::allbinary::game::layer::PathFindingLayerInterface ();
# lazy: use org::allbinary::game::layer::RTSLayer2LogHelper ();
# lazy: use org::allbinary::game::layer::GeographicMapCellPositionArea ();
# lazy: use org::allbinary::game::layer::RTSLayerUtil ();

1;

