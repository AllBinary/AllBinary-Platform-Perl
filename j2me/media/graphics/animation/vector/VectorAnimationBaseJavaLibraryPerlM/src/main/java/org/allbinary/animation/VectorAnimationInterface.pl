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
package org::allbinary::animation::VectorAnimationInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::IndexedAnimationInterface','org::allbinary::graphics::color::ColorCompositeInterface';



sub getPoints {
    my ($self, $frame) = @_;
    return $self->SUPER::getPoints(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getPoints');
    die "abstract method getPoints";
}

use org::allbinary::graphics::color::ColorCompositeInterface ();
use org::allbinary::animation::IndexedAnimationInterface ();

1;

