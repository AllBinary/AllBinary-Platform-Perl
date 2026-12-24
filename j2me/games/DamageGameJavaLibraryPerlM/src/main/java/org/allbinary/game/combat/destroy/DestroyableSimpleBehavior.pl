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

package org::allbinary::game::combat::destroy::DestroyableSimpleBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::combat::destroy::DestroyableBaseBehavior';


sub _init_fields {
    my ($self) = @_;
    $self->{ownerLayer} = undef unless exists $self->{ownerLayer};
    $self->{destroyed} = 0;
}


sub new {
    my ($class, $ownerLayer) = @_;
    @{$java::lang::Object::jpre{$class}}{'destroyed'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{ownerLayer} = $ownerLayer;
    return $self;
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
            ($java::lang::Object::jloaded{'org::allbinary::game::combat::destroy::DestroyedLayerProcessor'} // java::lang::Object::jload('org::allbinary::game::combat::destroy::DestroyedLayerProcessor'))->getInstance()->add($self->{ownerLayer});
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
use org::allbinary::game::combat::destroy::DestroyableBaseBehavior ();
# lazy: use org::allbinary::game::combat::destroy::DestroyedLayerProcessor ();

1;

