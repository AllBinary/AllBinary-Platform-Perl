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

package org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $configurationName = "DefaultUserConfiguration";


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getInstance_j1_1 {
    my ($class, $document) = @_;
        my $configurationNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::business::user::modules::configuration::UserConfigurationData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::modules::configuration::UserConfigurationData', 'NAME')), $document->getChildNodes());
        return ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::configuration::UserConfigurationView'} // java::lang::Object::jload('org::allbinary::business::user::modules::configuration::UserConfigurationView'))->_new1_1($configurationNode)->getUserConfigurationInterface();
}
BEGIN { *getInstance_jsig_Document = \&getInstance_j1_1; }


# throws Exception
sub getInstance_j1_2 {
    my ($class, $userRole) = @_;
        my $abPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new((($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath() // 'null') . (($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{USERCONFIGURATIONPATH} // 'null'), (substr($org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory::configurationName // 'null', 0) // 'null') . (java::lang::Object::jstring($userRole) // 'null') . (($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP} // 'null') . (($org::allbinary::business::user::modules::configuration::UserConfigurationData::UNCRYPTED_EXTENSION // java::lang::Object::jstatic('org::allbinary::business::user::modules::configuration::UserConfigurationData', 'UNCRYPTED_EXTENSION')) // 'null'));
        my $documentString = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::file::CryptFileReader'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::file::CryptFileReader'))->new(($org::allbinary::business::user::modules::configuration::UserConfigurationData::UNCRYPTED_EXTENSION // java::lang::Object::jstatic('org::allbinary::business::user::modules::configuration::UserConfigurationData', 'UNCRYPTED_EXTENSION')), ($org::allbinary::business::user::modules::configuration::UserConfigurationData::ENCRYPTED_EXTENSION // java::lang::Object::jstatic('org::allbinary::business::user::modules::configuration::UserConfigurationData', 'ENCRYPTED_EXTENSION')))->get($abPath);
        my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($documentString);
        return 'org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory'->getInstance_jsig_Document($document);
}
BEGIN { *getInstance_jsig_UserRole = \&getInstance_j1_2; }


# throws Exception
sub getInstance_j0 {
    my ($class) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::configuration::UserConfiguration'} // java::lang::Object::jload('org::allbinary::business::user::modules::configuration::UserConfiguration'))->new();
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

sub getInstance_j1 {
    my ($invocant, @arguments) = @_;
    return getInstance_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::Document'));
    return getInstance_j1_2($invocant, @arguments);
}

use java::lang::Object ();
# lazy: use org::allbinary::business::user::role::UserRole ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::globals::FREEBLISKET_PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::control::crypt::file::CryptFileReader ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::business::user::modules::configuration::UserConfigurationData ();
# lazy: use org::allbinary::business::user::modules::configuration::UserConfigurationView ();
# lazy: use org::allbinary::business::user::modules::configuration::UserConfiguration ();

1;

