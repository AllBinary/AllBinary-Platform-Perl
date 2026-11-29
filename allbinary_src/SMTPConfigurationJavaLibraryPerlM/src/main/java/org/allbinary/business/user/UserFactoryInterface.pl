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
package org::allbinary::business::user::UserFactoryInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';



# throws Exception
sub getInstance {
    my ($self, $hashMap) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstance');
    die "abstract method getInstance";
}

# use java::io::Serializable ();
use java::util::HashMap ();

1;

