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

package org::allbinary::logic::system::security::licensing::registration::LicenseRegistrationUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub process {
    my ($class, $abeClientInformation, $registrationId) = @_;
        try {
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put((($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START_LABEL} // 'null') . "License Registration", "LicenseRegistrationUtil", $commonStrings->{PROCESS});
            my $registrationConfiguration = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration'))->getInstance();
            $registrationConfiguration->setRegistrationCode($registrationId);
            $registrationConfiguration->write();
            my $hashtable = $abeClientInformation->toHashtable();
            $hashtable->put(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration'))->getInstance()->{NAME}, $registrationId);
            $hashtable->put("message", ($java::lang::Object::jloaded{'org::allbinary::canvas::SpecialMessageUtil'} // java::lang::Object::jload('org::allbinary::canvas::SpecialMessageUtil'))->getInstance()->get());
            ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::registration::XmlRpcRemoteLicenseRegistrationClient'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::registration::XmlRpcRemoteLicenseRegistrationClient'))->new($abeClientInformation)->get($hashtable);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE("License Registration Exception", "LicenseRegistrationUtil", "License Registration", $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::canvas::SpecialMessageUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration ();
# lazy: use org::allbinary::logic::system::security::licensing::registration::XmlRpcRemoteLicenseRegistrationClient ();

1;

