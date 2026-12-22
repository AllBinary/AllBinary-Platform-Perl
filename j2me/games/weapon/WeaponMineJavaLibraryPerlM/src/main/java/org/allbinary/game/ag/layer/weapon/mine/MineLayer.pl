#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

package org::allbinary::game::ag::layer::weapon::mine::MineLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::weapon::SimpleWeaponLayer';

our $NAME = "MineLayer";

sub _init_fields {
    my ($self) = @_;
    $self->{viewPositionEventHandler} = ($java::lang::Object::jloaded{'org::allbinary::view::event::ViewPositionEventHandler'} // java::lang::Object::jload('org::allbinary::view::event::ViewPositionEventHandler'))->getInstance();
}


sub new {
    my ($class, $viewPosition) = @_;
    my $self = $class->SUPER::new($org::allbinary::game::ag::layer::weapon::mine::MineLayer::NAME, ($org::allbinary::game::multiplayer::layer::RemoteInfo::REMOTE_INFO // java::lang::Object::jstatic('org::allbinary::game::multiplayer::layer::RemoteInfo', 'REMOTE_INFO')), -1, ($java::lang::Object::jloaded{'org::allbinary::physics::movement::NoMovementFactory'} // java::lang::Object::jload('org::allbinary::physics::movement::NoMovementFactory'))->getInstance()->getMovmentInstance(), ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->get(($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources'} // java::lang::Object::jload('org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources'))->getInstance()->{RESOURCE})->getInstance(0), 'org::allbinary::game::layer::weapon::SimpleWeaponLayer'->createDestroyed(), ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO}, 10, 10), $viewPosition);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub initXYZ {
    my ($self, $x, $y, $z) = @_;
    return $self->SUPER::initXYZ(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::initXYZ');
        $self->setPosition((((($x + 5) & 4294967295) ^ 2147483648) - 2147483648), (((($y + 5) & 4294967295) ^ 2147483648) - 2147483648), $z);
        $self->{viewPositionEventHandler}->addListener($self);
        ($java::lang::Object::jloaded{'org::allbinary::media::audio::SecondaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::SecondaryPlayerQueueFactory'))->getInstance()->add(($java::lang::Object::jloaded{'org::allbinary::ag::weapon::media::audio::DropWeaponSound'} // java::lang::Object::jload('org::allbinary::ag::weapon::media::audio::DropWeaponSound'))->getInstance());
}


sub damage {
    my ($self, $damage, $damageType) = @_;
    return $self->SUPER::damage(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::damage');
        $self->{totalDamage} = (((($self->getInitDamage() + 1) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getDamage {
    my ($self, $damageType) = @_;
    return $self->SUPER::getDamage(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getDamage');
        $self->SUPER::getDamage($damageType);
        return $self->getInitDamage();
}


sub setDestroyed {
    my ($self, $destroyed) = @_;
    return $self->SUPER::setDestroyed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDestroyed');
        $self->SUPER::setDestroyed($destroyed);
        if ($self->isDestroyed()) {
            $self->{viewPositionEventHandler}->removeListener($self);
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::ag::weapon::media::audio::DropWeaponSound ();
# lazy: use org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory ();
use org::allbinary::game::layer::weapon::SimpleWeaponLayer ();
use org::allbinary::game::multiplayer::layer::RemoteInfo ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::media::audio::SecondaryPlayerQueueFactory ();
# lazy: use org::allbinary::physics::movement::NoMovementFactory ();
# lazy: use org::allbinary::view::ViewPositionBase ();
# lazy: use org::allbinary::view::event::ViewPositionEventHandler ();
# lazy: use org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources ();

1;

