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

package org::allbinary::game::ag::layer::pickup::FallingPickupLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::pickup::PickupLayer','org::allbinary::game::tick::TickableInterface';

our $NAME = "FallingPickupLayer";


sub new {
    my ($class, $remoteInfo) = @_;
    my $self = $class->SUPER::new($org::allbinary::game::ag::layer::pickup::FallingPickupLayer::NAME, $remoteInfo, 0, ($org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory::NULL_COUNTED_PICKUP_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY')), ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0), ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO}, 0, 0), ($java::lang::Object::jloaded{'org::allbinary::view::ViewPosition'} // java::lang::Object::jload('org::allbinary::view::ViewPosition'))->getInstanceD());
        # super(...) made $self above
    return $self;
}


sub processTick {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processTick(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processTick');
        $self->setPosition($self->{x}, (((($self->{y} + 1) & 4294967295) ^ 2147483648) - 2147483648), $self->{z});
}


sub implmentsTickableInterface {
    my ($self) = @_;
    return $self->SUPER::implmentsTickableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::implmentsTickableInterface');
        return 1;
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::NullAnimationFactory ();
use org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory ();
use org::allbinary::game::layer::pickup::PickupLayer ();
# lazy: use org::allbinary::game::multiplayer::layer::RemoteInfo ();
use org::allbinary::game::tick::TickableInterface ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::view::ViewPosition ();

1;

