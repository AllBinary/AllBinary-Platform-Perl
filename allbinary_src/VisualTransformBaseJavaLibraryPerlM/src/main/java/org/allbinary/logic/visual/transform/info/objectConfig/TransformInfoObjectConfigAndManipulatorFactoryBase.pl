# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactoryBase;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getInstance_j3_1 {
    my ($self, $abeClientInformation, $transformInfoInterface, $objectConfigFileAbPath) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}
BEGIN { *getInstance_jsig_AbeClientInformationInterface_TransformInfoInterface_AbPath = \&getInstance_j3_1; }


# throws Exception
sub getInstance_j2 {
    my ($self, $abeClientInformation, $transformInfoInterface) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub getInstance_j3_2 {
    my ($self, $abeClientInformation, $transformInfoInterface, $document) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}
BEGIN { *getInstance_jsig_AbeClientInformationInterface_TransformInfoInterface_Document = \&getInstance_j3_2; }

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

use java::lang::Object ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactoryInterface ();

1;

