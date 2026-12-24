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

package org::allbinary::game::layer::pickup::PickupLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer','org::allbinary::game::layer::pickup::PickedUpLayerInterface','org::allbinary::game::layer::pickup::PickupableInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{pickedUpLayerInterfaceFactoryInterface} = ($org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory::NULL_COUNTED_PICKUP_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY'));
    $self->{destroyed} = 0 unless exists $self->{destroyed};
    $self->{animationInterface} = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0);
}


sub new {
    my ($class, $name, $remoteInfo, $total, $pickedUpLayerInterfaceFactoryInterface, $animationInterface, $rectangle, $viewPosition) = @_;
    @{$java::lang::Object::jpre{$class}}{'destroyed'} = (0); my $self = $class->SUPER::new($remoteInfo, ($java::lang::Object::jloaded{'org::allbinary::game::identification::BasicGroupFactory'} // java::lang::Object::jload('org::allbinary::game::identification::BasicGroupFactory'))->getInstance()->{NONE_ARRAY}, $name, $rectangle, $viewPosition);
    _init_fields($self);
        # super(...) made $self above
        $self->setCollidableInferface(($java::lang::Object::jloaded{'org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehaviorFactory'} // java::lang::Object::jload('org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehaviorFactory'))->getInstance()->createBehavior());
        $self->setLayerWidth(10);
        $self->setLayerHeight(10);
        $self->init($pickedUpLayerInterfaceFactoryInterface, $animationInterface);
    return $self;
}


sub init {
    my ($self, $pickedUpLayerInterfaceFactoryInterface, $animationInterface) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::animation::Animation'))) && __PACKAGE__->can('SUPER::init');
        $self->{pickedUpLayerInterfaceFactoryInterface} = $pickedUpLayerInterfaceFactoryInterface;
        $self->{animationInterface} = $animationInterface;
        $self->setDestroyed(0);
}


sub initXYZ {
    my ($self, $x, $y, $z) = @_;
    return $self->SUPER::initXYZ(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::initXYZ');
        $self->setPosition($x, $y, $z);
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        my $viewPosition = $self->getViewPosition();
        my $viewX = $viewPosition->getX();
        my $viewY = $viewPosition->getY();
        $self->{animationInterface}->paintXY($graphics, $viewX, $viewY);
}


sub paintThreed {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintThreed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintThreed');
        my $viewPosition = $self->getViewPosition();
        my $viewX = $viewPosition->getX();
        my $viewY = $viewPosition->getY();
        $self->{animationInterface}->paintThreedXYZ($graphics, $viewX, $viewY, 3);
}


sub getPickedUpLayerInterfaceFactoryInterface {
    my ($self) = @_;
    return $self->SUPER::getPickedUpLayerInterfaceFactoryInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPickedUpLayerInterfaceFactoryInterface');
        return $self->{pickedUpLayerInterfaceFactoryInterface};
}


sub setPickedUp {
    my ($self) = @_;
    return $self->SUPER::setPickedUp(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setPickedUp');
        $self->setDestroyed(1);
}


sub isDestroyed {
    my ($self) = @_;
    return $self->SUPER::isDestroyed(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isDestroyed');
        return $self->{destroyed};
}


sub setDestroyed {
    my ($self, $destroyed) = @_;
    return $self->SUPER::setDestroyed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDestroyed');
        $self->{destroyed} = $destroyed;
        if ($self->isDestroyed()) {
            ($java::lang::Object::jloaded{'org::allbinary::game::combat::destroy::DestroyedLayerProcessor'} // java::lang::Object::jload('org::allbinary::game::combat::destroy::DestroyedLayerProcessor'))->getInstance()->add($self);
        }
}


sub damage {
    my ($self, $damage, $damageType) = @_;
    return $self->SUPER::damage(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::damage');
}


sub getDamage {
    my ($self, $damageType) = @_;
    return $self->SUPER::getDamage(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getDamage');
        return 0;
}


# throws Exception
sub set_jsig_GL {
    my ($self, $gl) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::set');
        my $openGLSurfaceChangedInterface = $self->{animationInterface};
        $openGLSurfaceChangedInterface->set($gl);
}

sub set {
return $_[0]->set_jsig_GL(@_[1..$#_]) if @_ == 2 && (!defined($_[1]) || UNIVERSAL::isa($_[1], 'javax::microedition::khronos::opengles::GL'));
return $_[0]->SUPER::set(@_[1..$#_]) if @_ == 2 && (!defined($_[1]) || UNIVERSAL::isa($_[1], 'org::allbinary::layer::CombatProperties'));
return $_[0]->SUPER::set(@_[1..$#_]) if @_ == 2 && (!defined($_[1]) || UNIVERSAL::isa($_[1], 'org::allbinary::layer::CombatUpdatePlayer'));
    return $_[0]->SUPER::set(@_[1..$#_]) if @_ != 2 && __PACKAGE__->can('SUPER::set');
    return $_[0]->set_jsig_GL(@_[1..$#_]);
}

use java::lang::Object ();
# lazy: use javax::microedition::khronos::opengles::GL ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehaviorFactory ();
# lazy: use org::allbinary::game::combat::destroy::DestroyedLayerProcessor ();
# lazy: use org::allbinary::game::identification::BasicGroupFactory ();
use org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer ();
# lazy: use org::allbinary::game::multiplayer::layer::RemoteInfo ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::image::opengles::OpenGLSurfaceChangedInterface ();
# lazy: use org::allbinary::view::ViewPositionBase ();
use org::allbinary::game::layer::pickup::PickedUpLayerInterface ();
use org::allbinary::game::layer::pickup::PickupableInterface ();
use org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory ();

1;

