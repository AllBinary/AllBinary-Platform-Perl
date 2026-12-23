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

package admin::taghelpers::AuthenticationHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::taghelpers::TagHelper';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{weblisketSession} = undef unless exists $self->{weblisketSession};
    $self->{authenticated} = undef unless exists $self->{authenticated};
    $self->{sessionUserName} = undef unless exists $self->{sessionUserName};
    $self->{role} = undef unless exists $self->{role};
    $self->{timeout} = undef unless exists $self->{timeout};
    $self->{attemptsInteger} = undef unless exists $self->{attemptsInteger};
}

sub new {
    my ($class, @arguments) = @_;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    die "No constructor of AuthenticationHelper takes " . scalar(@arguments) . " arguments";
}

sub _new2 {
    my ($class, @arguments) = @_;
    return _new2_1($class, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY')) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY'));
    return _new2_2($class, @arguments);
}


sub _new2_1 {
    my ($class, $hashMap, $pageContext) = @_;
    my $self = _new2_2($class, $hashMap, $pageContext->getRequest());
        # this(...) made $self above
    return $self;
}


sub _new2_2 {
    my ($class, $hashMap, $httpServletRequest) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{weblisketSession} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::session::WeblisketSession'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::session::WeblisketSession'))->new($hashMap, $httpServletRequest);
        $self->getFormData();
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{AUTHENTICATION})) {
            $self->{logUtil}->putF($self->outputSessionInfo(), $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
    return $self;
}


# throws Exception
sub getFormData {
    my ($self) = @_;
    return $self->SUPER::getFormData(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFormData');
        $self->{authenticated} = $self->{weblisketSession}->getAuthentication();
        $self->{sessionUserName} = $self->{weblisketSession}->getUserName();
        $self->{role} = $self->{weblisketSession}->getRole();
        $self->{attemptsInteger} = $self->{weblisketSession}->getAttempts();
        $self->{timeout} = $self->{weblisketSession}->getTimeout();
}


# throws Exception
sub invalidateSession {
    my ($self) = @_;
    return $self->SUPER::invalidateSession(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::invalidateSession');
        try {
            $self->{weblisketSession}->clear();
            return ($javax::servlet::jsp::tagext::TagSupport::EVAL_BODY_INCLUDE // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'EVAL_BODY_INCLUDE'));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{AUTHENTICATIONERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "invalidateSession()", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub isSessionOld {
    my ($self) = @_;
    return $self->SUPER::isSessionOld(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isSessionOld');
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
                return 1;
            }
        } else {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{AUTHENTICATION})) {
                $self->{logUtil}->putF("Role Is Not In Session", $self, "isSessionOld()");
            }
        }
        return $self->isRarelyUsedSession();
}


sub isRarelyUsedSession {
    my ($self) = @_;
    return $self->SUPER::isRarelyUsedSession(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isRarelyUsedSession');
        if (defined($self->{role})) {
            my $timeCreated = $self->{weblisketSession}->getCreationTime();
            my $lastAccess = $self->{weblisketSession}->getLastAccessedTime();
            my $inactivityAllowed = $self->{role}->getSessionInactivityTimeout();
            my $calendar = 'java::util::Calendar'->getInstance();
            my $timeFirst = $calendar->getTimeInMillis() - $lastAccess;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{AUTHENTICATION})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Session Is Rarely Used - Timeout: ");
                $stringBuffer->appendlong($lastAccess);
                $stringBuffer->append(" Eval: ");
                $stringBuffer->appendlong($timeFirst);
                $stringBuffer->append(" > ");
                $stringBuffer->appendlong($inactivityAllowed);
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "isRarelyUsedSession()");
            }
        } else {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{AUTHENTICATION})) {
                $self->{logUtil}->putF("Role Is Not In Session", $self, "isRarelyUsedSession()");
            }
        }
        return 0;
}


sub validRole {
    my ($self) = @_;
    return $self->SUPER::validRole(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::validRole');
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Trying New login<p/>");
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to set valid role";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{AUTHENTICATIONERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "validRole()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


sub invalidRole {
    my ($self) = @_;
    return $self->SUPER::invalidRole(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::invalidRole');
        try {
            $self->{weblisketSession}->setAuthenticated(0);
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Sorry your username and password is invalid on this page. ");
            $stringBuffer->append("Trying New login<p/>");
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to set role invalid";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{AUTHENTICATIONERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "invalidRole()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


# throws Exception
sub isAuthenticated {
    my ($self) = @_;
    return $self->SUPER::isAuthenticated(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isAuthenticated');
        if (($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanUtil'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanUtil'))->getInstance()->getFromString($self->{authenticated})) {
            return 1;
        } else {
            return 0;
        }
}


sub isAuthenticationSessionValid {
    my ($self, $roles) = @_;
    return $self->SUPER::isAuthenticationSessionValid(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::isAuthenticationSessionValid');
        try {
            if (defined($self->{role})) {
                if ($self->isAuthenticated()) {
                    if (defined($self->{sessionUserName})) {
                        my $basicUserRole = $self->{role}->getBasicUserRole();
                        my $basicUserRoleArray = $roles->toArray();
                        my $size = scalar(@{$basicUserRoleArray});
                        for (my $index = 0; $index < $size; $index++) {
                            my $mustBeOfRole = $basicUserRoleArray->[$index];
                            if (java::lang::Object::jequals($basicUserRole, $mustBeOfRole)) {
                                if (java::lang::Object::jequals($basicUserRole, ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleFactory'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleFactory'))->getInstance()->{CUSTOMER})) {
                                    my $userEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::UserEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::UserEntityFactory'))->getInstance();
                                    my $userInterface = $userEntityInterface->getUser($self->{sessionUserName});
                                    if (!(($userInterface->isSessionValid() // java::lang::Object::jnpe()))) {
                                        return 0;
                                    }
                                }
                                return 1;
                            }
                        }
                    }
                    return 0;
                }
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{AUTHENTICATION})) {
                    $self->{logUtil}->putF("Role Is Not In Session", $self, "isAuthenticationSessionValid()");
                }
            }
            return 0;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{AUTHENTICATIONERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "isAuthenticatedSessionValid()", $e);
            }
            return 0;
            } else { die $jexception; }}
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


sub processIfNewLogin {
    my ($self, $userName, $password) = @_;
    return $self->SUPER::processIfNewLogin(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::processIfNewLogin');
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{AUTHENTICATIONERROR})) {
                $self->{logUtil}->putF("Starting: " . ($userName // 'null'), $self, "processIfNewLogin()");
            }
            if (defined($userName) && ($userName cmp ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}) != 0 && defined($password) && ($password cmp ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}) != 0) {
                my $login = undef;
                my $userEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::UserEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::UserEntityFactory'))->getInstance();
                $login = $userEntityInterface->login($userName, $password);
                if (($login cmp ($org::allbinary::globals::GLOBALS2::LOGINSUCCESS // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'LOGINSUCCESS'))) == 0) {
                    my $userInterface = $userEntityInterface->getUser($userName);
                    if (($userInterface->isSessionValid() // java::lang::Object::jnpe())) {
                        $self->{weblisketSession}->setAttempts(0);
                        return 1;
                    }
                }
                $self->nextAttempt();
                return 0;
            }
            $self->nextAttempt();
            return 0;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{AUTHENTICATIONERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "processIfNewLogin()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub processInvalidation {
    my ($self) = @_;
    return $self->SUPER::processInvalidation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processInvalidation');
        try {
            if (($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanUtil'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanUtil'))->getInstance()->getFromString($self->{timeout})) {
                $self->invalidateSession();
                return 1;
            }
            {;
                $self->{weblisketSession}->setTimeout(($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{TRUE_STRING});
                return 0;
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{AUTHENTICATIONERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "processInvalidation()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub outputSessionInfo {
    my ($self) = @_;
    return $self->SUPER::outputSessionInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::outputSessionInfo');
        try {
            my $calendar = 'java::util::Calendar'->getInstance();
            my $timeCreated = $self->{weblisketSession}->getCreationTime();
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            my $lastAccess = $self->{weblisketSession}->getLastAccessedTime();
            $stringBuffer->append("Time Since Last Access: " . ($calendar->getTimeInMillis() - $lastAccess) . "<br/>\n");
            if (defined($self->{role})) {
                $stringBuffer->append("Auth: ");
                $stringBuffer->append($self->{authenticated});
                $stringBuffer->append(" UserName: ");
                $stringBuffer->append($self->{sessionUserName});
                $stringBuffer->append(" Role: ");
                $stringBuffer->append(java::lang::Object::jstring($self->{role}));
                $stringBuffer->append("<br/>\n");
                $stringBuffer->append("Time Left: ");
                $stringBuffer->appendlong(int(($self->{role}->getSessionTimeout() - ($calendar->getTimeInMillis() - $timeCreated))));
                $stringBuffer->append("<br/>\n");
                $stringBuffer->append("Inactivity Time Allowed: ");
                $stringBuffer->appendlong($self->{role}->getSessionTimeout());
                $stringBuffer->append("<br/>\n");
                $stringBuffer->append("Inactivity Time Allowed: ");
                $stringBuffer->appendlong($self->{role}->getSessionInactivityTimeout());
                $stringBuffer->append("<br/>\n");
            } else {
                $stringBuffer->append("Role Is Not Set<br/>\n");
            }
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            return "Error";
            } else { die $jexception; }}
}


sub getRole {
    my ($self) = @_;
    return $self->SUPER::getRole(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRole');
        return $self->{role};
}

use java::lang::Object ();
use java::util::Calendar ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::PageContext ();
# use javax::servlet::jsp::tagext::TagSupport ();
# lazy: use org::allbinary::business::user::UserInterface ();
# lazy: use org::allbinary::business::user::role::BasicUserRole ();
# lazy: use org::allbinary::business::user::role::UserRole ();
# lazy: use org::allbinary::business::user::role::UserRoleFactory ();
# lazy: use org::allbinary::data::tables::user::UserEntityFactory ();
# lazy: use org::allbinary::data::tables::user::UserEntityInterface ();
use org::allbinary::globals::GLOBALS2 ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSession ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::logic::java::bool::BooleanUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use admin::taghelpers::TagHelper ();

1;

