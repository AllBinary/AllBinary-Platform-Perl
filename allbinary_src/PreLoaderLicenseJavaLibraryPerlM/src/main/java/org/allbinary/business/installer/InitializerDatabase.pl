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

package org::allbinary::business::installer::InitializerDatabase;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $MAXDB = 30;
our $MAX = 16;
our $MIN = 4;
our $MINPASSWORD = 0;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{adminDbUserName} = undef unless exists $self->{adminDbUserName};
    $self->{adminDbPassword} = undef unless exists $self->{adminDbPassword};
    $self->{adminJdbcDriver} = undef unless exists $self->{adminJdbcDriver};
    $self->{adminSchema} = undef unless exists $self->{adminSchema};
    $self->{adminServer} = undef unless exists $self->{adminServer};
    $self->{adminPort} = undef unless exists $self->{adminPort};
    $self->{initDb} = undef unless exists $self->{initDb};
}

sub new {
    my ($class, @arguments) = @_;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    die "No constructor of InitializerDatabase takes " . scalar(@arguments) . " arguments";
}

sub _new2 {
    my ($class, @arguments) = @_;
    return _new2_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY'));
    return _new2_2($class, @arguments);
}


sub _new2_1 {
    my ($class, $abeClientInformation, $map) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $keys = $map->keySet();
        my $keyArray = $keys->toArray();
        my $size = scalar(@{$keyArray});
        for (my $index = 0; $index < $size; $index++) {
            my $key = $keyArray->[$index];
            my $values = $map->get($key);
            $hashMap->put(("" . $key), ("" . $values->[0]));
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            $stringBuffer->append("key: ");
            $stringBuffer->append($key);
            $stringBuffer->append(" Value: ");
            $stringBuffer->append($values->[0]);
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "getFormData()");
        }
        $self->getFormData($abeClientInformation, $hashMap);
    return $self;
}


sub _new2_2 {
    my ($class, $abeClientInformation, $initHashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->getFormData($abeClientInformation, $initHashMap);
    return $self;
}


sub getFormData {
    my ($self, $abeClientInformation, $hashMap) = @_;
        try {
            my $initializerData = ($java::lang::Object::jloaded{'org::allbinary::business::installer::InitializerData'} // java::lang::Object::jload('org::allbinary::business::installer::InitializerData'))->getInstance();
            $self->setAdminDbUserName($hashMap->get($initializerData->{DBUSER}));
            $self->setAdminDbPassword($hashMap->get($initializerData->{DBPASSWORD}));
            $self->setAdminJdbcDriver($hashMap->get($initializerData->{ADMINJDBCDRIVER}));
            $self->setAdminSchema($hashMap->get($initializerData->{ADMINSCHEMA}));
            $self->setAdminServer($hashMap->get($initializerData->{ADMINSERVER}));
            $self->setAdminPort($hashMap->get($initializerData->{ADMINPORT}));
            my $dbConnectionInfo = ($java::lang::Object::jloaded{'org::allbinary::business::init::db::DbConnectionInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::DbConnectionInfo'))->new();
            my $adminDbName = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            $dbConnectionInfo->setJdbcDriver($self->getAdminJdbcDriver());
            $dbConnectionInfo->setName($adminDbName);
            $dbConnectionInfo->setUserName($self->getAdminDbUserName());
            $dbConnectionInfo->setPassword($self->getAdminDbPassword());
            $dbConnectionInfo->setSchema($self->getAdminSchema());
            $dbConnectionInfo->setServer($self->getAdminServer());
            $dbConnectionInfo->setPort($self->getAdminPort());
            $self->{initDb} = ($java::lang::Object::jloaded{'org::allbinary::business::installer::DynamicInitDb'} // java::lang::Object::jload('org::allbinary::business::installer::DynamicInitDb'))->new($abeClientInformation, $dbConnectionInfo);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Unable to get form data", $self, "getFormData()", $e);
            } else { die $jexception; }}
}


sub isJdbcDriverValid {
    my ($self, $jdbcDriverClassPathString) = @_;
        try {
            do { my $jclass = ($jdbcDriverClassPathString) =~ s/\./::/gr; eval "require $jclass; 1" or die "ClassNotFoundException: $jclass\n"; $jclass }->newInstance();
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRELOADERERROR})) {
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{IS_VALID}, $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub isValid {
    my ($self) = @_;
        my $isValid = 1;
        if (!($self->isJdbcDriverValid($self->{adminJdbcDriver}))) {
            $isValid = 0;
        }
        my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
        if (!($stringValidationUtil->isValidRequired($self->{adminDbUserName}, $org::allbinary::business::installer::InitializerDatabase::MIN, $org::allbinary::business::installer::InitializerDatabase::MAX))) {
            $isValid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{adminDbPassword}, $org::allbinary::business::installer::InitializerDatabase::MINPASSWORD, $org::allbinary::business::installer::InitializerDatabase::MAX))) {
            $isValid = 0;
        }
        return $isValid;
}


sub getJdbcDriverValidationInfo {
    my ($self, $jdbcDriver) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("The JDBC driver (");
        $stringBuffer->append($jdbcDriver);
        $stringBuffer->append(") you have provided is not valid.<br/>");
        return java::lang::Object::jstring($stringBuffer);
}


sub getInvalidInfo {
    my ($self) = @_;
        my $isValid = 1;
        my $isJdbcDriversValid = 1;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        if (!($self->isJdbcDriverValid($self->{adminJdbcDriver}))) {
            $isJdbcDriversValid = 0;
            $stringBuffer->append($self->getJdbcDriverValidationInfo($self->getAdminJdbcDriver()));
        }
        my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
        if (!($stringValidationUtil->isValidRequired($self->{adminDbUserName}, $org::allbinary::business::installer::InitializerDatabase::MIN, $org::allbinary::business::installer::InitializerDatabase::MAX))) {
            $stringBuffer->append("Admin username should be < " . ($org::allbinary::business::installer::InitializerDatabase::MAX // 'null') . " and > " . ($org::allbinary::business::installer::InitializerDatabase::MIN // 'null') . " characters in length.<br />");
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{adminDbPassword}, $org::allbinary::business::installer::InitializerDatabase::MINPASSWORD, $org::allbinary::business::installer::InitializerDatabase::MAX))) {
            $stringBuffer->append("Admin password should be < " . ($org::allbinary::business::installer::InitializerDatabase::MAX // 'null') . " and > " . ($org::allbinary::business::installer::InitializerDatabase::MINPASSWORD // 'null') . " characters in length.<br />");
        }
        if (!($isJdbcDriversValid)) {
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::business::installer::InitializerData'} // java::lang::Object::jload('org::allbinary::business::installer::InitializerData'))->getInstance()->getJdbcDriverSolutionInfo());
        }
        return java::lang::Object::jstring($stringBuffer);
}


sub createUsers {
    my ($self) = @_;
        try {
            $self->{initDb}->addUsers();
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Unable to Create Users", $self, "createUsers()", $e);
            return 0;
            } else { die $jexception; }}
}


sub createDatabases {
    my ($self) = @_;
        try {
            $self->{initDb}->addDatabases();
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Unable to Create Databases", $self, "createDatabases()", $e);
            return 0;
            } else { die $jexception; }}
}


sub createTables {
    my ($self) = @_;
        try {
            $self->{initDb}->addTables();
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Unable to Create Tables", $self, "createTables()", $e);
            return 0;
            } else { die $jexception; }}
}


sub getAdminDbUserName {
    my ($self) = @_;
        return $self->{adminDbUserName};
}


sub setAdminDbUserName {
    my ($self, $adminDbUserName) = @_;
        $self->{adminDbUserName} = $adminDbUserName;
}


sub getAdminDbPassword {
    my ($self) = @_;
        return $self->{adminDbPassword};
}


sub setAdminDbPassword {
    my ($self, $adminDbPassword) = @_;
        $self->{adminDbPassword} = $adminDbPassword;
}


sub getAdminJdbcDriver {
    my ($self) = @_;
        return $self->{adminJdbcDriver};
}


sub setAdminJdbcDriver {
    my ($self, $adminJdbcDriver) = @_;
        $self->{adminJdbcDriver} = $adminJdbcDriver;
}


sub getAdminSchema {
    my ($self) = @_;
        return $self->{adminSchema};
}


sub setAdminSchema {
    my ($self, $adminSchema) = @_;
        $self->{adminSchema} = $adminSchema;
}


sub getAdminServer {
    my ($self) = @_;
        return $self->{adminServer};
}


sub setAdminServer {
    my ($self, $adminServer) = @_;
        $self->{adminServer} = $adminServer;
}


sub getAdminPort {
    my ($self) = @_;
        return $self->{adminPort};
}


sub setAdminPort {
    my ($self, $adminPort) = @_;
        $self->{adminPort} = $adminPort;
}

use java::lang::Object ();
use java::util::HashMap ();
# use java::util::Map ();
use java::util::Set ();
# lazy: use org::allbinary::business::init::db::DatabaseConnectionInfoInterface ();
# lazy: use org::allbinary::business::init::db::DbConnectionInfo ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::business::installer::InitializerData ();
# lazy: use org::allbinary::business::installer::DynamicInitDb ();

1;

