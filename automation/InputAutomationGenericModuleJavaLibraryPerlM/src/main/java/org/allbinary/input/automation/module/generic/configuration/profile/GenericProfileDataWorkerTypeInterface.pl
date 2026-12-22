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
package org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerTypeInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';



sub getName {
    my ($self) = @_;
    die "abstract method getName";
}


sub setName {
    my ($self, $name) = @_;
    die "abstract method setName";
}


sub toString {
    my ($self) = @_;
    die "abstract method toString";
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    die "abstract method toXmlNode";
}

# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();

1;

