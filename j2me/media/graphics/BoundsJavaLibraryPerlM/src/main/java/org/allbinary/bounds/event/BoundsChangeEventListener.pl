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
package org::allbinary::bounds::event::BoundsChangeEventListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::EventListenerInterface';



sub onBoundsChangeEvent {
    my ($self, $boundsChangeEvent) = @_;
    return $self->SUPER::onBoundsChangeEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onBoundsChangeEvent');
    die "abstract method onBoundsChangeEvent";
}

use org::allbinary::logic::util::event::EventListenerInterface ();

1;

