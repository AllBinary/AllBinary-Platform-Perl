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

package org::allbinary::business::installer::Initializer;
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
    $self->{userJdbcDriver} = undef unless exists $self->{userJdbcDriver};
    $self->{userName} = undef unless exists $self->{userName};
    $self->{userUserName} = undef unless exists $self->{userUserName};
    $self->{userPassword} = undef unless exists $self->{userPassword};
    $self->{userSchema} = undef unless exists $self->{userSchema};
    $self->{userServer} = undef unless exists $self->{userServer};
    $self->{userPort} = undef unless exists $self->{userPort};
    $self->{historyJdbcDriver} = undef unless exists $self->{historyJdbcDriver};
    $self->{historyName} = undef unless exists $self->{historyName};
    $self->{historyUserName} = undef unless exists $self->{historyUserName};
    $self->{historyPassword} = undef unless exists $self->{historyPassword};
    $self->{historySchema} = undef unless exists $self->{historySchema};
    $self->{historyServer} = undef unless exists $self->{historyServer};
    $self->{historyPort} = undef unless exists $self->{historyPort};
    $self->{logJdbcDriver} = undef unless exists $self->{logJdbcDriver};
    $self->{logName} = undef unless exists $self->{logName};
    $self->{logUserName} = undef unless exists $self->{logUserName};
    $self->{logPassword} = undef unless exists $self->{logPassword};
    $self->{logSchema} = undef unless exists $self->{logSchema};
    $self->{logServer} = undef unless exists $self->{logServer};
    $self->{logPort} = undef unless exists $self->{logPort};
    $self->{inventoryJdbcDriver} = undef unless exists $self->{inventoryJdbcDriver};
    $self->{inventoryName} = undef unless exists $self->{inventoryName};
    $self->{inventoryUserName} = undef unless exists $self->{inventoryUserName};
    $self->{inventoryPassword} = undef unless exists $self->{inventoryPassword};
    $self->{inventorySchema} = undef unless exists $self->{inventorySchema};
    $self->{inventoryServer} = undef unless exists $self->{inventoryServer};
    $self->{inventoryPort} = undef unless exists $self->{inventoryPort};
    $self->{staticPagesJdbcDriver} = undef unless exists $self->{staticPagesJdbcDriver};
    $self->{staticPagesName} = undef unless exists $self->{staticPagesName};
    $self->{staticPagesUserName} = undef unless exists $self->{staticPagesUserName};
    $self->{staticPagesPassword} = undef unless exists $self->{staticPagesPassword};
    $self->{staticPagesSchema} = undef unless exists $self->{staticPagesSchema};
    $self->{staticPagesServer} = undef unless exists $self->{staticPagesServer};
    $self->{staticPagesPort} = undef unless exists $self->{staticPagesPort};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of Initializer takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return _new1_2($class, @arguments);
}


sub _new1_1 {
    my ($class, $map) = @_;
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
        $self->getFormData($hashMap);
    return $self;
}


sub _new1_2 {
    my ($class, $initHashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->getFormData($initHashMap);
    return $self;
}


sub getFormData {
    my ($self, $hashMap) = @_;
        try {
            my $initializerData = ($java::lang::Object::jloaded{'org::allbinary::business::installer::InitializerData'} // java::lang::Object::jload('org::allbinary::business::installer::InitializerData'))->getInstance();
            $self->{userJdbcDriver} = $hashMap->get($initializerData->{CUSTOMERJDBCDRIVER});
            $self->{userName} = $hashMap->get($initializerData->{CUSTOMERNAME});
            $self->{userUserName} = $hashMap->get($initializerData->{CUSTOMERUSERNAME});
            $self->{userPassword} = $hashMap->get($initializerData->{CUSTOMERPASSWORD});
            $self->{userSchema} = $hashMap->get($initializerData->{CUSTOMERSCHEMA});
            $self->{userServer} = $hashMap->get($initializerData->{CUSTOMERSERVER});
            $self->{userPort} = $hashMap->get($initializerData->{CUSTOMERPORT});
            $self->{historyJdbcDriver} = $hashMap->get($initializerData->{HISTORYJDBCDRIVER});
            $self->{historyName} = $hashMap->get($initializerData->{HISTORYNAME});
            $self->{historyUserName} = $hashMap->get($initializerData->{HISTORYUSERNAME});
            $self->{historyPassword} = $hashMap->get($initializerData->{HISTORYPASSWORD});
            $self->{historySchema} = $hashMap->get($initializerData->{HISTORYSCHEMA});
            $self->{historyServer} = $hashMap->get($initializerData->{HISTORYSERVER});
            $self->{historyPort} = $hashMap->get($initializerData->{HISTORYPORT});
            $self->{logJdbcDriver} = $hashMap->get($initializerData->{LOGJDBCDRIVER});
            $self->{logName} = $hashMap->get($initializerData->{LOGNAME});
            $self->{logUserName} = $hashMap->get($initializerData->{LOGUSERNAME});
            $self->{logPassword} = $hashMap->get($initializerData->{LOGPASSWORD});
            $self->{logSchema} = $hashMap->get($initializerData->{LOGSCHEMA});
            $self->{logServer} = $hashMap->get($initializerData->{LOGSERVER});
            $self->{logPort} = $hashMap->get($initializerData->{LOGPORT});
            $self->{inventoryJdbcDriver} = $hashMap->get($initializerData->{INVENTORYJDBCDRIVER});
            $self->{inventoryName} = $hashMap->get($initializerData->{INVENTORYNAME});
            $self->{inventoryUserName} = $hashMap->get($initializerData->{INVENTORYUSERNAME});
            $self->{inventoryPassword} = $hashMap->get($initializerData->{INVENTORYPASSWORD});
            $self->{inventorySchema} = $hashMap->get($initializerData->{INVENTORYSCHEMA});
            $self->{inventoryServer} = $hashMap->get($initializerData->{INVENTORYSERVER});
            $self->{inventoryPort} = $hashMap->get($initializerData->{INVENTORYPORT});
            $self->{staticPagesJdbcDriver} = $hashMap->get($initializerData->{STATICPAGESJDBCDRIVER});
            $self->{staticPagesName} = $hashMap->get($initializerData->{STATICPAGESNAME});
            $self->{staticPagesUserName} = $hashMap->get($initializerData->{STATICPAGESUSERNAME});
            $self->{staticPagesPassword} = $hashMap->get($initializerData->{STATICPAGESPASSWORD});
            $self->{staticPagesSchema} = $hashMap->get($initializerData->{STATICPAGESSCHEMA});
            $self->{staticPagesServer} = $hashMap->get($initializerData->{STATICPAGESSERVER});
            $self->{staticPagesPort} = $hashMap->get($initializerData->{STATICPAGESPORT});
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
        if (!($self->isJdbcDriverValid($self->{userJdbcDriver}))) {
            $isValid = 0;
        }
        my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
        if (!($stringValidationUtil->isValidRequired($self->{userName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAXDB))) {
            $isValid = 0;
        }
        if (!($stringValidationUtil->isValidRequired($self->{userUserName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAX))) {
            $isValid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{userPassword}, $org::allbinary::business::installer::Initializer::MINPASSWORD, $org::allbinary::business::installer::Initializer::MAX))) {
            $isValid = 0;
        }
        if (!($self->isJdbcDriverValid($self->{historyJdbcDriver}))) {
            $isValid = 0;
        }
        if (!($stringValidationUtil->isValidRequired($self->{historyName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAXDB))) {
            $isValid = 0;
        }
        if (!($stringValidationUtil->isValidRequired($self->{historyUserName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAX))) {
            $isValid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{historyPassword}, $org::allbinary::business::installer::Initializer::MINPASSWORD, $org::allbinary::business::installer::Initializer::MAX))) {
            $isValid = 0;
        }
        if (!($self->isJdbcDriverValid($self->{logJdbcDriver}))) {
            $isValid = 0;
        }
        if (!($stringValidationUtil->isValidRequired($self->{logName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAXDB))) {
            $isValid = 0;
        }
        if (!($stringValidationUtil->isValidRequired($self->{logUserName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAX))) {
            $isValid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{logPassword}, $org::allbinary::business::installer::Initializer::MINPASSWORD, $org::allbinary::business::installer::Initializer::MAX))) {
            $isValid = 0;
        }
        if (!($self->isJdbcDriverValid($self->{inventoryJdbcDriver}))) {
            $isValid = 0;
        }
        if (!($stringValidationUtil->isValidRequired($self->{inventoryName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAXDB))) {
            $isValid = 0;
        }
        if (!($stringValidationUtil->isValidRequired($self->{inventoryUserName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAX))) {
            $isValid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{inventoryPassword}, $org::allbinary::business::installer::Initializer::MINPASSWORD, $org::allbinary::business::installer::Initializer::MAX))) {
            $isValid = 0;
        }
        if (!($self->isJdbcDriverValid($self->{staticPagesJdbcDriver}))) {
            $isValid = 0;
        }
        if (!($stringValidationUtil->isValidRequired($self->{staticPagesName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAXDB))) {
            $isValid = 0;
        }
        if (!($stringValidationUtil->isValidRequired($self->{staticPagesUserName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAX))) {
            $isValid = 0;
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{staticPagesPassword}, $org::allbinary::business::installer::Initializer::MINPASSWORD, $org::allbinary::business::installer::Initializer::MAX))) {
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


sub getJdbcDriverSolutionInfo {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>");
        $stringBuffer->append("1. A JDBC driver you specified is not in your classpath.<br/>");
        $stringBuffer->append("Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>");
        $stringBuffer->append("Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>");
        $stringBuffer->append("Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>");
        $stringBuffer->append("2. The JDBC driver you specified does not exit.<br/>");
        $stringBuffer->append("Solution: Get a JDBC driver. <br/>");
        $stringBuffer->append("3. The JDBC driver you specified is not valid.<br/>");
        $stringBuffer->append("Solution: Use a valid JDBC driver.<p/>");
        return java::lang::Object::jstring($stringBuffer);
}


sub getInvalidInfo {
    my ($self) = @_;
        my $isJdbcDriversValid = 1;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        if (!($self->isJdbcDriverValid($self->{userJdbcDriver}))) {
            $isJdbcDriversValid = 0;
            $stringBuffer->append($self->getJdbcDriverValidationInfo($self->{userJdbcDriver}));
        }
        my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
        if (!($stringValidationUtil->isValidRequired($self->{userName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAXDB))) {
            $stringBuffer->append("User db name should be < " . ($org::allbinary::business::installer::Initializer::MAXDB // 'null') . " and > " . ($org::allbinary::business::installer::Initializer::MIN // 'null') . " characters in length.<br />");
        }
        if (!($stringValidationUtil->isValidRequired($self->{userUserName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAX))) {
            $stringBuffer->append("User db username should be < " . ($org::allbinary::business::installer::Initializer::MAX // 'null') . " and > " . ($org::allbinary::business::installer::Initializer::MIN // 'null') . " characters in length.<br />");
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{userPassword}, $org::allbinary::business::installer::Initializer::MINPASSWORD, $org::allbinary::business::installer::Initializer::MAX))) {
            $stringBuffer->append("User DB password should be < " . ($org::allbinary::business::installer::Initializer::MAX // 'null') . " and > " . ($org::allbinary::business::installer::Initializer::MINPASSWORD // 'null') . " characters in length.<br />");
        }
        if (!($self->isJdbcDriverValid($self->{historyJdbcDriver}))) {
            $isJdbcDriversValid = 0;
            $stringBuffer->append($self->getJdbcDriverValidationInfo($self->{historyJdbcDriver}));
        }
        if (!($stringValidationUtil->isValidRequired($self->{historyName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAXDB))) {
            $stringBuffer->append("History db should be < " . ($org::allbinary::business::installer::Initializer::MAXDB // 'null') . " and > " . ($org::allbinary::business::installer::Initializer::MIN // 'null') . " characters in length.<br />");
        }
        if (!($stringValidationUtil->isValidRequired($self->{historyUserName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAX))) {
            $stringBuffer->append("History db username should be < " . ($org::allbinary::business::installer::Initializer::MAX // 'null') . " and > " . ($org::allbinary::business::installer::Initializer::MIN // 'null') . " characters in length.<br />");
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{historyPassword}, $org::allbinary::business::installer::Initializer::MINPASSWORD, $org::allbinary::business::installer::Initializer::MAX))) {
            $stringBuffer->append("History db password should be < " . ($org::allbinary::business::installer::Initializer::MAX // 'null') . " and > " . ($org::allbinary::business::installer::Initializer::MINPASSWORD // 'null') . " characters in length.<br />");
        }
        if (!($self->isJdbcDriverValid($self->{logJdbcDriver}))) {
            $isJdbcDriversValid = 0;
            $stringBuffer->append($self->getJdbcDriverValidationInfo($self->{logJdbcDriver}));
        }
        if (!($stringValidationUtil->isValidRequired($self->{logName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAXDB))) {
            $stringBuffer->append("Log db should be < " . ($org::allbinary::business::installer::Initializer::MAXDB // 'null') . " and > " . ($org::allbinary::business::installer::Initializer::MIN // 'null') . " characters in length.<br />");
        }
        if (!($stringValidationUtil->isValidRequired($self->{logUserName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAX))) {
            $stringBuffer->append("Log db username should be < " . ($org::allbinary::business::installer::Initializer::MAX // 'null') . " and > " . ($org::allbinary::business::installer::Initializer::MIN // 'null') . " characters in length.<br />");
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{logPassword}, $org::allbinary::business::installer::Initializer::MINPASSWORD, $org::allbinary::business::installer::Initializer::MAX))) {
            $stringBuffer->append("Log db password should be < " . ($org::allbinary::business::installer::Initializer::MAX // 'null') . " and > " . ($org::allbinary::business::installer::Initializer::MINPASSWORD // 'null') . " characters in length.<br />");
        }
        if (!($self->isJdbcDriverValid($self->{inventoryJdbcDriver}))) {
            $isJdbcDriversValid = 0;
            $stringBuffer->append($self->getJdbcDriverValidationInfo($self->{inventoryJdbcDriver}));
        }
        if (!($stringValidationUtil->isValidRequired($self->{inventoryName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAXDB))) {
            $stringBuffer->append("Inventory db should be < " . ($org::allbinary::business::installer::Initializer::MAXDB // 'null') . " and > " . ($org::allbinary::business::installer::Initializer::MIN // 'null') . " characters in length.<br />");
        }
        if (!($stringValidationUtil->isValidRequired($self->{inventoryUserName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAX))) {
            $stringBuffer->append("Inventory db username should be < " . ($org::allbinary::business::installer::Initializer::MAX // 'null') . " and > " . ($org::allbinary::business::installer::Initializer::MIN // 'null') . " characters in length.<br />");
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{inventoryPassword}, $org::allbinary::business::installer::Initializer::MINPASSWORD, $org::allbinary::business::installer::Initializer::MAX))) {
            $stringBuffer->append("Inventory DB password should be < " . ($org::allbinary::business::installer::Initializer::MAX // 'null') . " and > " . ($org::allbinary::business::installer::Initializer::MINPASSWORD // 'null') . " characters in length.<br />");
        }
        if (!($self->isJdbcDriverValid($self->{staticPagesJdbcDriver}))) {
            $isJdbcDriversValid = 0;
            $stringBuffer->append($self->getJdbcDriverValidationInfo($self->{staticPagesJdbcDriver}));
        }
        if (!($stringValidationUtil->isValidRequired($self->{staticPagesName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAXDB))) {
            $stringBuffer->append("Static Pages db should be < " . ($org::allbinary::business::installer::Initializer::MAXDB // 'null') . " and > " . ($org::allbinary::business::installer::Initializer::MIN // 'null') . " characters in length.<br />");
        }
        if (!($stringValidationUtil->isValidRequired($self->{staticPagesUserName}, $org::allbinary::business::installer::Initializer::MIN, $org::allbinary::business::installer::Initializer::MAX))) {
            $stringBuffer->append("Static Pages db username should be < " . ($org::allbinary::business::installer::Initializer::MAX // 'null') . " and > " . ($org::allbinary::business::installer::Initializer::MIN // 'null') . " characters in length.<br />");
        }
        if (!($stringValidationUtil->isValidNotRequired($self->{staticPagesPassword}, $org::allbinary::business::installer::Initializer::MINPASSWORD, $org::allbinary::business::installer::Initializer::MAX))) {
            $stringBuffer->append("Static Pages DB password should be < " . ($org::allbinary::business::installer::Initializer::MAX // 'null') . " and > " . ($org::allbinary::business::installer::Initializer::MINPASSWORD // 'null') . " characters in length.<br />");
        }
        if (!($isJdbcDriversValid)) {
            $stringBuffer->append($self->getJdbcDriverSolutionInfo());
        }
        return java::lang::Object::jstring($stringBuffer);
}


# throws Exception
sub set {
    my ($self) = @_;
        $self->{logUtil}->putF("Creating DB connection files", $self, "set()");
        my $userDbInitInfo = ($java::lang::Object::jloaded{'org::allbinary::business::init::db::UserDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::UserDbInitInfo'))->new(0);
        $userDbInitInfo->setJdbcDriver($self->{userJdbcDriver});
        $userDbInitInfo->setName($self->{userName});
        $userDbInitInfo->setUserName($self->{userUserName});
        $userDbInitInfo->setPassword($self->{userPassword});
        $userDbInitInfo->setSchema($self->{userSchema});
        $userDbInitInfo->setServer($self->{userServer});
        $userDbInitInfo->setPort($self->{userPort});
        $userDbInitInfo->setHasRead(1);
        $userDbInitInfo->write();
        my $historyDbInitInfo = ($java::lang::Object::jloaded{'org::allbinary::business::init::db::HistoryDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::HistoryDbInitInfo'))->new(0);
        $historyDbInitInfo->setJdbcDriver($self->{historyJdbcDriver});
        $historyDbInitInfo->setName($self->{historyName});
        $historyDbInitInfo->setUserName($self->{historyUserName});
        $historyDbInitInfo->setPassword($self->{historyPassword});
        $historyDbInitInfo->setSchema($self->{historySchema});
        $historyDbInitInfo->setServer($self->{historyServer});
        $historyDbInitInfo->setPort($self->{historyPort});
        $historyDbInitInfo->setHasRead(1);
        $historyDbInitInfo->write();
        my $logDbInitInfo = ($java::lang::Object::jloaded{'org::allbinary::business::init::db::LogDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::LogDbInitInfo'))->new(0);
        $logDbInitInfo->setJdbcDriver($self->{logJdbcDriver});
        $logDbInitInfo->setName($self->{logName});
        $logDbInitInfo->setUserName($self->{logUserName});
        $logDbInitInfo->setPassword($self->{logPassword});
        $logDbInitInfo->setSchema($self->{logSchema});
        $logDbInitInfo->setServer($self->{logServer});
        $logDbInitInfo->setPort($self->{logPort});
        $logDbInitInfo->setHasRead(1);
        $logDbInitInfo->write();
        my $staticPagesDbInitInfo = ($java::lang::Object::jloaded{'org::allbinary::business::init::db::StaticPagesDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::StaticPagesDbInitInfo'))->new(0);
        $staticPagesDbInitInfo->setJdbcDriver($self->{staticPagesJdbcDriver});
        $staticPagesDbInitInfo->setName($self->{staticPagesName});
        $staticPagesDbInitInfo->setUserName($self->{staticPagesUserName});
        $staticPagesDbInitInfo->setPassword($self->{staticPagesPassword});
        $staticPagesDbInitInfo->setSchema($self->{staticPagesSchema});
        $staticPagesDbInitInfo->setServer($self->{staticPagesServer});
        $staticPagesDbInitInfo->setPort($self->{staticPagesPort});
        $staticPagesDbInitInfo->setHasRead(1);
        $staticPagesDbInitInfo->write();
        my $inventoryDbInitInfo = ($java::lang::Object::jloaded{'org::allbinary::business::init::db::InventoryDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::InventoryDbInitInfo'))->new(0);
        $inventoryDbInitInfo->setJdbcDriver($self->{inventoryJdbcDriver});
        $inventoryDbInitInfo->setName($self->{inventoryName});
        $inventoryDbInitInfo->setUserName($self->{inventoryUserName});
        $inventoryDbInitInfo->setPassword($self->{inventoryPassword});
        $inventoryDbInitInfo->setSchema($self->{inventorySchema});
        $inventoryDbInitInfo->setServer($self->{inventoryServer});
        $inventoryDbInitInfo->setPort($self->{inventoryPort});
        $inventoryDbInitInfo->setHasRead(1);
        $inventoryDbInitInfo->write();
        $self->{logUtil}->putF("Created DB connection files", $self, "set()");
}

use java::lang::Object ();
use java::util::HashMap ();
# use java::util::Map ();
use java::util::Set ();
# lazy: use org::allbinary::business::init::db::HistoryDbInitInfo ();
# lazy: use org::allbinary::business::init::db::InventoryDbInitInfo ();
# lazy: use org::allbinary::business::init::db::LogDbInitInfo ();
# lazy: use org::allbinary::business::init::db::StaticPagesDbInitInfo ();
# lazy: use org::allbinary::business::init::db::UserDbInitInfo ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::business::installer::InitializerData ();

1;

