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

package org::allbinary::logic::communication::log::XmlRpcRemoteLogClient;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient';


sub _init_fields {
    my ($self) = @_;
    $self->{noCrypt} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::jcehelper::NoCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::jcehelper::NoCrypt'))->new();
}


sub new {
    my ($class, $clientInfo) = @_;
    my $self = $class->SUPER::new($clientInfo, "SSLLogServ.logUtil");
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub get {
    my ($self, $anyType) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::get');
        try {
            my $param = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $serverUrl = $self->getClientInfo()->getLicenseServer($self->getServer());
            my $index = rindex($serverUrl, "/");
            $serverUrl = ((($index + 1) <= length($serverUrl) && ($index + 1) >= 0 ? substr($serverUrl, 0, ($index + 1)) : java::lang::Object::jsubstring($serverUrl, 0, ($index + 1))) // 'null') . "logservssl.php";
            my $xmlRpcClient = ($java::lang::Object::jloaded{'org::apache::xmlrpc::XmlRpcClient'} // java::lang::Object::jload('org::apache::xmlrpc::XmlRpcClient'))->new($serverUrl);
            $self->setClient($xmlRpcClient);
            $xmlRpcClient->setBasicAuthentication(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
            my $hashtable = $anyType;
            $param->add($hashtable);
            my $result = $xmlRpcClient->executeWithCrypt($self->getRemoteMethod(), $param, $self->{noCrypt});
            print((($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{RESULT_} // 'null') . (($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE} // 'null') . (java::lang::Object::jstring($result) // 'null'), "\n");
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::io::IOException')) { my $e = $jexception;
            print("IOException Trying Other Servers", "\n");
            if (!(java::lang::Object::jmessage($e)->startsWith(java::lang::Object::jstatic('org::allbinary::logic::communication::log::XmlRpcRemoteLogClient', 'HOST_NOT_RESOLVED')))) {
                return $self->tryAnother($anyType);
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstatic('org::allbinary::logic::communication::log::XmlRpcRemoteLogClient', 'HOST_NOT_RESOLVED_MSG'));
            }
            }
            elsif ($jexception->isa('org::apache::xmlrpc::XmlRpcException')) { my $e = $jexception;
            return $self->tryAnother($anyType);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            return $self->tryAnother($anyType);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# use java::io::IOException ();
# lazy: use org::apache::xmlrpc::XmlRpcClient ();
# lazy: use org::apache::xmlrpc::XmlRpcException ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient ();
# lazy: use org::allbinary::logic::system::security::crypt::jcehelper::NoCrypt ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::util::ABHashtable ();
use java::lang::System ();

1;

