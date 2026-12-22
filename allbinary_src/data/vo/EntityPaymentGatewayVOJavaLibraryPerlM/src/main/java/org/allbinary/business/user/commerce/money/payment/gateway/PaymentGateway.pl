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

package org::allbinary::business::user::commerce::money::payment::gateway::PaymentGateway;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{storeName} = undef unless exists $self->{storeName};
    $self->{name} = undef unless exists $self->{name};
    $self->{enable} = undef unless exists $self->{enable};
    $self->{paymentMethod} = undef unless exists $self->{paymentMethod};
    $self->{mode} = undef unless exists $self->{mode};
    $self->{testProtocol} = undef unless exists $self->{testProtocol};
    $self->{testServer} = undef unless exists $self->{testServer};
    $self->{testPort} = undef unless exists $self->{testPort};
    $self->{testPath} = undef unless exists $self->{testPath};
    $self->{serverProtocol} = undef unless exists $self->{serverProtocol};
    $self->{server} = undef unless exists $self->{server};
    $self->{serverPort} = undef unless exists $self->{serverPort};
    $self->{serverPath} = undef unless exists $self->{serverPath};
    $self->{timeout} = undef unless exists $self->{timeout};
    $self->{userName} = undef unless exists $self->{userName};
    $self->{password} = undef unless exists $self->{password};
    $self->{proxyProtocol} = undef unless exists $self->{proxyProtocol};
    $self->{proxyServer} = undef unless exists $self->{proxyServer};
    $self->{proxyPort} = undef unless exists $self->{proxyPort};
    $self->{proxyPath} = undef unless exists $self->{proxyPath};
    $self->{proxyUserName} = undef unless exists $self->{proxyUserName};
    $self->{proxyPassword} = undef unless exists $self->{proxyPassword};
    $self->{proxyTimeout} = undef unless exists $self->{proxyTimeout};
    $self->{special1} = undef unless exists $self->{special1};
    $self->{special2} = undef unless exists $self->{special2};
    $self->{special3} = undef unless exists $self->{special3};
    $self->{special4} = undef unless exists $self->{special4};
    $self->{special5} = undef unless exists $self->{special5};
    $self->{special6} = undef unless exists $self->{special6};
    $self->{special7} = undef unless exists $self->{special7};
    $self->{special8} = undef unless exists $self->{special8};
    $self->{special9} = undef unless exists $self->{special9};
    $self->{lastModified} = undef unless exists $self->{lastModified};
    $self->{timeEntered} = undef unless exists $self->{timeEntered};
}


sub new {
    my ($class, $hashMap) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->getFormData($hashMap);
    return $self;
}


sub getFormData {
    my ($self, $hashMap) = @_;
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $empty = $stringUtil->{EMPTY_STRING};
        $self->{storeName} = $hashMap->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}));
        $self->{name} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'NAME'))));
        $self->{enable} = $stringUtil->getNonNull($hashMap->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{ENABLE})));
        $self->{paymentMethod} = $stringUtil->getNonNull($hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::PaymentData::METHOD // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::PaymentData', 'METHOD')))));
        $self->{mode} = $stringUtil->getNonNull($hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::MODE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'MODE')))));
        $self->{testProtocol} = $stringUtil->getNonNull($hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::TESTPROTOCOL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'TESTPROTOCOL')))));
        $self->{testServer} = $stringUtil->getNonNull($hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::TESTSERVER // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'TESTSERVER')))));
        $self->{testPort} = $stringUtil->getNonNull($hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::TESTPORT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'TESTPORT')))));
        $self->{testPath} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::TESTPATH // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'TESTPATH'))));
        if (!defined($self->{testPath})) {
            $self->{testPath} = $empty;
        }
        $self->{serverProtocol} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SERVERPROTOCOL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SERVERPROTOCOL'))));
        if (!defined($self->{serverProtocol})) {
            $self->{serverProtocol} = $empty;
        }
        $self->{server} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SERVER // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SERVER'))));
        if (!defined($self->{server})) {
            $self->{server} = $empty;
        }
        $self->{serverPort} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SERVERPORT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SERVERPORT'))));
        if (!defined($self->{serverPort})) {
            $self->{serverPort} = $empty;
        }
        $self->{serverPath} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SERVERPATH // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SERVERPATH'))));
        if (!defined($self->{serverPath})) {
            $self->{serverPath} = $empty;
        }
        $self->{userName} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME'))));
        if (!defined($self->{userName})) {
            $self->{userName} = $empty;
        }
        $self->{password} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::UserData::PASSWORD // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PASSWORD'))));
        if (!defined($self->{password})) {
            $self->{password} = $empty;
        }
        $self->{timeout} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::TIMEOUT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'TIMEOUT'))));
        if (!defined($self->{timeout})) {
            $self->{timeout} = $empty;
        }
        $self->{proxyProtocol} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYPROTOCOL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYPROTOCOL'))));
        if (!defined($self->{proxyProtocol})) {
            $self->{proxyProtocol} = $empty;
        }
        $self->{proxyServer} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYSERVER // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYSERVER'))));
        if (!defined($self->{proxyServer})) {
            $self->{proxyServer} = $empty;
        }
        $self->{proxyPort} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYPORT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYPORT'))));
        if (!defined($self->{proxyPort})) {
            $self->{proxyPort} = $empty;
        }
        $self->{proxyPath} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYPATH // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYPATH'))));
        if (!defined($self->{proxyPath})) {
            $self->{proxyPath} = $empty;
        }
        $self->{proxyUserName} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYUSERNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYUSERNAME'))));
        if (!defined($self->{proxyUserName})) {
            $self->{proxyUserName} = $empty;
        }
        $self->{proxyPassword} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYPASSWORD // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYPASSWORD'))));
        if (!defined($self->{proxyPassword})) {
            $self->{proxyPassword} = $empty;
        }
        $self->{proxyTimeout} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYTIMEOUT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYTIMEOUT'))));
        if (!defined($self->{proxyTimeout})) {
            $self->{proxyTimeout} = $empty;
        }
        $self->{special1} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL1 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL1'))));
        if (!defined($self->{special1})) {
            $self->{special1} = $empty;
        }
        $self->{special2} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL2 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL2'))));
        if (!defined($self->{special2})) {
            $self->{special2} = $empty;
        }
        $self->{special3} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL3 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL3'))));
        if (!defined($self->{special3})) {
            $self->{special3} = $empty;
        }
        $self->{special4} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL4 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL4'))));
        if (!defined($self->{special4})) {
            $self->{special4} = $empty;
        }
        $self->{special5} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL5 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL5'))));
        if (!defined($self->{special5})) {
            $self->{special5} = $empty;
        }
        $self->{special6} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL6 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL6'))));
        if (!defined($self->{special6})) {
            $self->{special6} = $empty;
        }
        $self->{special7} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL7 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL7'))));
        if (!defined($self->{special7})) {
            $self->{special7} = $empty;
        }
        $self->{special8} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL8 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL8'))));
        if (!defined($self->{special8})) {
            $self->{special8} = $empty;
        }
        $self->{special9} = $hashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL9 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL9'))));
        if (!defined($self->{special9})) {
            $self->{special9} = $empty;
        }
        $self->{lastModified} = $hashMap->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED}));
        if (!defined($self->{lastModified})) {
            $self->{lastModified} = $empty;
        }
        $self->{timeEntered} = $hashMap->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{TIMECREATED}));
        if (!defined($self->{timeEntered})) {
            $self->{timeEntered} = $empty;
        }
}


sub getStoreName {
    my ($self) = @_;
        return $self->{storeName};
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub getEnable {
    my ($self) = @_;
        return $self->{enable};
}


sub getPaymentMethod {
    my ($self) = @_;
        return $self->{paymentMethod};
}


sub getMode {
    my ($self) = @_;
        return $self->{mode};
}


sub getTestProtocol {
    my ($self) = @_;
        return $self->{testProtocol};
}


sub getTestServer {
    my ($self) = @_;
        return $self->{testServer};
}


sub getTestPort {
    my ($self) = @_;
        return $self->{testPort};
}


sub getTestPath {
    my ($self) = @_;
        return $self->{testPath};
}


sub getServerProtocol {
    my ($self) = @_;
        return $self->{serverProtocol};
}


sub getServer {
    my ($self) = @_;
        return $self->{server};
}


sub getServerPort {
    my ($self) = @_;
        return $self->{serverPort};
}


sub getServerPath {
    my ($self) = @_;
        return $self->{serverPath};
}


sub getUserName {
    my ($self) = @_;
        return $self->{userName};
}


sub getPassword {
    my ($self) = @_;
        return $self->{password};
}


sub getProxyProtocol {
    my ($self) = @_;
        return $self->{proxyProtocol};
}


sub getProxyServer {
    my ($self) = @_;
        return $self->{proxyServer};
}


sub getProxyPath {
    my ($self) = @_;
        return $self->{proxyPath};
}


sub getProxyPort {
    my ($self) = @_;
        return $self->{proxyPort};
}


sub getProxyUserName {
    my ($self) = @_;
        return $self->{proxyUserName};
}


sub getProxyPassword {
    my ($self) = @_;
        return $self->{proxyPassword};
}


sub getTimeout {
    my ($self) = @_;
        return $self->{timeout};
}


sub getProxyTimeout {
    my ($self) = @_;
        return $self->{proxyTimeout};
}


sub getSpecial1 {
    my ($self) = @_;
        return $self->{special1};
}


sub getSpecial2 {
    my ($self) = @_;
        return $self->{special2};
}


sub getSpecial3 {
    my ($self) = @_;
        return $self->{special3};
}


sub getSpecial4 {
    my ($self) = @_;
        return $self->{special4};
}


sub getSpecial5 {
    my ($self) = @_;
        return $self->{special5};
}


sub getSpecial6 {
    my ($self) = @_;
        return $self->{special6};
}


sub getSpecial7 {
    my ($self) = @_;
        return $self->{special7};
}


sub getSpecial8 {
    my ($self) = @_;
        return $self->{special8};
}


sub getSpecial9 {
    my ($self) = @_;
        return $self->{special9};
}


sub getLastModified {
    my ($self) = @_;
        return $self->{lastModified};
}


sub getTimeEntered {
    my ($self) = @_;
        return $self->{timeEntered};
}


sub setEnable {
    my ($self, $value) = @_;
        $self->{enable} = $value;
}


sub setStoreName {
    my ($self, $value) = @_;
        $self->{storeName} = $value;
}


sub setName {
    my ($self, $value) = @_;
        $self->{name} = $value;
}


sub setPaymentMethod {
    my ($self, $value) = @_;
        $self->{paymentMethod} = $value;
}


sub setMode {
    my ($self, $value) = @_;
        $self->{mode} = $value;
}


sub setTestProtocol {
    my ($self, $value) = @_;
        $self->{testProtocol} = $value;
}


sub setTestServer {
    my ($self, $value) = @_;
        $self->{testServer} = $value;
}


sub setTestPort {
    my ($self, $value) = @_;
        $self->{testPort} = $value;
}


sub setTestPath {
    my ($self, $value) = @_;
        $self->{testPath} = $value;
}


sub setServerProtocol {
    my ($self, $value) = @_;
        $self->{serverProtocol} = $value;
}


sub setServer {
    my ($self, $value) = @_;
        $self->{server} = $value;
}


sub setServerPort {
    my ($self, $value) = @_;
        $self->{serverPort} = $value;
}


sub setServerPath {
    my ($self, $value) = @_;
        $self->{serverPath} = $value;
}


sub setTimeout {
    my ($self, $value) = @_;
        $self->{timeout} = $value;
}


sub setUserName {
    my ($self, $value) = @_;
        $self->{userName} = $value;
}


sub setPassword {
    my ($self, $value) = @_;
        $self->{password} = $value;
}


sub setProxyProtocol {
    my ($self, $value) = @_;
        $self->{proxyProtocol} = $value;
}


sub setProxyServer {
    my ($self, $value) = @_;
        $self->{proxyServer} = $value;
}


sub setProxyPort {
    my ($self, $value) = @_;
        $self->{proxyPort} = $value;
}


sub setProxyPath {
    my ($self, $value) = @_;
        $self->{proxyPath} = $value;
}


sub setProxyUserName {
    my ($self, $value) = @_;
        $self->{proxyUserName} = $value;
}


sub setProxyPassword {
    my ($self, $value) = @_;
        $self->{proxyPassword} = $value;
}


sub setProxyTimeout {
    my ($self, $value) = @_;
        $self->{proxyTimeout} = $value;
}


sub setSpecial1 {
    my ($self, $value) = @_;
        $self->{special1} = $value;
}


sub setSpecial2 {
    my ($self, $value) = @_;
        $self->{special2} = $value;
}


sub setSpecial3 {
    my ($self, $value) = @_;
        $self->{special3} = $value;
}


sub setSpecial4 {
    my ($self, $value) = @_;
        $self->{special4} = $value;
}


sub setSpecial5 {
    my ($self, $value) = @_;
        $self->{special5} = $value;
}


sub setSpecial6 {
    my ($self, $value) = @_;
        $self->{special6} = $value;
}


sub setSpecial7 {
    my ($self, $value) = @_;
        $self->{special7} = $value;
}


sub setSpecial8 {
    my ($self, $value) = @_;
        $self->{special8} = $value;
}


sub setSpecial9 {
    my ($self, $value) = @_;
        $self->{special9} = $value;
}


sub setLastModified {
    my ($self, $value) = @_;
        $self->{lastModified} = $value;
}


sub setTimeEntered {
    my ($self, $value) = @_;
        $self->{timeEntered} = $value;
}


# throws Exception
sub toHashMap_j0 {
    my ($self) = @_;
        return $self->toHashMap(1);
}


# throws Exception
sub toHashMap_j1 {
    my ($self, $isEncrypted) = @_;
        my $paymentGatewayHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $paymentGatewayHashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{ENABLE}, $self->{enable});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}), $self->{storeName});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'NAME'))), $self->getName());
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::PaymentData::METHOD // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::PaymentData', 'METHOD'))), $self->{paymentMethod});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::MODE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'MODE'))), $self->{mode});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::TESTPROTOCOL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'TESTPROTOCOL'))), $self->{testProtocol});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::TESTSERVER // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'TESTSERVER'))), $self->{testServer});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::TESTPORT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'TESTPORT'))), $self->{testPort});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::TESTPATH // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'TESTPATH'))), $self->{testPath});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SERVERPROTOCOL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SERVERPROTOCOL'))), $self->{serverProtocol});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SERVER // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SERVER'))), $self->{server});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SERVERPORT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SERVERPORT'))), $self->{serverPort});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SERVERPATH // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SERVERPATH'))), $self->{serverPath});
        if ($isEncrypted) {
            my $superCrypt = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::SuperCrypt'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::SuperCrypt'))->new(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::CRYPTNUM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'CRYPTNUM')));
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME'))), $superCrypt->encrypt($self->{userName}));
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::UserData::PASSWORD // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PASSWORD'))), $superCrypt->encrypt($self->{password}));
        } else {
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME'))), $self->{userName});
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::UserData::PASSWORD // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PASSWORD'))), $self->{password});
        }
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::TIMEOUT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'TIMEOUT'))), $self->{timeout});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYPROTOCOL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYPROTOCOL'))), $self->{proxyProtocol});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYSERVER // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYSERVER'))), $self->{proxyServer});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYPORT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYPORT'))), $self->{proxyPort});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYPATH // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYPATH'))), $self->{proxyPath});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYUSERNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYUSERNAME'))), $self->{proxyUserName});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYPASSWORD // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYPASSWORD'))), $self->{proxyPassword});
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PROXYTIMEOUT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PROXYTIMEOUT'))), $self->{proxyTimeout});
        if ($isEncrypted) {
            my $superCrypt = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::SuperCrypt'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::SuperCrypt'))->new(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::CRYPTNUM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'CRYPTNUM')));
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL1 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL1'))), $superCrypt->encrypt($self->{special1}));
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL2 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL2'))), $superCrypt->encrypt($self->{special2}));
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL3 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL3'))), $superCrypt->encrypt($self->{special3}));
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL4 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL4'))), $superCrypt->encrypt($self->{special4}));
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL5 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL5'))), $superCrypt->encrypt($self->{special5}));
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL6 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL6'))), $superCrypt->encrypt($self->{special6}));
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL7 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL7'))), $superCrypt->encrypt($self->{special7}));
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL8 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL8'))), $superCrypt->encrypt($self->{special8}));
        } else {
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL1 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL1'))), $self->{special1});
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL2 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL2'))), $self->{special2});
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL3 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL3'))), $self->{special3});
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL4 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL4'))), $self->{special4});
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL5 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL5'))), $self->{special5});
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL6 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL6'))), $self->{special6});
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL7 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL7'))), $self->{special7});
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL8 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL8'))), $self->{special8});
            $paymentGatewayHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::SPECIAL9 // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'SPECIAL9'))), $self->{special9});
        }
        $paymentGatewayHashMap->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED}), $self->{lastModified});
        return $paymentGatewayHashMap;
}

sub toHashMap {
    my ($invocant, @arguments) = @_;
    return toHashMap_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return toHashMap_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method toHashMap takes " . scalar(@arguments) . " arguments";
}


sub toVector_j0 {
    my ($self) = @_;
        return $self->toVector(1);
}


sub toVector_j1 {
    my ($self, $isEncrypted) = @_;
        my $updateVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $updateVector->add($self->{enable});
        $updateVector->add($self->{storeName});
        $updateVector->add($self->getName());
        $updateVector->add($self->{paymentMethod});
        $updateVector->add($self->{mode});
        $updateVector->add($self->{testProtocol});
        $updateVector->add($self->{testServer});
        $updateVector->add($self->{testPort});
        $updateVector->add($self->{testPath});
        $updateVector->add($self->{serverProtocol});
        $updateVector->add($self->{server});
        $updateVector->add($self->{serverPort});
        $updateVector->add($self->{serverPath});
        if ($isEncrypted) {
            my $superCrypt = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::SuperCrypt'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::SuperCrypt'))->new(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::CRYPTNUM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'CRYPTNUM')));
            $updateVector->add($superCrypt->encrypt($self->{userName}));
            $updateVector->add($superCrypt->encrypt($self->{password}));
        } else {
            $updateVector->add($self->{userName});
            $updateVector->add($self->{password});
        }
        $updateVector->add($self->{timeout});
        $updateVector->add($self->{proxyProtocol});
        $updateVector->add($self->{proxyServer});
        $updateVector->add($self->{proxyPort});
        $updateVector->add($self->{proxyPath});
        $updateVector->add($self->{proxyUserName});
        $updateVector->add($self->{proxyPassword});
        $updateVector->add($self->{proxyTimeout});
        if ($isEncrypted) {
            my $superCrypt = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::SuperCrypt'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::SuperCrypt'))->new(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::CRYPTNUM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'CRYPTNUM')));
            $updateVector->add($superCrypt->encrypt($self->{special1}));
            $updateVector->add($superCrypt->encrypt($self->{special2}));
            $updateVector->add($superCrypt->encrypt($self->{special3}));
            $updateVector->add($superCrypt->encrypt($self->{special4}));
            $updateVector->add($superCrypt->encrypt($self->{special5}));
            $updateVector->add($superCrypt->encrypt($self->{special6}));
            $updateVector->add($superCrypt->encrypt($self->{special7}));
            $updateVector->add($superCrypt->encrypt($self->{special8}));
            $updateVector->add($superCrypt->encrypt($self->{special9}));
        } else {
            $updateVector->add($self->{special1});
            $updateVector->add($self->{special2});
            $updateVector->add($self->{special3});
            $updateVector->add($self->{special4});
            $updateVector->add($self->{special5});
            $updateVector->add($self->{special6});
            $updateVector->add($self->{special7});
            $updateVector->add($self->{special8});
            $updateVector->add($self->{special9});
        }
        return $updateVector;
}

sub toVector {
    my ($invocant, @arguments) = @_;
    return toVector_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return toVector_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method toVector takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub getKey {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPrimaryKey'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPrimaryKey'))->new($self->getStoreName(), $self->getName());
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::entry::EntryData ();
use org::allbinary::business::user::UserData ();
use org::allbinary::business::user::commerce::money::payment::PaymentData ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::control::crypt::SuperCrypt ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterface ();
use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPrimaryKey ();

1;

