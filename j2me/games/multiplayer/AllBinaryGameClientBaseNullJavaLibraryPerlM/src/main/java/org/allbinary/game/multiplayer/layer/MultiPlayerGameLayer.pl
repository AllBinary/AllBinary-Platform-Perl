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

package org::allbinary::game::multiplayer::layer::MultiPlayerGameLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer','org::allbinary::game::multiplayer::layer::MultiPlayerGameLayerInterface';



sub new {
    my ($class, $remoteInfo, $groupInterface, $name, $layerInfo, $viewPosition) = @_;
    my $self = $class->SUPER::new($groupInterface, $name, $layerInfo, $viewPosition);
        # super(...) made $self above
    return $self;
}


sub getMultiplayerBehavior {
    my ($self) = @_;
    return $self->SUPER::getMultiplayerBehavior(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMultiplayerBehavior');
        return ($org::allbinary::game::multiplayer::layer::MultiplayerBehavior::NULL_MULTIPLAYER_BEHAVIOR // java::lang::Object::jstatic('org::allbinary::game::multiplayer::layer::MultiplayerBehavior', 'NULL_MULTIPLAYER_BEHAVIOR'));
}


sub setPingInfo {
    my ($self, $show) = @_;
    return $self->SUPER::setPingInfo(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPingInfo');
}


sub setFiring {
    my ($self, $firing) = @_;
    return $self->SUPER::setFiring(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFiring');
}


sub getFiring {
    my ($self) = @_;
    return $self->SUPER::getFiring(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFiring');
        return 0;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::identification::Group ();
use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::view::ViewPositionBase ();
use org::allbinary::game::multiplayer::layer::MultiPlayerGameLayerInterface ();
use org::allbinary::game::multiplayer::layer::MultiplayerBehavior ();

1;

