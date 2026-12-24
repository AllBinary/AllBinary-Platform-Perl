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

package org::allbinary::logic::system::security::licensing::client::AbeLicenseClient;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{MINSERVERS} = 3;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub get {
    my ($self, $abeClientInformation) = @_;
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{GET});
            my $xmlRpcAbeLicenseClient = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient'))->new($abeClientInformation);
            my $abeLicenseInterface = $xmlRpcAbeLicenseClient->get(undef);
            my $licenseId = $abeLicenseInterface->getLicenseId();
            my $servers = $abeLicenseInterface->getServers();
            my $isNewLicenseId = 0;
            my $isBetterServerList = 0;
            my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
            if ($stringValidationUtil->isEmpty($abeClientInformation->getLicenseId()) && !($abeClientInformation->isSameId($licenseId))) {
                $isNewLicenseId = 1;
            }
            if ($servers->size() >= $self->{MINSERVERS} && $abeClientInformation->isLargerOrDifferentServerList($servers)) {
                $isBetterServerList = 1;
            }
            if ($isBetterServerList || $isNewLicenseId) {
                my $initInfo = ($java::lang::Object::jloaded{'org::allbinary::business::init::LicenseInitInfoUtil'} // java::lang::Object::jload('org::allbinary::business::init::LicenseInitInfoUtil'))->getInstance()->read();
                $initInfo->setLicenseId($licenseId);
                $initInfo->setServerList($servers);
                ($java::lang::Object::jloaded{'org::allbinary::business::init::LicenseInitInfoUtil'} // java::lang::Object::jload('org::allbinary::business::init::LicenseInitInfoUtil'))->getInstance()->write($initInfo);
                $abeClientInformation->init();
            }
            $self->{logUtil}->putF($self->{commonStrings}->{END}, $self, $self->{commonStrings}->{GET});
            return $abeLicenseInterface;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::business::init::LicenseInitInfo ();
# lazy: use org::allbinary::business::init::LicenseInitInfoUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeLicenseInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient ();

1;

