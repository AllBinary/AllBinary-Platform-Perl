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

package org::allbinary::game::layer::waypoint::WaypointLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::AdvancedRTSGameLayer';



sub new {
    my ($class, $remoteInfo, $parentLayer, $groupInterface, $rootName, $name, $animationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y) = @_;
    my $self = $class->SUPER::new($remoteInfo, $parentLayer, ($java::lang::Object::jloaded{'org::allbinary::game::layer::AdvancedRTSProperties'} // java::lang::Object::jload('org::allbinary::game::layer::AdvancedRTSProperties'))->createProperties(), $groupInterface, $rootName, $name, ($java::lang::Object::jloaded{'org::allbinary::game::health::Health'} // java::lang::Object::jload('org::allbinary::game::health::Health'))->new(1000), ($java::lang::Object::jloaded{'org::allbinary::game::input::form::NullRTSFormInputFactory'} // java::lang::Object::jload('org::allbinary::game::input::form::NullRTSFormInputFactory'))->getInstance(), $animationInterfaceFactoryInterface, $animationInterfaceFactoryInterface, $animationInterfaceFactoryInterface, $animationInterfaceFactoryInterface, $animationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y, ($java::lang::Object::jloaded{'org::allbinary::game::view::TileLayerPositionIntoViewPosition'} // java::lang::Object::jload('org::allbinary::game::view::TileLayerPositionIntoViewPosition'))->new());
        # super(...) made $self above
        $self->setCollidableInferface(($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::CollidableWaypointBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::CollidableWaypointBehavior'))->new(1));
        $self->getWaypointBehavior()->setWaypoint(($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::Waypoint'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::Waypoint'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::media::audio::AttackSound'} // java::lang::Object::jload('org::allbinary::media::audio::AttackSound'))->getInstance()));
        $self->setAnimationInterface($self->{indexedButShouldBeRotationAnimationInterface});
    return $self;
}


sub construct {
    my ($self, $rtsPlayerLayerInterface) = @_;
    return $self->SUPER::construct(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSPlayerLayerInterface'))) && __PACKAGE__->can('SUPER::construct');
        $self->{percentCompleteP} = 100;
        $self->initVisibility($rtsPlayerLayerInterface);
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        if ($self->isVisible()) {
            $self->SUPER::paint($graphics);
        }
}


sub processTick {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processTick(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processTick');
        try {
            $self->{indexedButShouldBeRotationAnimationInterface}->nextFrame();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "processTick", $e);
            } else { die $jexception; }}
}


sub damage {
    my ($self, $damage, $damageType) = @_;
    return $self->SUPER::damage(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::damage');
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
        $self->SUPER::setDestroyed($destroyed);
        if ($self->isDestroyed()) {
            ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::WaypointCellPositionHistory'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::WaypointCellPositionHistory'))->getInstance()->removeLayer($self);
        }
}


sub getType {
    my ($self) = @_;
    return $self->SUPER::getType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getType');
        return 'org::allbinary::game::layer::waypoint::WaypointLayer'->getStaticType();
}


sub getStaticType {
    my ($class) = @_;
        return 4;
}


sub isSelfUpgradeable {
    my ($self) = @_;
    return $self->SUPER::isSelfUpgradeable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isSelfUpgradeable');
        return 0;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::game::health::Health ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::input::form::NullRTSFormInputFactory ();
use org::allbinary::game::layer::AdvancedRTSGameLayer ();
# lazy: use org::allbinary::game::layer::AdvancedRTSProperties ();
# lazy: use org::allbinary::game::layer::PathFindingLayerInterface ();
# lazy: use org::allbinary::game::view::TileLayerPositionIntoViewPosition ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::game::layer::RTSPlayerLayerInterface ();
# lazy: use org::allbinary::game::multiplayer::layer::RemoteInfo ();
# lazy: use org::allbinary::media::audio::AttackSound ();
# lazy: use org::allbinary::game::layer::waypoint::CollidableWaypointBehavior ();
# lazy: use org::allbinary::game::layer::waypoint::Waypoint ();
# lazy: use org::allbinary::game::layer::waypoint::WaypointCellPositionHistory ();

1;

