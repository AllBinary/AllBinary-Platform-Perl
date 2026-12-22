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

package org::allbinary::game::layer::pickup::RaceTrackPickupLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::pickup::PickupLayer';

our $NAME = "RaceTrackPickupLayer";

sub _init_fields {
    my ($self) = @_;
    $self->{viewPositionEventHandler} = ($java::lang::Object::jloaded{'org::allbinary::view::event::ViewPositionEventHandler'} // java::lang::Object::jload('org::allbinary::view::event::ViewPositionEventHandler'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new($NAME, ($org::allbinary::game::multiplayer::layer::RemoteInfo::REMOTE_INFO // java::lang::Object::jstatic('org::allbinary::game::multiplayer::layer::RemoteInfo', 'REMOTE_INFO')), 0, ($org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory::NULL_COUNTED_PICKUP_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY')), ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0), ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO}, 0, 0), ($java::lang::Object::jloaded{'org::allbinary::game::view::TileLayerPositionIntoViewPosition'} // java::lang::Object::jload('org::allbinary::game::view::TileLayerPositionIntoViewPosition'))->new());
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub setTiledLayer {
    my ($self, $tiledLayer) = @_;
    return $self->SUPER::setTiledLayer(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryTiledLayer'))) && __PACKAGE__->can('SUPER::setTiledLayer');
        my $viewPosition = $self->getViewPosition();
        $viewPosition->setTiledLayer($tiledLayer);
        $self->{viewPositionEventHandler}->addListener($self);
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
# lazy: use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::game::identification::BasicGroupFactory ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
use org::allbinary::game::multiplayer::layer::RemoteInfo ();
# lazy: use org::allbinary::game::view::TileLayerPositionIntoViewPosition ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::view::ViewPosition ();
# lazy: use org::allbinary::view::event::ViewPositionEventHandler ();
use org::allbinary::game::layer::pickup::PickupLayer ();
use org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory ();

1;

