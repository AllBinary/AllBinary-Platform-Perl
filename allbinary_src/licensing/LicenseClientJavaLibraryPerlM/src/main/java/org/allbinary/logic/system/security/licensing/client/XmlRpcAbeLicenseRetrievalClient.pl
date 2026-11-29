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

package org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
}


sub new {
    my ($class, $clientInfo) = @_;
    my $self = $class->SUPER::new($clientInfo, "LicServ.getLicense");
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub get {
    my ($self, $anyType, $cryptInterface) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::init::crypt::jcehelper::CryptInterface'))) && __PACKAGE__->can('SUPER::get');
        try {
            my $server = $self->getClientInfo()->getLicenseServer($self->getServer());
            my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
            $stringBuffer->append(java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'TRYING'));
            $stringBuffer->appendint(int($self->getServer()));
            $stringBuffer->append(java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'SEP'));
            $stringBuffer->append($server);
            $self->{logUtil}->putF('org::allbinary::string::CommonLabels'->getInstance()->{START_LABEL} . java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{GET});
            my $param = 'org::allbinary::util::BasicArrayListD'->new();
            my $xmlRpcClient = 'org::apache::xmlrpc::XmlRpcClient'->new($server);
            $self->setClient($xmlRpcClient);
            $xmlRpcClient->setBasicAuthentication('org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING}, 'org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING});
            my $hashtable = $self->getClientInfo()->toHashtable();
            $self->{logUtil}->putF(java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'CLIENT_INFO') . java::lang::Object::jstring($hashtable), $self, $self->{commonStrings}->{GET});
            $param->add($hashtable);
            my $result = $xmlRpcClient->executeWithCrypt($self->getRemoteMethod(), $param, $cryptInterface);
            $self->{logUtil}->putF(java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'RESULT') . java::lang::Object::jstring($result), $self, $self->{commonStrings}->{GET});
            my $resultHashtable = $result;
            if (!('org::allbinary::logic::system::security::licensing::AbeClientLicense'->hasRequiredKeys($resultHashtable))) {
                $self->{logUtil}->putF(java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'INVALID'), $self, $self->{commonStrings}->{GET});
                return $self->tryAnother($anyType);
            }
            my $abeLicenseInterface = 'org::allbinary::logic::system::security::licensing::AbeClientLicense'->new($resultHashtable);
            $self->{logUtil}->putF($self->{commonStrings}->{END} . java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{GET});
            $self->{isOnline} = 1;
            return $abeLicenseInterface;
        } catch ($e) {
            $self->{logUtil}->put(java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'EXCEPTION_IN_CLIENT'), $self, $self->{commonStrings}->{GET}, $e);
            $self->{logUtil}->putF(java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'TRYING_OTHER_SERVERS') + 'org::allbinary::logic::java::exception::ExceptionUtil'->getInstance()->getStackTrace($e), $self, $self->{commonStrings}->{GET});
            if (!(("" . $e)->startsWith(java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'HOST_NOT_RESOLVED')))) {
                return $self->tryAnother($anyType);
            } else {
                $self->{isOnline} = 0;
                die (java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'HOST_NOT_RESOLVED_MSG'));
            }
        }
}

use java::lang::Object ();
use org::allbinary::logic::string::StringUtil ();
# use java::io::IOException ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::init::crypt::jcehelper::CryptInterface ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient ();
use org::allbinary::logic::java::exception::ExceptionUtil ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
use org::allbinary::logic::system::security::licensing::AbeClientLicense ();
use org::allbinary::logic::system::security::licensing::AbeLicenseInterface ();
use org::allbinary::string::CommonLabels ();
use org::allbinary::util::ABHashtable ();
use org::apache::xmlrpc::XmlRpcClient ();
use org::apache::xmlrpc::XmlRpcException ();

1;

