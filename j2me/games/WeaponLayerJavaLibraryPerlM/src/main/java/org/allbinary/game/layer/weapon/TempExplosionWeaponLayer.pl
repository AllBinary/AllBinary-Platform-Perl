# Generated Code Do Not Modify

package org::allbinary::game::layer::weapon::TempExplosionWeaponLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::weapon::SimpleWeaponLayer';


sub _init_fields {
    my ($self) = @_;
    $self->{weaponProperties} = ($java::lang::Object::jloaded{'org::allbinary::game::combat::weapon::WeaponProperties'} // java::lang::Object::jload('org::allbinary::game::combat::weapon::WeaponProperties'))->new(-1, -1, 0, 1000, ((int(0) + 32768) % 65536 - 32768));
    $self->{timeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(0);
}


sub new {
    my ($class, $name, $movement, $animationInterface, $rectangle, $viewPosition, $timeDelay) = @_;
    my $self = $class->SUPER::new($name, ($org::allbinary::game::multiplayer::layer::RemoteInfo::REMOTE_INFO // java::lang::Object::jstatic('org::allbinary::game::multiplayer::layer::RemoteInfo', 'REMOTE_INFO')), -1, $movement, $animationInterface, 'org::allbinary::game::layer::weapon::SimpleWeaponLayer'->createDestroyed(), $rectangle, $viewPosition);
    _init_fields($self);
        # super(...) made $self above
        $self->{timeDelayHelper}->{delay} = $timeDelay;
    return $self;
}


# throws Exception
sub processTick {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processTick(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processTick');
        if ($self->{timeDelayHelper}->isTime(($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))->getInstance()->{startTime})) {
            $self->getCollidableInferface()->collide($self, $self);
            $self->{totalDamage} = (((($self->getInitDamage() + 1) & 4294967295) ^ 2147483648) - 2147483648);
        }
        $self->SUPER::processTick($allBinaryLayerManager);
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::game::combat::weapon::WeaponProperties ();
use org::allbinary::game::multiplayer::layer::RemoteInfo ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::physics::movement::Movement ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::view::ViewPositionBase ();
use org::allbinary::game::layer::weapon::SimpleWeaponLayer ();

1;

