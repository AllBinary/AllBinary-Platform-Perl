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
package org::allbinary::logic::control::validate::ValidationInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';



# throws Exception
sub isValid {
    my ($self) = @_;
    die "abstract method isValid";
}


# throws Exception
sub toValidationInfoNode {
    my ($self, $document) = @_;
    die "abstract method toValidationInfoNode";
}


# throws Exception
sub toValidationInfoDoc {
    my ($self) = @_;
    die "abstract method toValidationInfoDoc";
}


# throws Exception
sub validationInfo {
    my ($self) = @_;
    die "abstract method validationInfo";
}

# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();

1;

