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
package org::allbinary::game::physics::velocity::VelocityInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::physics::velocity::BasicVelocityInterface';



sub getMaxForwardVelocity {
    my ($self) = @_;
    return $self->SUPER::getMaxForwardVelocity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMaxForwardVelocity');
    die "abstract method getMaxForwardVelocity";
}


sub getMaxReverseVelocity {
    my ($self) = @_;
    return $self->SUPER::getMaxReverseVelocity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMaxReverseVelocity');
    die "abstract method getMaxReverseVelocity";
}


sub limitMaxXYForwardVelocity {
    my ($self) = @_;
    return $self->SUPER::limitMaxXYForwardVelocity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::limitMaxXYForwardVelocity');
    die "abstract method limitMaxXYForwardVelocity";
}


sub limitMaxXYReverseVelocity {
    my ($self) = @_;
    return $self->SUPER::limitMaxXYReverseVelocity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::limitMaxXYReverseVelocity');
    die "abstract method limitMaxXYReverseVelocity";
}


sub limitXYToForwardAndReverseMaxVelocity {
    my ($self) = @_;
    return $self->SUPER::limitXYToForwardAndReverseMaxVelocity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::limitXYToForwardAndReverseMaxVelocity');
    die "abstract method limitXYToForwardAndReverseMaxVelocity";
}


sub limitMaxXYVelocity {
    my ($self, $maxVelocity) = @_;
    return $self->SUPER::limitMaxXYVelocity(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::limitMaxXYVelocity');
    die "abstract method limitMaxXYVelocity";
}


sub setMaxForwardVelocity {
    my ($self, $maxForwardVelocity) = @_;
    return $self->SUPER::setMaxForwardVelocity(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMaxForwardVelocity');
    die "abstract method setMaxForwardVelocity";
}


sub setMaxReverseVelocity {
    my ($self, $maxReverseVelocity) = @_;
    return $self->SUPER::setMaxReverseVelocity(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMaxReverseVelocity');
    die "abstract method setMaxReverseVelocity";
}

use org::allbinary::game::physics::velocity::BasicVelocityInterface ();

1;

