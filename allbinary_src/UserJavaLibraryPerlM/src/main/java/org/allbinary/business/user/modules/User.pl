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

package org::allbinary::business::user::modules::User;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::user::UserInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{userName} = undef unless exists $self->{userName};
    $self->{prefixName} = undef unless exists $self->{prefixName};
    $self->{firstName} = undef unless exists $self->{firstName};
    $self->{lastName} = undef unless exists $self->{lastName};
    $self->{middleName} = undef unless exists $self->{middleName};
    $self->{suffixName} = undef unless exists $self->{suffixName};
    $self->{company} = undef unless exists $self->{company};
    $self->{positionAtCompany} = undef unless exists $self->{positionAtCompany};
    $self->{mainEmail} = undef unless exists $self->{mainEmail};
    $self->{secondaryEmail} = undef unless exists $self->{secondaryEmail};
    $self->{homePhone} = undef unless exists $self->{homePhone};
    $self->{cellPhone} = undef unless exists $self->{cellPhone};
    $self->{workPhone} = undef unless exists $self->{workPhone};
    $self->{otherContact} = undef unless exists $self->{otherContact};
    $self->{electronicDevice} = undef unless exists $self->{electronicDevice};
    $self->{fax} = undef unless exists $self->{fax};
    $self->{role} = undef unless exists $self->{role};
    $self->{encryption} = undef unless exists $self->{encryption};
    $self->{secret} = undef unless exists $self->{secret};
    $self->{password} = undef unless exists $self->{password};
    $self->{enable} = undef unless exists $self->{enable};
    $self->{permissions} = undef unless exists $self->{permissions};
    $self->{userConfigurationInterface} = undef unless exists $self->{userConfigurationInterface};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of User takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return _new1_2($class, @arguments);
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{userConfigurationInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory'))->getInstance();
        $self->{password} = ($java::lang::Object::jloaded{'org::allbinary::business::user::password::Password'} // java::lang::Object::jload('org::allbinary::business::user::password::Password'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
    return $self;
}


sub _new1_1 {
    my ($class, $request) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->getFormData(($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::RequestParams'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::RequestParams'))->new($request)->toHashMap());
        $self->{userConfigurationInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory'))->getInstance($self->getRole());
    return $self;
}


sub _new1_2 {
    my ($class, $userHashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->getFormData($userHashMap);
        $self->{userConfigurationInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory'))->getInstance($self->getRole());
    return $self;
}


# throws Exception
sub getFormData {
    my ($self, $userHashMap) = @_;
        $self->{userName} = ($java::lang::Object::jloaded{'org::allbinary::business::user::username::UserName'} // java::lang::Object::jload('org::allbinary::business::user::username::UserName'))->new($userHashMap)->get();
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $passwordString = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::PASSWORD // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PASSWORD'))));
        my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
        if ($stringValidationUtil->isEmpty($self->{userName}) && $stringValidationUtil->isEmpty($passwordString)) {
            $self->{userName} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::REMOVABLEUSERNAME // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'REMOVABLEUSERNAME'))));
            $passwordString = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::REMOVABLEPASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'REMOVABLEPASSWORD'))));
        }
        my $encryption = $stringUtil->getNonNull($userHashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{ENCRYPTION}));
        my $secret = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::SECRET // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'SECRET'))));
        $self->{password} = ($java::lang::Object::jloaded{'org::allbinary::business::user::password::Password'} // java::lang::Object::jload('org::allbinary::business::user::password::Password'))->new($passwordString);
        $self->{prefixName} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::PREFIXNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PREFIXNAME'))));
        $self->{firstName} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::FIRSTNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'FIRSTNAME'))));
        $self->{lastName} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::LASTNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'LASTNAME'))));
        $self->{middleName} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::MIDDLENAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'MIDDLENAME'))));
        $self->{suffixName} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::SUFFIXNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'SUFFIXNAME'))));
        $self->{company} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::COMPANY // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'COMPANY'))));
        $self->{positionAtCompany} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::POSITIONATCOMPANY // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'POSITIONATCOMPANY'))));
        $self->{mainEmail} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::MAINEMAIL // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'MAINEMAIL'))));
        $self->{secondaryEmail} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::SECONDARYEMAIL // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'SECONDARYEMAIL'))));
        $self->{homePhone} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::HOMEPHONE // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'HOMEPHONE'))));
        $self->{cellPhone} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::CELLPHONE // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'CELLPHONE'))));
        $self->{workPhone} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::WORKPHONE // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'WORKPHONE'))));
        $self->{otherContact} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::OTHERCONTACT // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'OTHERCONTACT'))));
        $self->{electronicDevice} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::ELECTRONICDEVICE // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'ELECTRONICDEVICE'))));
        $self->{fax} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::FAX // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'FAX'))));
        $self->{role} = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->getRole($userHashMap->get(($org::allbinary::business::user::role::UserRoleData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::role::UserRoleData', 'NAME'))));
        $self->{permissions} = $stringUtil->getNonNull($userHashMap->get(($org::allbinary::business::user::UserData::PERMISSIONS // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PERMISSIONS'))));
        if (!($stringValidationUtil->isEmpty($self->{permissions})) && ($self->{permissions} cmp ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}) == 0) {
            $self->{permissions} = $stringUtil->getNonNull($userHashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}));
        } elsif (!defined($self->{permissions})) {
            $self->{permissions} = "No Permissions";
        }
        $self->{enable} = $stringUtil->getNonNull($userHashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{ENABLE}));
}


sub isValid {
    my ($self) = @_;
        try {
            my $valid = 1;
            if (!((($java::lang::Object::jloaded{'org::allbinary::business::user::username::UserName'} // java::lang::Object::jload('org::allbinary::business::user::username::UserName'))->getInstance()->isValid($self->{userName}) // java::lang::Object::jnpe()))) {
                $valid = 0;
            }
            if (!(($self->{password}->isValid() // java::lang::Object::jnpe()))) {
                $valid = 0;
            }
            my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
            if (!($stringValidationUtil->isValidRequired($self->{firstName}, 1, ($org::allbinary::business::user::UserData::MAXLEN // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'MAXLEN'))))) {
                $valid = 0;
            }
            if (!($stringValidationUtil->isValidRequired($self->{lastName}, 1, ($org::allbinary::business::user::UserData::MAXLEN // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'MAXLEN'))))) {
                $valid = 0;
            }
            if (!($stringValidationUtil->isValidRequired($self->{mainEmail}, 1, ($org::allbinary::business::user::UserData::MAXLEN // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'MAXLEN')))) || index($self->{mainEmail}, "\@") == -1) {
                $valid = 0;
            }
            return $valid;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VALIDATIONERROR})) {
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->put("Failed to validate form", $self, $commonStrings->{IS_VALID}, $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub validationInfo {
    my ($self) = @_;
        try {
            my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::business::user::username::UserName'} // java::lang::Object::jload('org::allbinary::business::user::username::UserName'))->getValidationInfo($self->{userName}));
            $stringBuffer->append($self->{password}->getValidationInfo());
            if (!($stringValidationUtil->isValidRequired($self->{firstName}, 1, ($org::allbinary::business::user::UserData::MAXLEN // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'MAXLEN'))))) {
                $stringBuffer->append("Please enter a valid First Name.<br />");
            }
            if (!($stringValidationUtil->isValidRequired($self->{lastName}, 1, ($org::allbinary::business::user::UserData::MAXLEN // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'MAXLEN'))))) {
                $stringBuffer->append("Please enter a valid Last Name.<br />");
            }
            if (!($stringValidationUtil->isValidRequired($self->{mainEmail}, 1, ($org::allbinary::business::user::UserData::MAXLEN // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'MAXLEN')))) || index($self->{mainEmail}, "\@") == -1) {
                $stringBuffer->append("Please enter a valid email address.<br />");
            }
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put("Failed to generate validation error info", $self, "validationInfo()", $e);
            }
            return "Error Validating Form";
            } else { die $jexception; }}
}


sub setUserName {
    my ($self, $value) = @_;
        $self->{userName} = $value;
}


sub setPrefixName {
    my ($self, $value) = @_;
        $self->{prefixName} = $value;
}


sub setFirstName {
    my ($self, $value) = @_;
        $self->{firstName} = $value;
}


sub setLastName {
    my ($self, $value) = @_;
        $self->{lastName} = $value;
}


sub setMiddleName {
    my ($self, $value) = @_;
        $self->{middleName} = $value;
}


sub setSuffixName {
    my ($self, $value) = @_;
        $self->{suffixName} = $value;
}


sub setCompany {
    my ($self, $value) = @_;
        $self->{company} = $value;
}


sub setPositionAtCompany {
    my ($self, $value) = @_;
        $self->{positionAtCompany} = $value;
}


sub setMainEmail {
    my ($self, $value) = @_;
        $self->{mainEmail} = $value;
}


sub setSecondaryEmail {
    my ($self, $value) = @_;
        $self->{secondaryEmail} = $value;
}


sub setHomePhone {
    my ($self, $value) = @_;
        $self->{homePhone} = $value;
}


sub setCellPhone {
    my ($self, $value) = @_;
        $self->{cellPhone} = $value;
}


sub setWorkPhone {
    my ($self, $value) = @_;
        $self->{workPhone} = $value;
}


sub setOtherContact {
    my ($self, $value) = @_;
        $self->{otherContact} = $value;
}


sub setElectronicContact {
    my ($self, $value) = @_;
        $self->{electronicDevice} = $value;
}


sub setFax {
    my ($self, $value) = @_;
        $self->{fax} = $value;
}


sub setRole {
    my ($self, $role) = @_;
        $self->{role} = $role;
}


sub setPermissions {
    my ($self, $value) = @_;
        $self->{permissions} = $value;
}


sub setEncryption {
    my ($self, $value) = @_;
        $self->{encryption} = $value;
}


sub setSecret {
    my ($self, $value) = @_;
        $self->{secret} = $value;
}


sub setPassword {
    my ($self, $value) = @_;
        $self->{password}->set($value);
}


sub enable {
    my ($self) = @_;
        $self->setEnable("Yes");
}


sub disable {
    my ($self) = @_;
        $self->setEnable("No");
}


sub setEnable {
    my ($self, $enable) = @_;
        $self->{enable} = $enable;
}


sub getUserName {
    my ($self) = @_;
        return $self->{userName};
}


sub getPrefixName {
    my ($self) = @_;
        return $self->{prefixName};
}


sub getFirstName {
    my ($self) = @_;
        return $self->{firstName};
}


sub getLastName {
    my ($self) = @_;
        return $self->{lastName};
}


sub getMiddleName {
    my ($self) = @_;
        return $self->{middleName};
}


sub getSuffixName {
    my ($self) = @_;
        return $self->{suffixName};
}


sub getCompany {
    my ($self) = @_;
        return $self->{company};
}


sub getPositionAtCompany {
    my ($self) = @_;
        return $self->{positionAtCompany};
}


sub getMainEmail {
    my ($self) = @_;
        return $self->{mainEmail};
}


sub getSecondaryEmail {
    my ($self) = @_;
        return $self->{secondaryEmail};
}


sub getHomePhone {
    my ($self) = @_;
        return $self->{homePhone};
}


sub getCellPhone {
    my ($self) = @_;
        return $self->{cellPhone};
}


sub getWorkPhone {
    my ($self) = @_;
        return $self->{workPhone};
}


sub getOtherContact {
    my ($self) = @_;
        return $self->{otherContact};
}


sub getElectronicContact {
    my ($self) = @_;
        return $self->{electronicDevice};
}


sub getFax {
    my ($self) = @_;
        return $self->{fax};
}


sub getRole {
    my ($self) = @_;
        return $self->{role};
}


sub getPermissions {
    my ($self) = @_;
        return $self->{permissions};
}


sub getEncryption {
    my ($self) = @_;
        return $self->{encryption};
}


sub getSecret {
    my ($self) = @_;
        return $self->{secret};
}


sub getPassword {
    my ($self) = @_;
        return $self->{password}->get();
}


# throws Exception
sub toVector {
    my ($self) = @_;
        my $values = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $values->add($self->{userName});
        $values->add($self->{prefixName});
        $values->add($self->{firstName});
        $values->add($self->{lastName});
        $values->add($self->{middleName});
        $values->add($self->{suffixName});
        $values->add($self->{company});
        $values->add($self->{positionAtCompany});
        $values->add($self->{mainEmail});
        $values->add($self->{secondaryEmail});
        $values->add($self->{homePhone});
        $values->add($self->{cellPhone});
        $values->add($self->{workPhone});
        $values->add($self->{otherContact});
        $values->add($self->{electronicDevice});
        $values->add($self->{fax});
        $values->add(java::lang::Object::jstring($self->getRole()));
        my $userConfigurationDomDocumentMapping = ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::configuration::UserConfigurationDomDocumentMapping'} // java::lang::Object::jload('org::allbinary::business::user::modules::configuration::UserConfigurationDomDocumentMapping'))->new($self->getUserConfigurationInterface());
        $values->add($userConfigurationDomDocumentMapping->toDomDocumentString());
        $values->add($self->{permissions});
        $values->addAllList($self->{password}->toVector($self->{secret}));
        $values->add($self->{enable});
        my $calendar = 'java::util::Calendar'->getInstance();
        my $time = ("" . ("" . ($calendar->getTimeInMillis())));
        $values->add($time);
        $values->add($time);
        return $values;
}


# throws Exception
sub toHashMap {
    my ($self) = @_;
        my $values = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $values->put(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $self->{userName});
        $values->put(($org::allbinary::business::user::UserData::PREFIXNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PREFIXNAME')), $self->{prefixName});
        $values->put(($org::allbinary::business::user::UserData::FIRSTNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'FIRSTNAME')), $self->{firstName});
        $values->put(($org::allbinary::business::user::UserData::LASTNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'LASTNAME')), $self->{lastName});
        $values->put(($org::allbinary::business::user::UserData::MIDDLENAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'MIDDLENAME')), $self->{middleName});
        $values->put(($org::allbinary::business::user::UserData::SUFFIXNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'SUFFIXNAME')), $self->{suffixName});
        $values->put(($org::allbinary::business::user::UserData::COMPANY // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'COMPANY')), $self->{company});
        $values->put(($org::allbinary::business::user::UserData::POSITIONATCOMPANY // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'POSITIONATCOMPANY')), $self->{positionAtCompany});
        $values->put(($org::allbinary::business::user::UserData::MAINEMAIL // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'MAINEMAIL')), $self->{mainEmail});
        $values->put(($org::allbinary::business::user::UserData::SECONDARYEMAIL // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'SECONDARYEMAIL')), $self->{secondaryEmail});
        $values->put(($org::allbinary::business::user::UserData::HOMEPHONE // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'HOMEPHONE')), $self->{homePhone});
        $values->put(($org::allbinary::business::user::UserData::CELLPHONE // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'CELLPHONE')), $self->{cellPhone});
        $values->put(($org::allbinary::business::user::UserData::WORKPHONE // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'WORKPHONE')), $self->{workPhone});
        $values->put(($org::allbinary::business::user::UserData::OTHERCONTACT // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'OTHERCONTACT')), $self->{otherContact});
        $values->put(($org::allbinary::business::user::UserData::ELECTRONICDEVICE // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'ELECTRONICDEVICE')), $self->{electronicDevice});
        $values->put(($org::allbinary::business::user::UserData::FAX // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'FAX')), $self->{fax});
        if (defined($self->getRole())) {
            $values->put(($org::allbinary::business::user::role::UserRoleData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::role::UserRoleData', 'NAME')), java::lang::Object::jstring($self->getRole()));
        }
        my $userConfigurationDomDocumentMapping = ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::configuration::UserConfigurationDomDocumentMapping'} // java::lang::Object::jload('org::allbinary::business::user::modules::configuration::UserConfigurationDomDocumentMapping'))->new($self->getUserConfigurationInterface());
        $values->put(($org::allbinary::business::user::UserData::CONFIGURATION // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'CONFIGURATION')), $userConfigurationDomDocumentMapping->toDomDocumentString());
        $values->put(($org::allbinary::business::user::UserData::PERMISSIONS // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'PERMISSIONS')), $self->{permissions});
        $values->putAll($self->{password}->toHashMap($self->{secret}));
        $values->put(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{ENABLE}, $self->{enable});
        my $calendar = 'java::util::Calendar'->getInstance();
        my $time = ("" . ("" . ($calendar->getTimeInMillis())));
        $values->put(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED}, $time);
        return $values;
}


sub toPasswordHashMap {
    my ($self) = @_;
        return $self->{password}->toHashMap($self->{secret});
}


sub validateSession {
    my ($self, $weblisketSession) = @_;
        $weblisketSession->setAuthenticated();
        $weblisketSession->setRole($self->getRole());
        $weblisketSession->setUserName($self->getUserName());
}


sub updateSession {
    my ($self, $weblisketSession) = @_;
}


sub isSessionValid {
    my ($self) = @_;
        return 1;
}


# throws Exception
sub getKey {
    my ($self) = @_;
        return $self->{userName};
}


sub toValidationInfoDoc {
    my ($self) = @_;
        return undef;
}


sub toValidationInfoNode {
    my ($self, $document) = @_;
        return undef;
}


sub getUserConfigurationInterface {
    my ($self) = @_;
        return $self->{userConfigurationInterface};
}


sub setUserConfigurationInterface {
    my ($self, $userConfigurationInterface) = @_;
        $self->{userConfigurationInterface} = $userConfigurationInterface;
}

use java::lang::Object ();
use java::util::Calendar ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::http::HttpServletRequest ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::entry::EntryData ();
use org::allbinary::business::user::UserData ();
use org::allbinary::business::user::UserInterface ();
# lazy: use org::allbinary::business::user::modules::configuration::UserConfigurationDomDocumentMapping ();
# lazy: use org::allbinary::business::user::modules::configuration::UserConfigurationInterface ();
# lazy: use org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory ();
# lazy: use org::allbinary::business::user::password::Password ();
# lazy: use org::allbinary::business::user::role::UserRole ();
# lazy: use org::allbinary::business::user::role::UserRoleB ();
use org::allbinary::business::user::role::UserRoleData ();
# lazy: use org::allbinary::business::user::username::UserName ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::http::request::RequestParams ();
use org::allbinary::logic::communication::http::request::session::WeblisketSessionData ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSessionInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

