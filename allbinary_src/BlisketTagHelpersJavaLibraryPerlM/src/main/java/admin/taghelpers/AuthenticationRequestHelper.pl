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

package admin::taghelpers::AuthenticationRequestHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::taghelpers::TagHelper';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{abeClientInformation} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'))->getInstance();
    $self->{weblisketSession} = undef unless exists $self->{weblisketSession};
    $self->{request} = undef unless exists $self->{request};
}

sub new {
    my ($class, @arguments) = @_;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    die "No constructor of AuthenticationRequestHelper takes " . scalar(@arguments) . " arguments";
}

sub _new2 {
    my ($class, @arguments) = @_;
    return _new2_1($class, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY')) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY'));
    return _new2_2($class, @arguments);
}


sub _new2_1 {
    my ($class, $hashMap, $pageContext) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{weblisketSession} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::session::WeblisketSession'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::session::WeblisketSession'))->new($hashMap, $pageContext);
        $self->{request} = $pageContext->getRequest();
    return $self;
}


sub _new2_2 {
    my ($class, $hashMap, $httpServletRequest) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{weblisketSession} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::session::WeblisketSession'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::session::WeblisketSession'))->new($hashMap, $httpServletRequest);
        $self->{request} = $httpServletRequest;
    return $self;
}


# throws Exception
sub generateNewPassword {
    my ($self) = @_;
    return $self->SUPER::generateNewPassword(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::generateNewPassword');
        if (defined($self->{weblisketSession}) && defined($self->{weblisketSession}->getId())) {
            my $startIndex = length($self->{weblisketSession}->getId());
            if ($startIndex >= 8) {
                return do { my $js = $self->{weblisketSession}->getId(); my $jsb = $startIndex - 8; $jsb >= 0 && $jsb <= length($js) ? substr($js, $jsb) : java::lang::Object::jsubstring($js, $jsb) };
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', "Error Generating New Password");
            }
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "No Session Available For Generating New Password");
        }
}


sub newPassword {
    my ($self) = @_;
    return $self->SUPER::newPassword(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::newPassword');
        try {
            my $userName = $self->{request}->getParameter(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::REMOVABLEUSERNAME // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'REMOVABLEUSERNAME')));
            my $email = $self->{request}->getParameter(($org::allbinary::business::user::UserData::MAINEMAIL // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'MAINEMAIL')));
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPER})) {
                $self->{logUtil}->putF("Generating New Password For: " . ($userName // 'null'), $self, "newPassword()");
            }
            my $userEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::UserEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::UserEntityFactory'))->getInstance();
            my $userInterface = $userEntityInterface->getUser($userName);
            if (($userInterface->getMainEmail() cmp $email) != 0) {
                if (defined($userInterface->getSecondaryEmail()) && ($userInterface->getSecondaryEmail() cmp $email) != 0) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPER})) {
                        $self->{logUtil}->putF("Requested Email Is Not In User Profile", $self, "newPassword()");
                    }
                    return 0;
                }
            }
            my $newPassword = $self->generateNewPassword();
            $userInterface->setPassword($newPassword);
            my $newPasswordHashMap = $userInterface->toPasswordHashMap();
            ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::UserEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::UserEntityFactory'))->getInstance()->update($userName, $newPasswordHashMap);
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::email::NewPasswordEmail'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::email::NewPasswordEmail'))->new($self->{abeClientInformation}, $userInterface, $newPassword)->process();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPER})) {
                $self->{logUtil}->putF("Generated New Password For: " . ($userName // 'null'), $self, "newPassword()");
            }
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "newPassword()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub changePassword {
    my ($self) = @_;
    return $self->SUPER::changePassword(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::changePassword');
        try {
            my $userName = $self->{request}->getParameter(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::REMOVABLEUSERNAME // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'REMOVABLEUSERNAME')));
            my $passwordString = $self->{request}->getParameter(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::REMOVABLEPASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'REMOVABLEPASSWORD')));
            my $newPassword = $self->{request}->getParameter(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::REMOVABLENEWPASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'REMOVABLENEWPASSWORD')));
            my $newReenteredPassword = $self->{request}->getParameter(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::REMOVABLEREENTERNEWPASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'REMOVABLEREENTERNEWPASSWORD')));
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPER})) {
                $self->{logUtil}->putF("Changing Password For User: " . ($userName // 'null'), $self, "changePassword()");
            }
            my $password = ($java::lang::Object::jloaded{'org::allbinary::business::user::password::Password'} // java::lang::Object::jload('org::allbinary::business::user::password::Password'))->new($newPassword);
            if (!(($password->isValid() // java::lang::Object::jnpe()))) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPER})) {
                    $self->{logUtil}->putF("New Password Is Not Valid", $self, "changePassword()");
                }
                return 0;
            }
            if (($newPassword cmp $newReenteredPassword) != 0) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPER})) {
                    $self->{logUtil}->putF("New Password Fields Do Not Match", $self, "changePassword()");
                }
                return 0;
            }
            my $sessionPassword = $self->{weblisketSession}->getPassword();
            my $userEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::UserEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::UserEntityFactory'))->getInstance();
            my $userInterface = $userEntityInterface->getUser($userName);
            my $login = $userEntityInterface->login($userName, $passwordString);
            if (($login cmp ($org::allbinary::globals::GLOBALS2::LOGINSUCCESS // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'LOGINSUCCESS'))) == 0) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPER})) {
                    $self->{logUtil}->putF("Authentication Successful", $self, "changePassword()");
                }
                my $newPasswordHashMap = $password->toHashMap(undef);
                ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::UserEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::UserEntityFactory'))->getInstance()->update($userName, $newPasswordHashMap);
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::email::NewPasswordEmail'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::email::NewPasswordEmail'))->new($self->{abeClientInformation}, $userInterface, $newPassword)->process();
                return 1;
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPER})) {
                $self->{logUtil}->putF("Authentication Failed", $self, "changePassword()");
            }
            return 0;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERERROR})) {
                $self->{logUtil}->put("Authentication Failed", $self, "changePassword()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub isRoleValid {
    my ($self, $userName, $password, $roles) = @_;
    return $self->SUPER::isRoleValid(@_[1..$#_]) if (@_ != 4 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::isRoleValid');
        try {
            my $userEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::UserEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::UserEntityFactory'))->getInstance();
            my $userInterface = $userEntityInterface->getUser($userName);
            if (!defined($userInterface->getRole())) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPER})) {
                    $self->{logUtil}->putF("Role is null: " . ($userInterface->getRole() // 'null') . " Valid Roles: " . (java::lang::Object::jstring($roles) // 'null'), $self, "isRoleValid()");
                }
                return 0;
            }
            my $basicUserRoleArray = $roles->toArray();
            my $size = scalar(@{$basicUserRoleArray});
            for (my $index = 0; $index < $size; $index++) {
                my $nextRole = $basicUserRoleArray->[$index];
                if (java::lang::Object::jequals($userInterface->getRole()->getBasicUserRole(), $nextRole)) {
                    $userInterface->validateSession($self->{weblisketSession});
                    $self->{request}->removeAttribute(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::REMOVABLEUSERNAME // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'REMOVABLEUSERNAME')));
                    $self->{request}->removeAttribute(($org::allbinary::logic::communication::http::request::session::WeblisketSessionData::REMOVABLEPASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', 'REMOVABLEPASSWORD')));
                    return 1;
                }
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPER})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Role is not valid: ");
                $stringBuffer->append(java::lang::Object::jstring($userInterface->getRole()));
                $stringBuffer->append(" Valid Roles: ");
                $stringBuffer->append(java::lang::Object::jstring($roles));
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "isRoleValid()");
            }
            return 0;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "isRoleValid()", $e);
            }
            return 0;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::PageContext ();
use org::allbinary::business::user::UserData ();
# lazy: use org::allbinary::business::user::UserInterface ();
# lazy: use org::allbinary::business::user::password::Password ();
# lazy: use org::allbinary::business::user::role::BasicUserRole ();
# lazy: use org::allbinary::data::tables::user::UserEntityFactory ();
# lazy: use org::allbinary::data::tables::user::UserEntityInterface ();
use org::allbinary::globals::GLOBALS2 ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSession ();
use org::allbinary::logic::communication::http::request::session::WeblisketSessionData ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSessionInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::smtp::email::NewPasswordEmail ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use admin::taghelpers::TagHelper ();

1;

