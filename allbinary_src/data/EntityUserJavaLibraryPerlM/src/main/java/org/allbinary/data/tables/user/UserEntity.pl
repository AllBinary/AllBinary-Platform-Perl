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

package org::allbinary::data::tables::user::UserEntity;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlBean','org::allbinary::data::tables::user::UserEntityInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{tableName} = "user";
    $self->{COMMAND_SUCCESS_FOR_USER} = "Command Success for user: ";
    $self->{PASSWORD_LABEL} = " Password: ";
    $self->{EQUALS} = "==";
    $self->{COMMAND_SUCCESS_BUT_LOGIN_FAILED} = "Command Success but login failed for user: ";
    $self->{INVALID_PASSWORD_LABEL} = " Password: \n\"";
    $self->{NOT_EQUAL} = "\"!=\"";
    $self->{END_QUOTES} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{QUOTE};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::business::init::db::UserDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::UserDbInitInfo'))->new());
    _init_fields($self);
        # super(...) made $self above
        $self->setTableName($self->{tableName});
    return $self;
}


sub insert {
    my ($self, $values) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::insert');
        try {
            $self->SUPER::insert($values);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::user::UserEntity', 'INSERT'));
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::user::UserEntity', 'INSERT'), $e);
            }
            } else { die $jexception; }}
}


# throws Exception
sub getAdministrators {
    my ($self) = @_;
    return $self->SUPER::getAdministrators(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAdministrators');
        return $self->getUsersWithRole(($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleFactory'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleFactory'))->getInstance()->{ADMINISTRATOR});
}


# throws Exception
sub getStoreManagers {
    my ($self, $storeFrontInterface) = @_;
    return $self->SUPER::getStoreManagers(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::context::modules::storefront::StoreFrontInterface'))) && __PACKAGE__->can('SUPER::getStoreManagers');
        my $keysAndValues = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $usersVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $keysAndValues->put(java::lang::Object::jstring(($org::allbinary::business::user::role::UserRoleData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::role::UserRoleData', 'NAME'))), java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleFactory'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleFactory'))->getInstance()->{STOREMANAGER}));
        $keysAndValues->put(($org::allbinary::business::user::UserData::PERMISSIONS // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PERMISSIONS')), $storeFrontInterface->getName());
        my $usersHashMapVector = $self->SUPER::getRows($keysAndValues);
        my $size = $usersHashMapVector->size();
        for (my $i = 0; $i < $size; $i++) {
            my $userHashMap = $usersHashMapVector->get($i);
            if (defined($userHashMap)) {
                $usersVector->add(($java::lang::Object::jloaded{'org::allbinary::business::user::modules::User'} // java::lang::Object::jload('org::allbinary::business::user::modules::User'))->new($userHashMap));
            }
        }
        return $usersVector;
}


# throws Exception
sub getCustomers {
    my ($self) = @_;
    return $self->SUPER::getCustomers(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCustomers');
        return $self->getUsersWithRole(($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleFactory'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleFactory'))->getInstance()->{CUSTOMER});
}


# throws Exception
sub getUsersWithRole {
    my ($self, $userRole) = @_;
    return $self->SUPER::getUsersWithRole(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::role::UserRole'))) && __PACKAGE__->can('SUPER::getUsersWithRole');
        my $keysAndValues = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $usersVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $keysAndValues->put(java::lang::Object::jstring(($org::allbinary::business::user::role::UserRoleData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::role::UserRoleData', 'NAME'))), java::lang::Object::jstring($userRole));
        my $usersHashMapVector = $self->SUPER::getRows($keysAndValues);
        my $size = $usersHashMapVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $userHashMap = $usersHashMapVector->get($index);
            if (defined($userHashMap)) {
                $usersVector->add(($java::lang::Object::jloaded{'org::allbinary::business::user::modules::User'} // java::lang::Object::jload('org::allbinary::business::user::modules::User'))->new($userHashMap));
            }
        }
        return $usersVector;
}


# throws Exception
sub getUsers {
    my ($self, $storeFrontInterface) = @_;
    return $self->SUPER::getUsers(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::context::modules::storefront::StoreFrontInterface'))) && __PACKAGE__->can('SUPER::getUsers');
        my $keysAndValues = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $usersVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $keysAndValues->put(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}, $storeFrontInterface->getName());
        my $usersHashMapVector = $self->SUPER::getRows($keysAndValues);
        my $size = $usersHashMapVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $userHashMap = $usersHashMapVector->get($index);
            if (defined($userHashMap)) {
                $usersVector->add(($java::lang::Object::jloaded{'org::allbinary::business::user::modules::User'} // java::lang::Object::jload('org::allbinary::business::user::modules::User'))->new($userHashMap));
            }
        }
        return $usersVector;
}


# throws Exception
sub getUser {
    my ($self, $userName) = @_;
    return $self->SUPER::getUser(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getUser');
        my $row = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $row->put(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $userName);
        my $userHashMap = $self->SUPER::getRow($row);
        if (defined($userHashMap)) {
            return ($java::lang::Object::jloaded{'org::allbinary::business::user::CreateUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::CreateUserFactory'))->getInstance($userHashMap);
        } else {
            return undef;
        }
}


sub deleteWhere {
    my ($self, $key, $value) = @_;
    return $self->SUPER::deleteWhere(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::deleteWhere');
        try {
            $self->SUPER::deleteWhere($key, $value);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, "deleteWhere");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "deleteWhere", $e);
            }
            } else { die $jexception; }}
}


sub login {
    my ($self, $userName, $password) = @_;
    return $self->SUPER::login(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::login');
        try {
            my $isUserNameAndPasswordCorrect = 0;
            my $result = $self->SUPER::getField(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $userName, ($org::allbinary::business::user::UserData::PASSWORD // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PASSWORD')));
            my $encryption = $self->SUPER::getField(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $userName, ($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{ENCRYPTION});
            if (defined($encryption) && ($encryption cmp $self->{stringUtil}->{EMPTY_STRING}) != 0) {
                $isUserNameAndPasswordCorrect = ($result cmp ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::SuperCrypt'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::SuperCrypt'))->new(int($encryption // java::lang::Object::jnpe()))->encrypt($password));
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    $self->{logUtil}->putF("Command Success but login failed for user: " . ($userName // 'null') . " because user did not exist", $self, "login");
                }
                return ($org::allbinary::globals::GLOBALS2::LOGINFAILED // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'LOGINFAILED'));
            }
            if ($isUserNameAndPasswordCorrect == 0) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append($self->{COMMAND_SUCCESS_FOR_USER});
                    $stringBuffer->append($userName);
                    $stringBuffer->append($self->{PASSWORD_LABEL});
                    $stringBuffer->append($password);
                    $stringBuffer->append($self->{EQUALS});
                    $stringBuffer->append($result);
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "login");
                }
                return ($org::allbinary::globals::GLOBALS2::LOGINSUCCESS // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'LOGINSUCCESS'));
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append($self->{COMMAND_SUCCESS_BUT_LOGIN_FAILED});
                    $stringBuffer->append($userName);
                    $stringBuffer->append($self->{INVALID_PASSWORD_LABEL});
                    $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::SuperCrypt'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::SuperCrypt'))->new(int($encryption // java::lang::Object::jnpe()))->encrypt($password));
                    $stringBuffer->append($self->{NOT_EQUAL});
                    $stringBuffer->append($result);
                    $stringBuffer->append($self->{END_QUOTES});
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "login");
                }
                return ($org::allbinary::globals::GLOBALS2::LOGINFAILED // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'LOGINFAILED'));
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "login", $e);
            }
            return "Error";
            } else { die $jexception; }}
}


sub update {
    my ($self, $userName, $updatedValues) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::update');
        $self->SUPER::updateWhere(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $userName, $updatedValues);
}


sub dropTables {
    my ($self) = @_;
    return $self->SUPER::dropTables(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::dropTables');
        return $self->SUPER::dropTable();
}


sub createTableStatement {
    my ($self) = @_;
    return $self->SUPER::createTableStatement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTableStatement');
        my $entryData = ($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{CREATE_TABLE})->append($self->{tableName})->append($self->{sqlStrings}->{START})->append(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::UserData::PREFIXNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PREFIXNAME')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::UserData::FIRSTNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'FIRSTNAME')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::UserData::LASTNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'LASTNAME')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::UserData::MIDDLENAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'MIDDLENAME')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::UserData::SUFFIXNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'SUFFIXNAME')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::UserData::COMPANY // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'COMPANY')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::UserData::POSITIONATCOMPANY // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'POSITIONATCOMPANY')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::UserData::MAINEMAIL // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'MAINEMAIL')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::UserData::SECONDARYEMAIL // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'SECONDARYEMAIL')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::UserData::HOMEPHONE // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'HOMEPHONE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::UserData::CELLPHONE // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'CELLPHONE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::UserData::WORKPHONE // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'WORKPHONE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::UserData::OTHERCONTACT // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'OTHERCONTACT')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::UserData::ELECTRONICDEVICE // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'ELECTRONICDEVICE')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::UserData::FAX // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'FAX')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(java::lang::Object::jstring(($org::allbinary::business::user::role::UserRoleData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::role::UserRoleData', 'NAME'))))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append(($org::allbinary::business::user::UserData::CONFIGURATION // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'CONFIGURATION')))->append($self->{sqlTypeStrings}->{BLOB_NOT_NULL})->append(($org::allbinary::business::user::UserData::PERMISSIONS // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PERMISSIONS')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append($entryData->{ENCRYPTION})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append(($org::allbinary::business::user::UserData::SECRET // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'SECRET')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append(($org::allbinary::business::user::UserData::PASSWORD // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PASSWORD')))->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL})->append($entryData->{ENABLE})->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN})->append($entryData->{TIMECREATED})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append($entryData->{LASTMODIFIED})->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL})->append($self->{sqlStrings}->{PRIMARY_KEY})->append(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')))->append($self->{sqlStrings}->{END});
        return java::lang::Object::jstring($stringBuffer);
}


sub createTable {
    my ($self) = @_;
    return $self->SUPER::createTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTable');
        return $self->SUPER::createTable($self->createTableStatement());
}


sub dropTable {
    my ($self) = @_;
    return $self->SUPER::dropTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::dropTable');
        return $self->SUPER::dropTable();
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::business::init::db::UserDbInitInfo ();
# lazy: use org::allbinary::business::user::CreateUserFactory ();
use org::allbinary::business::user::UserData ();
# lazy: use org::allbinary::business::user::UserInterface ();
# lazy: use org::allbinary::business::user::modules::User ();
# lazy: use org::allbinary::business::user::role::UserRole ();
use org::allbinary::business::user::role::UserRoleData ();
# lazy: use org::allbinary::business::user::role::UserRoleFactory ();
use org::allbinary::globals::GLOBALS2 ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlBean ();
# lazy: use org::allbinary::logic::control::crypt::SuperCrypt ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tables::user::UserEntityInterface ();

1;

