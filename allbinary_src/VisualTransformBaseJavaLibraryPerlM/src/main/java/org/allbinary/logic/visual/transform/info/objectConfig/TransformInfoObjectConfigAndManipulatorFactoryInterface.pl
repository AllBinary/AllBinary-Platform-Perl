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
package org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactoryInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';



# throws Exception
sub getInstance_j3_1 {
    my ($self, $abeClientInformation, $transformInfoInterface, $objectConfigFileAbPath) = @_;
    die "abstract method getInstance";
}


# throws Exception
sub getInstance_j2 {
    my ($self, $abeClientInformation, $transformInfoInterface) = @_;
    die "abstract method getInstance";
}


# throws Exception
sub getInstance_j3_2 {
    my ($self, $abeClientInformation, $transformInfoInterface, $document) = @_;
    die "abstract method getInstance";
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return getInstance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

sub getInstance_j3 {
    my ($invocant, @arguments) = @_;
    return getInstance_j3_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::logic::visual::transform::info::TransformInfoInterface')) && (!defined($arguments[2]) || UNIVERSAL::isa($arguments[2], 'org::allbinary::logic::io::path::AbPath'));
    return getInstance_j3_2($invocant, @arguments);
}

# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::w3c::dom::Document ();

1;

