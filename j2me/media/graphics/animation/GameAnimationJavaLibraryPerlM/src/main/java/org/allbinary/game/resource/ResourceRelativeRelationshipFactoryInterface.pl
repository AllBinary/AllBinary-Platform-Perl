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
package org::allbinary::game::resource::ResourceRelativeRelationshipFactoryInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::configuration::feature::GameFeatureControlledInterface';



# throws Exception
sub getResourceRelativeRelationshipList {
    my ($self, $resource) = @_;
    return $self->SUPER::getResourceRelativeRelationshipList(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getResourceRelativeRelationshipList');
    die "abstract method getResourceRelativeRelationshipList";
}


# throws Exception
sub addResourceRelativeRelationship {
    my ($self, $resource, $relativeRelationship) = @_;
    return $self->SUPER::addResourceRelativeRelationship(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::RelativeRelationship'))) && __PACKAGE__->can('SUPER::addResourceRelativeRelationship');
    die "abstract method addResourceRelativeRelationship";
}

use org::allbinary::game::configuration::feature::GameFeatureControlledInterface ();
# lazy: use org::allbinary::graphics::RelativeRelationship ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

