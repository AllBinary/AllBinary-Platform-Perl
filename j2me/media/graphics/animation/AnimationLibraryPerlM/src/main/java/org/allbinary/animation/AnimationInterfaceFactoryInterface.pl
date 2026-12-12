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
package org::allbinary::animation::AnimationInterfaceFactoryInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::BasicAnimationInterfaceFactoryInterface';



# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstance');
    die "abstract method getInstance";
}


sub setInitialScale {
    my ($self, $scaleProperties) = @_;
    return $self->SUPER::setInitialScale(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::ScaleProperties'))) && __PACKAGE__->can('SUPER::setInitialScale');
    die "abstract method setInitialScale";
}

# lazy: use org::allbinary::media::ScaleProperties ();
use org::allbinary::animation::BasicAnimationInterfaceFactoryInterface ();

1;

