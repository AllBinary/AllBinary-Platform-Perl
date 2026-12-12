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
package org::allbinary::animation::compound::CompoundAnimationInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::AnimationInterface';



sub nextAnimation {
    my ($self) = @_;
    return $self->SUPER::nextAnimation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextAnimation');
    die "abstract method nextAnimation";
}


sub previousAnimation {
    my ($self) = @_;
    return $self->SUPER::previousAnimation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousAnimation');
    die "abstract method previousAnimation";
}


sub setAnimation {
    my ($self, $index) = @_;
    return $self->SUPER::setAnimation(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAnimation');
    die "abstract method setAnimation";
}


sub getCurrentAnimation {
    my ($self) = @_;
    return $self->SUPER::getCurrentAnimation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentAnimation');
    die "abstract method getCurrentAnimation";
}

use org::allbinary::animation::AnimationInterface ();
# lazy: use org::allbinary::animation::IndexedAnimation ();

1;

