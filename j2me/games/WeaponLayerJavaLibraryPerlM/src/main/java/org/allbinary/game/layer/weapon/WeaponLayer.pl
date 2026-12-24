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

package org::allbinary::game::layer::weapon::WeaponLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer','org::allbinary::game::tick::TickableInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{animationInterface} = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0);
    $self->{initAnimationInterface} = undef unless exists $self->{initAnimationInterface};
    $self->{destroyedAnimationInterface} = undef unless exists $self->{destroyedAnimationInterface};
    $self->{sourceLayerInterface} = ($org::allbinary::layer::AllBinaryLayer::NULL_ALLBINARY_LAYER // java::lang::Object::jstatic('org::allbinary::layer::AllBinaryLayer', 'NULL_ALLBINARY_LAYER'));
    $self->{totalDamage} = 0 unless exists $self->{totalDamage};
    $self->{initDamage} = 0 unless exists $self->{initDamage};
    $self->{destroyed} = 1;
    $self->{scoreableInterface} = ($java::lang::Object::jloaded{'org::allbinary::game::score::NoScoreable'} // java::lang::Object::jload('org::allbinary::game::score::NoScoreable'))->getInstance();
    $self->{movement} = undef unless exists $self->{movement};
    $self->{weaponProperties} = ($org::allbinary::game::combat::weapon::WeaponProperties::NULL_WEAPON_PROPERTIES // java::lang::Object::jstatic('org::allbinary::game::combat::weapon::WeaponProperties', 'NULL_WEAPON_PROPERTIES'));
    $self->{multiPlayerType} = 0 unless exists $self->{multiPlayerType};
    $self->{collidableWeaponBehavior} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::weapon::CollidableWeaponBehavior'} // java::lang::Object::jload('org::allbinary::game::layer::weapon::CollidableWeaponBehavior'))->getNullInstance();
}


sub new {
    my ($class, $name, $remoteInfo, $multiPlayerType, $movement, $animationInterface, $destroyedAnimationInterface, $rectangle, $viewPosition) = @_;
    @{$java::lang::Object::jpre{$class}}{'totalDamage', 'initDamage', 'destroyed', 'multiPlayerType'} = (0, 0, 0, 0); my $self = $class->SUPER::new($remoteInfo, ($java::lang::Object::jloaded{'org::allbinary::game::identification::BasicGroupFactory'} // java::lang::Object::jload('org::allbinary::game::identification::BasicGroupFactory'))->getInstance()->{NONE_ARRAY}, $name, $rectangle, $viewPosition);
    _init_fields($self);
        # super(...) made $self above
        $self->{initAnimationInterface} = $animationInterface;
        $self->setAnimationInterface($animationInterface);
        $self->{destroyedAnimationInterface} = $destroyedAnimationInterface;
        $self->{movement} = $movement;
        $self->{multiPlayerType} = $multiPlayerType;
    return $self;
}


sub setCollidableInferface {
    my ($self, $collidableInferface) = @_;
    return $self->SUPER::setCollidableInferface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::collision::CollidableBaseBehavior'))) && __PACKAGE__->can('SUPER::setCollidableInferface');
        $self->SUPER::setCollidableInferface($collidableInferface);
        $self->{collidableWeaponBehavior} = $self->getCollidableInferface();
}


# throws Exception
sub initXYZ {
    my ($self, $x, $y, $z) = @_;
    return $self->SUPER::initXYZ(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::initXYZ');
        $self->{x} = $x;
        $self->{y} = $y;
        $self->{z} = $z;
}


# throws Exception
sub init {
    my ($self, $sourceLayerInterface, $angle, $otherAngle, $weaponProperties, $scoreable) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 6 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::game::combat::weapon::WeaponProperties')) || (defined($_[5]) && !UNIVERSAL::isa($_[5], 'org::allbinary::game::score::ScoreableInterface'))) && __PACKAGE__->can('SUPER::init');
        $self->setWeaponPropertiesP($weaponProperties);
        $self->setReadyForExplosion(0);
        $self->setAnimationInterface($self->getInitAnimationInterfaceP());
        $self->setOwnerLayerInterface($sourceLayerInterface);
        $self->{collidableWeaponBehavior}->init($sourceLayerInterface);
        $self->setGroupInterfaces();
        if (defined($scoreable)) {
            $self->{scoreableInterface} = $scoreable;
        }
        $self->{totalDamage} = 0;
        $self->{initDamage} = $weaponProperties->getDamage();
        $self->setDestroyed(0);
        $self->{movement}->init($weaponProperties->getSpeed(), $angle, $otherAngle);
}


sub setGroupInterfaces {
    my ($self) = @_;
    return $self->SUPER::setGroupInterfaces(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setGroupInterfaces');
        my $basicGroupFactory = ($java::lang::Object::jloaded{'org::allbinary::game::identification::BasicGroupFactory'} // java::lang::Object::jload('org::allbinary::game::identification::BasicGroupFactory'))->getInstance();
        if (java::lang::Object::jsame($self->{sourceLayerInterface}->getGroupInterface()->[0], $basicGroupFactory->{ENEMY})
            ) {
            $self->setGroupInterface($basicGroupFactory->{ENEMY_ARRAY});
        } else {
            $self->setGroupInterface($self->{sourceLayerInterface}->getGroupInterface());
        }
}


# throws Exception
sub processTick {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processTick(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processTick');
        if ($self->isExhausted() && !($self->isDestroyed())) {
            if ($self->isReadyForExplosion()) {
                my $indexedAnimationInterface = $self->getAnimationInterface();
                my $currentFrame = $indexedAnimationInterface->getFrame();
                if ($currentFrame < (((($indexedAnimationInterface->getAnimationSize() - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                    $indexedAnimationInterface->nextFrame();
                } else {
                    $self->setDestroyed(1);
                }
            } else {
                my $collidableWeaponBehavior = $self->getCollidableInferface();
                if ($collidableWeaponBehavior->isCollided()) {
                    $self->setAnimationInterface($self->{destroyedAnimationInterface});
                    $self->getMovement()->stop();
                    $self->setReadyForExplosion(1);
                } else {
                    $self->setDestroyed(1);
                }
            }
        }
        $self->{movement}->process($self);
        $self->{totalDamage} = (((((0 + $self->{totalDamage}) + ($self->{weaponProperties}->getDissipation())) & 4294967295) ^ 2147483648) - 2147483648);
}


sub isDestroyed {
    my ($self) = @_;
    return $self->SUPER::isDestroyed(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isDestroyed');
        return $self->{destroyed};
}


sub damage {
    my ($self, $damage, $damageType) = @_;
    return $self->SUPER::damage(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::damage');
        $self->{totalDamage} = (((($self->{totalDamage} + ((((($damage * $damage) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
}


sub givePoints {
    my ($self, $total) = @_;
    return $self->SUPER::givePoints(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::givePoints');
        $self->{scoreableInterface}->addPoints(((((($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationUtil'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationUtil'))->getInstance()->getCompetitionValue() * $total) & 4294967295) ^ 2147483648) - 2147483648));
}


sub isExhausted {
    my ($self) = @_;
    return $self->SUPER::isExhausted(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isExhausted');
        if ((0 + $self->{totalDamage}) > $self->getInitDamage() || $self->{totalDamage} < 0) {
            return 1;
        } else {
            return 0;
        }
}


sub getDamage {
    my ($self, $damageType) = @_;
    return $self->SUPER::getDamage(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getDamage');
        if (!($self->isExhausted())) {
            my $total = (((($self->getInitDamage() - $self->{totalDamage}) & 4294967295) ^ 2147483648) - 2147483648);
            $self->givePoints($total);
            return $total;
        }
        return 0;
}


sub setDestroyed {
    my ($self, $destroyed) = @_;
    return $self->SUPER::setDestroyed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDestroyed');
        $self->{destroyed} = $destroyed;
        if ($self->isDestroyed()) {
            $self->{scoreableInterface} = ($java::lang::Object::jloaded{'org::allbinary::game::score::NoScoreable'} // java::lang::Object::jload('org::allbinary::game::score::NoScoreable'))->getInstance();
            ($java::lang::Object::jloaded{'org::allbinary::game::combat::destroy::DestroyedLayerProcessor'} // java::lang::Object::jload('org::allbinary::game::combat::destroy::DestroyedLayerProcessor'))->getInstance()->add($self);
        }
}


sub getInitDamage {
    my ($self) = @_;
    return $self->SUPER::getInitDamage(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInitDamage');
        return $self->{initDamage};
}


sub setAnimationInterface {
    my ($self, $animationInterface) = @_;
    return $self->SUPER::setAnimationInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::animation::Animation'))) && __PACKAGE__->can('SUPER::setAnimationInterface');
        $self->{animationInterface} = $animationInterface;
}


sub getAnimationInterface {
    my ($self) = @_;
    return $self->SUPER::getAnimationInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimationInterface');
        return $self->{animationInterface};
}


sub getInitAnimationInterfaceP {
    my ($self) = @_;
    return $self->SUPER::getInitAnimationInterfaceP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInitAnimationInterfaceP');
        return $self->{initAnimationInterface};
}


sub setInitAnimationInterfaceP {
    my ($self, $initAnimationInterface) = @_;
    return $self->SUPER::setInitAnimationInterfaceP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::animation::Animation'))) && __PACKAGE__->can('SUPER::setInitAnimationInterfaceP');
        $self->{initAnimationInterface} = $initAnimationInterface;
}


sub getDestroyedAnimationInterface {
    my ($self) = @_;
    return $self->SUPER::getDestroyedAnimationInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDestroyedAnimationInterface');
        return $self->{destroyedAnimationInterface};
}


sub getOwnerLayerInterface {
    my ($self) = @_;
    return $self->SUPER::getOwnerLayerInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getOwnerLayerInterface');
        return $self->{sourceLayerInterface};
}


sub setOwnerLayerInterface {
    my ($self, $sourceLayerInterface) = @_;
    return $self->SUPER::setOwnerLayerInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::setOwnerLayerInterface');
        $self->{sourceLayerInterface} = $sourceLayerInterface;
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        my $viewPosition = $self->getViewPosition();
        $self->{animationInterface}->paintXY($graphics, (((($viewPosition->getX() - $self->getHalfWidth()) & 4294967295) ^ 2147483648) - 2147483648), (((($viewPosition->getY() - $self->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648));
}


sub paintThreed {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintThreed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintThreed');
        my $viewPosition = $self->getViewPosition();
        $self->{animationInterface}->paintThreedXYZ($graphics, (((($viewPosition->getX() - $self->getHalfWidth()) & 4294967295) ^ 2147483648) - 2147483648), (((($viewPosition->getY() - $self->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648), (((($viewPosition->getZ() - $self->getHalfDepth()) & 4294967295) ^ 2147483648) - 2147483648));
}


sub getMovement {
    my ($self) = @_;
    return $self->SUPER::getMovement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMovement');
        return $self->{movement};
}


sub setMovement {
    my ($self, $movement) = @_;
    return $self->SUPER::setMovement(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::physics::movement::Movement'))) && __PACKAGE__->can('SUPER::setMovement');
        $self->{movement} = $movement;
}


sub getType {
    my ($self) = @_;
    return $self->SUPER::getType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getType');
        return 'org::allbinary::game::layer::weapon::WeaponLayer'->getStaticType();
}


sub getStaticType {
    my ($class) = @_;
        return 0;
}


sub getMultiPlayerType {
    my ($self) = @_;
    return $self->SUPER::getMultiPlayerType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMultiPlayerType');
        return $self->{multiPlayerType};
}


sub setWeaponPropertiesP {
    my ($self, $weaponProperties) = @_;
    return $self->SUPER::setWeaponPropertiesP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::combat::weapon::WeaponProperties'))) && __PACKAGE__->can('SUPER::setWeaponPropertiesP');
        $self->{weaponProperties} = $weaponProperties;
}


sub getWeaponPropertiesP {
    my ($self) = @_;
    return $self->SUPER::getWeaponPropertiesP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWeaponPropertiesP');
        return $self->{weaponProperties};
}


sub implmentsTickableInterface {
    my ($self) = @_;
    return $self->SUPER::implmentsTickableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::implmentsTickableInterface');
        return 1;
}


# throws Exception
sub set_jsig_GL {
    my ($self, $gl) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::set');
        $self->{initAnimationInterface}->set($gl);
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
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::game::collision::CollidableBaseBehavior ();
# lazy: use org::allbinary::game::combat::destroy::DestroyedLayerProcessor ();
use org::allbinary::game::combat::weapon::WeaponProperties ();
# lazy: use org::allbinary::game::configuration::GameConfigurationUtil ();
# lazy: use org::allbinary::game::identification::BasicGroupFactory ();
use org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer ();
# lazy: use org::allbinary::game::multiplayer::layer::RemoteInfo ();
# lazy: use org::allbinary::game::score::NoScoreable ();
# lazy: use org::allbinary::game::score::ScoreableInterface ();
use org::allbinary::game::tick::TickableInterface ();
# lazy: use org::allbinary::graphics::Rectangle ();
use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::physics::movement::Movement ();
# lazy: use org::allbinary::view::ViewPosition ();
# lazy: use org::allbinary::view::ViewPositionBase ();
# lazy: use org::allbinary::game::layer::weapon::CollidableWeaponBehavior ();

1;

