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

# Java interface
package org::allbinary::layer::LayerInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::layer::NamedInterface','org::allbinary::graphics::paint::PaintableInterface','org::allbinary::game::identification::GroupInterfaceCompositeInterface','org::allbinary::layer::PositionInterface';



sub getHeight {
    my ($self) = @_;
    return $self->SUPER::getHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHeight');
    die "abstract method getHeight";
}


sub getWidth {
    my ($self) = @_;
    return $self->SUPER::getWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWidth');
    die "abstract method getWidth";
}


sub getHalfHeight {
    my ($self) = @_;
    return $self->SUPER::getHalfHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHalfHeight');
    die "abstract method getHalfHeight";
}


sub getHalfWidth {
    my ($self) = @_;
    return $self->SUPER::getHalfWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHalfWidth');
    die "abstract method getHalfWidth";
}


sub getXP {
    my ($self) = @_;
    return $self->SUPER::getXP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getXP');
    die "abstract method getXP";
}


sub getYP {
    my ($self) = @_;
    return $self->SUPER::getYP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getYP');
    die "abstract method getYP";
}


sub getZP {
    my ($self) = @_;
    return $self->SUPER::getZP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getZP');
    die "abstract method getZP";
}


sub getX2 {
    my ($self) = @_;
    return $self->SUPER::getX2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getX2');
    die "abstract method getX2";
}


sub getY2 {
    my ($self) = @_;
    return $self->SUPER::getY2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getY2');
    die "abstract method getY2";
}


sub getZ2 {
    my ($self) = @_;
    return $self->SUPER::getZ2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getZ2');
    die "abstract method getZ2";
}


sub isVisible {
    my ($self) = @_;
    return $self->SUPER::isVisible(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isVisible');
    die "abstract method isVisible";
}


sub moveDXYZ {
    my ($self, $dx, $dy, $dz) = @_;
    return $self->SUPER::moveDXYZ(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::moveDXYZ');
    die "abstract method moveDXYZ";
}


sub setVisible {
    my ($self, $visible) = @_;
    return $self->SUPER::setVisible(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setVisible');
    die "abstract method setVisible";
}


sub implmentsTickableInterface {
    my ($self) = @_;
    return $self->SUPER::implmentsTickableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::implmentsTickableInterface');
    die "abstract method implmentsTickableInterface";
}


sub implmentsCollidableInterface {
    my ($self) = @_;
    return $self->SUPER::implmentsCollidableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::implmentsCollidableInterface');
    die "abstract method implmentsCollidableInterface";
}


sub implmentsGameInputInterface {
    my ($self) = @_;
    return $self->SUPER::implmentsGameInputInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::implmentsGameInputInterface');
    die "abstract method implmentsGameInputInterface";
}


sub implmentsArtificialIntelligenceCompositeInterface {
    my ($self) = @_;
    return $self->SUPER::implmentsArtificialIntelligenceCompositeInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::implmentsArtificialIntelligenceCompositeInterface');
    die "abstract method implmentsArtificialIntelligenceCompositeInterface";
}


sub getType {
    my ($self) = @_;
    return $self->SUPER::getType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getType');
    die "abstract method getType";
}

use org::allbinary::game::identification::GroupInterfaceCompositeInterface ();
use org::allbinary::graphics::paint::PaintableInterface ();
use org::allbinary::layer::NamedInterface ();
use org::allbinary::layer::PositionInterface ();

1;

