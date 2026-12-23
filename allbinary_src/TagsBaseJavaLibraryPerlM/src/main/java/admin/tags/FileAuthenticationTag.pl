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

package admin::tags::FileAuthenticationTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'tags::CustomTagSupport';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{attemptsInteger} = undef unless exists $self->{attemptsInteger};
    $self->{weblisketSession} = undef unless exists $self->{weblisketSession};
    $self->{request} = undef unless exists $self->{request};
    $self->{command} = undef unless exists $self->{command};
    $self->{userName} = undef unless exists $self->{userName};
    $self->{password} = undef unless exists $self->{password};
    $self->{newPassword} = undef unless exists $self->{newPassword};
    $self->{authenticated} = undef unless exists $self->{authenticated};
    $self->{sessionUserName} = undef unless exists $self->{sessionUserName};
    $self->{role} = undef unless exists $self->{role};
    $self->{timeout} = undef unless exists $self->{timeout};
    $self->{roles} = undef unless exists $self->{roles};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub setCommand {
    my ($self, $command) = @_;
    return $self->SUPER::setCommand(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCommand');
        $self->{command} = $command;
}


sub setUserName {
    my ($self, $userName) = @_;
    return $self->SUPER::setUserName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setUserName');
        $self->{userName} = $userName;
}


sub setPassword {
    my ($self, $value) = @_;
    return $self->SUPER::setPassword(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPassword');
        $self->{password} = $value;
}


sub setNewPassword {
    my ($self, $value) = @_;
    return $self->SUPER::setNewPassword(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setNewPassword');
        $self->{newPassword} = $value;
}


sub setRoles {
    my ($self, $values) = @_;
    return $self->SUPER::setRoles(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setRoles');
        $self->{roles} = $values;
}


sub makeSessionValid {
    my ($self, $storedRole, $userName) = @_;
    return $self->SUPER::makeSessionValid(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::role::BasicUserRole'))) && __PACKAGE__->can('SUPER::makeSessionValid');
        $self->{weblisketSession}->setAuthenticated();
        $self->{weblisketSession}->setRole($storedRole);
        $self->{weblisketSession}->setUserName($userName);
        $self->{request}->removeAttribute(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::REMOVABLEUSERNAME // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'REMOVABLEUSERNAME')));
        $self->{request}->removeAttribute(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::REMOVABLEPASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'REMOVABLEPASSWORD')));
}


sub getFormData {
    my ($self) = @_;
    return $self->SUPER::getFormData(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFormData');
        $self->{authenticated} = $self->{weblisketSession}->getAuthentication();
        $self->{sessionUserName} = $self->{weblisketSession}->getUserName();
        $self->{role} = $self->{weblisketSession}->getRole();
        $self->{attemptsInteger} = $self->{weblisketSession}->getAttempts();
        $self->{timeout} = $self->{weblisketSession}->getTimeout();
}


sub nextAttempt {
    my ($self) = @_;
    return $self->SUPER::nextAttempt(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextAttempt');
        if (defined($self->{attemptsInteger}) && int($self->{attemptsInteger} // java::lang::Object::jnpe()) > 0) {
            $self->{weblisketSession}->setAttempts(((((int($self->{attemptsInteger} // java::lang::Object::jnpe()) + 1) & 4294967295) ^ 2147483648) - 2147483648));
        } else {
            $self->{weblisketSession}->setAttempts(1);
        }
}


# throws LicensingException
sub changePassword {
    my ($self) = @_;
    return $self->SUPER::changePassword(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::changePassword');
        try {
            my $userName = $self->{request}->getParameter(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::REMOVABLEUSERNAME // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'REMOVABLEUSERNAME')));
            my $password = $self->{request}->getParameter(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::REMOVABLEPASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'REMOVABLEPASSWORD')));
            my $newPassword = $self->{request}->getParameter(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::REMOVABLENEWPASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'REMOVABLENEWPASSWORD')));
            my $newReenteredPassword = $self->{request}->getParameter(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::REMOVABLEREENTERNEWPASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'REMOVABLEREENTERNEWPASSWORD')));
            if (($newPassword cmp $newReenteredPassword) != 0) {
                return 0;
            }
            my $installerInfo = ($java::lang::Object::jloaded{'org::allbinary::business::init::InstallerInfo'} // java::lang::Object::jload('org::allbinary::business::init::InstallerInfo'))->new();
            if ($installerInfo->isValid($userName, $password)) {
                $installerInfo->setPassword($newPassword);
                $installerInfo->write();
                $self->{weblisketSession}->setUserName($userName);
                $self->{weblisketSession}->setPassword($newPassword);
                return 1;
            }
            return 0;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "invalidateSession()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub invalidateSession {
    my ($self) = @_;
    return $self->SUPER::invalidateSession(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::invalidateSession');
        try {
            $self->{weblisketSession}->clear();
            return int(($javax::servlet::jsp::tagext::TagSupport::EVAL_BODY_INCLUDE // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'EVAL_BODY_INCLUDE')) // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "invalidateSession()", $e);
            }
            return ((((($javax::servlet::jsp::tagext::TagSupport::SKIP_BODY // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'SKIP_BODY'))) & 4294967295) ^ 2147483648) - 2147483648);
            } else { die $jexception; }}
}


# throws LicensingException
sub isSessionOld {
    my ($self) = @_;
    return $self->SUPER::isSessionOld(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isSessionOld');
        try {
            if (defined($self->{role})) {
                my $timeCreated = $self->{weblisketSession}->getCreationTime();
                my $sessionTimout = $self->{role}->getSessionTimeout();
                my $calendar = 'java::util::Calendar'->getInstance();
                my $timeFirst = $calendar->getTimeInMillis() - $sessionTimout;
                if ($timeFirst > $timeCreated) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{AUTHENTICATION})) {
                        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                        $stringBuffer->append("Session Is Old - Timeout: ");
                        $stringBuffer->appendlong($sessionTimout);
                        $stringBuffer->append(" Eval: ");
                        $stringBuffer->appendlong($timeFirst);
                        $stringBuffer->append(" > ");
                        $stringBuffer->appendlong($timeCreated);
                        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "isSessionOld()");
                    }
                    return (1 // java::lang::Object::jnpe());
                }
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{AUTHENTICATION})) {
                    $self->{logUtil}->putF("Role Is Not In Session", $self, "isSessionOld()");
                }
            }
            return ($self->isRarelyUsedSession() // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "isSessionOld()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub isRarelyUsedSession {
    my ($self) = @_;
    return $self->SUPER::isRarelyUsedSession(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isRarelyUsedSession');
        if (defined($self->{role})) {
            my $timeCreated = $self->{weblisketSession}->getCreationTime();
            my $lastAccess = $self->{weblisketSession}->getLastAccessedTime();
            my $timePassed = $self->{role}->getSessionInactivityTimeout();
            my $calendar = 'java::util::Calendar'->getInstance();
            my $timeFirst = $calendar->getTimeInMillis() - $lastAccess;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{AUTHENTICATION})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Session Is Rarely Used - Timeout: ");
                $stringBuffer->appendlong($lastAccess);
                $stringBuffer->append(" Eval: ");
                $stringBuffer->appendlong($timeFirst);
                $stringBuffer->append(" > ");
                $stringBuffer->appendlong($timePassed);
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "isRarelyUsedSession()");
            }
        } else {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{AUTHENTICATION})) {
                $self->{logUtil}->putF("Role Is Not In Session", $self, "isRarelyUsedSession()");
            }
        }
        return 0;
}


# throws LicensingException
sub isRoleValid {
    my ($self) = @_;
    return $self->SUPER::isRoleValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isRoleValid');
        try {
            $self->makeSessionValid(($java::lang::Object::jloaded{'org::allbinary::business::user::role::BasicUserRoleFactory'} // java::lang::Object::jload('org::allbinary::business::user::role::BasicUserRoleFactory'))->getInstance()->{INSTALLER}, $self->{userName});
            return (1 // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "isRoleValid()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


# throws LicensingException
sub validRole {
    my ($self) = @_;
    return $self->SUPER::validRole(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::validRole');
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Trying New login<p>");
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to set valid role";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "validRole()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


# throws LicensingException
sub invalidRole {
    my ($self) = @_;
    return $self->SUPER::invalidRole(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::invalidRole');
        try {
            $self->{weblisketSession}->setAuthenticated(0);
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Sorry your username and password is invalid on this page.");
            $stringBuffer->append("Trying New login<p>");
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to set role invalid";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "invalidRole()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


# throws LicensingException
sub isAuthenticationSessionValid {
    my ($self) = @_;
    return $self->SUPER::isAuthenticationSessionValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isAuthenticationSessionValid');
        try {
            if (($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanUtil'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanUtil'))->getInstance()->getFromString($self->{authenticated})) {
                my $size = $self->{roles}->size();
                for (my $index = 0; $index < $size; $index++) {
                    my $mustBeOfRole = $self->{roles}->get($index);
                    if (defined($self->{sessionUserName}) && java::lang::Object::jequals($self->{role}, $mustBeOfRole)) {
                        return (1 // java::lang::Object::jnpe());
                    }
                }
                return (0 // java::lang::Object::jnpe());
            }
            return (0 // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "isAuthenticationSessionValid()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


# throws LicensingException
sub processIfNewLogin {
    my ($self) = @_;
    return $self->SUPER::processIfNewLogin(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processIfNewLogin');
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERERROR})) {
                $self->{logUtil}->putF("Starting for User: " . (substr($self->{userName} // 'null', 0) // 'null') . " Attempt: " . ($self->{weblisketSession}->getAttempts() // 'null'), $self, "processIfNewLogin()");
            }
            if (defined($self->{userName}) && ($self->{userName} cmp ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}) != 0 && defined($self->{password}) && ($self->{password} cmp ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}) != 0) {
                my $login = undef;
                my $installerInfo = ($java::lang::Object::jloaded{'org::allbinary::business::init::InstallerInfo'} // java::lang::Object::jload('org::allbinary::business::init::InstallerInfo'))->new();
                if ($installerInfo->isValid($self->{userName}, $self->{password})) {
                    $login = ($org::allbinary::globals::GLOBALS2::LOGINSUCCESS // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'LOGINSUCCESS'));
                } else {
                    $login = ($org::allbinary::globals::GLOBALS2::LOGINFAILED // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'LOGINFAILED'));
                }
                if (($login cmp ($org::allbinary::globals::GLOBALS2::LOGINSUCCESS // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'LOGINSUCCESS'))) == 0) {
                    $self->{weblisketSession}->setAttempts(0);
                    return (1 // java::lang::Object::jnpe());
                }
                $self->nextAttempt();
                return (0 // java::lang::Object::jnpe());
            }
            $self->nextAttempt();
            return (0 // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "processIfNewLogin()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


# throws LicensingException
sub processInvalidation {
    my ($self) = @_;
    return $self->SUPER::processInvalidation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processInvalidation');
        try {
            if (($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanUtil'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanUtil'))->getInstance()->getFromString($self->{timeout})) {
                $self->invalidateSession();
                return (1 // java::lang::Object::jnpe());
            }
            {;
                $self->{weblisketSession}->setTimeout(($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{TRUE_STRING});
                return (0 // java::lang::Object::jnpe());
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "isSetToInvalidate()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


# throws JspTagException
sub doStartTag {
    my ($self) = @_;
    return $self->SUPER::doStartTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doStartTag');
        try {
            my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
            $self->{request} = $self->{pageContext}->getRequest();
            $self->{weblisketSession} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::session::BasicWeblisketSession'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::session::BasicWeblisketSession'))->new($self->{pageContext});
            $self->getFormData();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                $self->{logUtil}->putF("Started", $self, $self->{tagStrings}->{DO_START_TAG});
            }
            if (defined($self->{command})) {
                if (($self->{command} cmp ($org::allbinary::globals::GLOBALS2::CHANGEPASSWORD // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'CHANGEPASSWORD'))) == 0) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                        $self->{logUtil}->putF("Change Password", $self, $self->{tagStrings}->{DO_START_TAG});
                    }
                    if (!($self->changePassword())) {
                        $self->{pageContext}->getOut()->print("Password Change Attempt Failed.<p>");
                        return ((((java::lang::Object::jstatic('admin::tags::FileAuthenticationTag', 'EVAL_BODY_INCLUDE')) & 4294967295) ^ 2147483648) - 2147483648);
                    } else {
                        $self->{pageContext}->getOut()->print("Password Changed Successfully.<p>");
                        return ((((java::lang::Object::jstatic('admin::tags::FileAuthenticationTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
                    }
                } elsif (($self->{command} cmp ($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::INVALIDATESESSION // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'INVALIDATESESSION'))) == 0) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                        $self->{logUtil}->putF("INVALIDATESESSION", $self, $self->{tagStrings}->{DO_START_TAG});
                    }
                    return $self->invalidateSession();
                } else {
                    if ($self->isSessionOld()) {
                        if ($self->processInvalidation()) {
                            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                                $self->{logUtil}->putF("Processing Invalidation", $self, $self->{tagStrings}->{DO_START_TAG});
                            }
                            $self->{pageContext}->getOut()->print("Please login again.<p>");
                            if (($self->{command} cmp ($org::allbinary::globals::GLOBALS2::PROCESSBODYIFAUTHENTICATED // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) == 0) {
                                return ((((($javax::servlet::jsp::tagext::TagSupport::SKIP_BODY // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'SKIP_BODY'))) & 4294967295) ^ 2147483648) - 2147483648);
                            } else {
                                return ((((($javax::servlet::jsp::tagext::TagSupport::EVAL_BODY_INCLUDE // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'EVAL_BODY_INCLUDE'))) & 4294967295) ^ 2147483648) - 2147483648);
                            }
                        } else {
                            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                                $self->{logUtil}->putF("Preparing session for invalidation", $self, $self->{tagStrings}->{DO_START_TAG});
                            }
                            if (($self->{command} cmp ($org::allbinary::globals::GLOBALS2::PROCESSBODYIFAUTHENTICATED // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) == 0) {
                                return ((((($javax::servlet::jsp::tagext::TagSupport::SKIP_BODY // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'SKIP_BODY'))) & 4294967295) ^ 2147483648) - 2147483648);
                            } else {
                                return ((((($javax::servlet::jsp::tagext::TagSupport::EVAL_BODY_INCLUDE // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'EVAL_BODY_INCLUDE'))) & 4294967295) ^ 2147483648) - 2147483648);
                            }
                        }
                    }
                    if ((!defined($self->{userName}) || ($self->{userName} cmp $stringUtil->{EMPTY_STRING}) == 0) && (!defined($self->{password}) || ($self->{password} cmp $stringUtil->{EMPTY_STRING}) == 0) && defined($self->{roles}) && $self->isAuthenticationSessionValid()) {
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                            $self->{logUtil}->putF("Authenticated session is valid", $self, $self->{tagStrings}->{DO_START_TAG});
                        }
                        if (($self->{command} cmp ($org::allbinary::globals::GLOBALS2::PROCESSBODYIFAUTHENTICATED // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) == 0) {
                            return ((((($javax::servlet::jsp::tagext::TagSupport::EVAL_BODY_INCLUDE // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'EVAL_BODY_INCLUDE'))) & 4294967295) ^ 2147483648) - 2147483648);
                        } else {
                            return ((((($javax::servlet::jsp::tagext::TagSupport::SKIP_BODY // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'SKIP_BODY'))) & 4294967295) ^ 2147483648) - 2147483648);
                        }
                    }
                    if (defined($self->{userName}) && defined($self->{password}) && $self->processIfNewLogin()) {
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                            $self->{logUtil}->putF("Processing new login.", $self, $self->{tagStrings}->{DO_START_TAG});
                        }
                        if ($self->isRoleValid()) {
                            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                                $self->{logUtil}->putF("Role is valid - Processing new login", $self, $self->{tagStrings}->{DO_START_TAG});
                            }
                            $self->{pageContext}->getOut()->print($self->validRole());
                            if (($self->{command} cmp ($org::allbinary::globals::GLOBALS2::PROCESSBODYIFAUTHENTICATED // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) == 0) {
                                return ((((java::lang::Object::jstatic('admin::tags::FileAuthenticationTag', 'EVAL_BODY_INCLUDE')) & 4294967295) ^ 2147483648) - 2147483648);
                            } else {
                                return ((((java::lang::Object::jstatic('admin::tags::FileAuthenticationTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
                            }
                        } else {
                            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                                $self->{logUtil}->putF("Role is not valid - Processing new login", $self, $self->{tagStrings}->{DO_START_TAG});
                            }
                            $self->{pageContext}->getOut()->print($self->invalidRole());
                            if (($self->{command} cmp ($org::allbinary::globals::GLOBALS2::PROCESSBODYIFAUTHENTICATED // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) == 0) {
                                return ((((java::lang::Object::jstatic('admin::tags::FileAuthenticationTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
                            } else {
                                return ((((java::lang::Object::jstatic('admin::tags::FileAuthenticationTag', 'EVAL_BODY_INCLUDE')) & 4294967295) ^ 2147483648) - 2147483648);
                            }
                        }
                    } else {
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                            $self->{logUtil}->putF("Invalid Login", $self, $self->{tagStrings}->{DO_START_TAG});
                        }
                        if (defined($self->{userName}) && ($self->{userName} cmp ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}) != 0 && defined($self->{password}) && ($self->{password} cmp ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}) != 0) {
                            $self->{pageContext}->getOut()->print("Sorry your username and/or password is invalid.<p>");
                        }
                    }
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                        $stringBuffer->append("Major authentication error - userName: ");
                        $stringBuffer->append($self->{userName});
                        $stringBuffer->append(" Password: ");
                        $stringBuffer->append($self->{password});
                        $stringBuffer->append(" Command: ");
                        $stringBuffer->append($self->{command});
                        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{tagStrings}->{DO_START_TAG});
                    }
                    if (($self->{command} cmp ($org::allbinary::globals::GLOBALS2::PROCESSBODYIFAUTHENTICATED // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) == 0) {
                        return ((((($javax::servlet::jsp::tagext::TagSupport::SKIP_BODY // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'SKIP_BODY'))) & 4294967295) ^ 2147483648) - 2147483648);
                    } else {
                        return ((((($javax::servlet::jsp::tagext::TagSupport::EVAL_BODY_INCLUDE // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'EVAL_BODY_INCLUDE'))) & 4294967295) ^ 2147483648) - 2147483648);
                    }
                }
            }
            return ((((java::lang::Object::jstatic('admin::tags::FileAuthenticationTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagLicensingRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('admin::tags::FileAuthenticationTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('admin::tags::FileAuthenticationTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::util::Calendar ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::JspTagException ();
# use javax::servlet::jsp::tagext::TagSupport ();
# lazy: use org::allbinary::business::init::InstallerInfo ();
# lazy: use org::allbinary::business::user::role::BasicUserRole ();
# lazy: use org::allbinary::business::user::role::BasicUserRoleFactory ();
# lazy: use org::allbinary::logic::communication::http::request::AbResponseHandler ();
# lazy: use org::allbinary::logic::communication::http::request::session::BasicWeblisketSession ();
use org::allbinary::logic::communication::http::request::session::WeblisketSessionData ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::logic::java::bool::BooleanUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
use tags::CustomTagSupport ();
use org::allbinary::globals::GLOBALS2 ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

