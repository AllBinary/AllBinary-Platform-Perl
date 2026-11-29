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

package org::allbinary::graphics::paint::StatePaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::paint::Paintable','org::allbinary::graphics::displayable::StateControlledInterface';



sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub setState {
    my ($self, $state) = @_;
    return $self->SUPER::setState(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setState');
}

use java::lang::Object ();
use org::allbinary::graphics::displayable::StateControlledInterface ();
use org::allbinary::graphics::paint::Paintable ();

1;

