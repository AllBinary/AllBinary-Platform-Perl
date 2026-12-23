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
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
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
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append(java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'TRYING'));
            $stringBuffer->appendint($self->getServer());
            $stringBuffer->append(java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'SEP'));
            $stringBuffer->append($server);
            $self->{logUtil}->putF((($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START_LABEL} // 'null') . (java::lang::Object::jstring($stringBuffer) // 'null'), $self, $self->{commonStrings}->{GET});
            my $param = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $xmlRpcClient = ($java::lang::Object::jloaded{'org::apache::xmlrpc::XmlRpcClient'} // java::lang::Object::jload('org::apache::xmlrpc::XmlRpcClient'))->new($server);
            $self->setClient($xmlRpcClient);
            $xmlRpcClient->setBasicAuthentication(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
            my $hashtable = $self->getClientInfo()->toHashtable();
            $self->{logUtil}->putF((java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'CLIENT_INFO') // 'null') . (java::lang::Object::jstring($hashtable) // 'null'), $self, $self->{commonStrings}->{GET});
            $param->add($hashtable);
            my $result = $xmlRpcClient->executeWithCrypt($self->getRemoteMethod(), $param, $cryptInterface);
            $self->{logUtil}->putF((java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'RESULT') // 'null') . (java::lang::Object::jstring($result) // 'null'), $self, $self->{commonStrings}->{GET});
            my $resultHashtable = $result;
            if (!(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::AbeClientLicense'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::AbeClientLicense'))->hasRequiredKeys($resultHashtable))) {
                $self->{logUtil}->putF(java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'INVALID'), $self, $self->{commonStrings}->{GET});
                return $self->tryAnother($anyType);
            }
            my $abeLicenseInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::AbeClientLicense'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::AbeClientLicense'))->new($resultHashtable);
            $self->{logUtil}->putF(($self->{commonStrings}->{END} // 'null') . (java::lang::Object::jstring($stringBuffer) // 'null'), $self, $self->{commonStrings}->{GET});
            $org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient::isOnline = 1;
            return $abeLicenseInterface;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::io::IOException')) { my $e = $jexception;
            $self->{logUtil}->put(java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'EXCEPTION_IN_CLIENT'), $self, $self->{commonStrings}->{GET}, $e);
            $self->{logUtil}->putF((java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'TRYING_OTHER_SERVERS') // 'null') . (($java::lang::Object::jloaded{'org::allbinary::logic::java::exception::ExceptionUtil'} // java::lang::Object::jload('org::allbinary::logic::java::exception::ExceptionUtil'))->getInstance()->getStackTrace($e) // 'null'), $self, $self->{commonStrings}->{GET});
            if (!(java::lang::Object::jmessage($e)->startsWith(java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'HOST_NOT_RESOLVED')))) {
                return $self->tryAnother($anyType);
            } else {
                $org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient::isOnline = 0;
                die java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'HOST_NOT_RESOLVED_MSG'));
            }
            }
            elsif ($jexception->isa('org::apache::xmlrpc::XmlRpcException')) { my $e = $jexception;
            $self->{logUtil}->put(java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'SERVER_REPORTED_ERROR'), $self, $self->{commonStrings}->{GET}, $e);
            return $self->tryAnother($anyType);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put(java::lang::Object::jstatic('org::allbinary::logic::system::security::licensing::client::XmlRpcAbeLicenseRetrievalClient', 'UNKNOWN_ERROR'), $self, $self->{commonStrings}->{GET}, $e);
            return $self->tryAnother($anyType);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# use java::io::IOException ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::init::crypt::jcehelper::CryptInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient ();
# lazy: use org::allbinary::logic::java::exception::ExceptionUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientLicense ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeLicenseInterface ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::apache::xmlrpc::XmlRpcClient ();
# lazy: use org::apache::xmlrpc::XmlRpcException ();

1;

