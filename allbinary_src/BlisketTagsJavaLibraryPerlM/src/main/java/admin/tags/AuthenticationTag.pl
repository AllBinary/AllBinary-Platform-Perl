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

package admin::tags::AuthenticationTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'tags::CustomTagSupport';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{command} = undef unless exists $self->{command};
    $self->{userName} = undef unless exists $self->{userName};
    $self->{password} = undef unless exists $self->{password};
    $self->{newPassword} = undef unless exists $self->{newPassword};
    $self->{roles} = undef unless exists $self->{roles};
    $self->{propertiesHashMap} = undef unless exists $self->{propertiesHashMap};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        $self->{userName} = $stringUtil->{EMPTY_STRING};
        $self->{password} = $stringUtil->{EMPTY_STRING};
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


# throws LicensingException
sub changePassword {
    my ($self) = @_;
    return $self->SUPER::changePassword(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::changePassword');
        try {
            my $anyType = 'admin::taghelpers::AuthenticationRequestHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $addressHelperClass = ref($anyType);
            my $method = $addressHelperClass->getMethod("changePassword", undef);
            my $result = $method->invoke($anyType, undef);
            return ($result // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "changePassword()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


# throws LicensingException
sub newPassword {
    my ($self) = @_;
    return $self->SUPER::newPassword(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::newPassword');
        try {
            my $anyType = 'admin::taghelpers::AuthenticationRequestHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $addressHelperClass = ref($anyType);
            my $method = $addressHelperClass->getMethod("newPassword", undef);
            my $result = $method->invoke($anyType, undef);
            return ($result // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "newPassword()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


# throws LicensingException
sub invalidateSession {
    my ($self) = @_;
    return $self->SUPER::invalidateSession(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::invalidateSession');
        try {
            my $anyType = 'admin::taghelpers::AuthenticationHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $addressHelperClass = ref($anyType);
            my $method = $addressHelperClass->getMethod("invalidateSession", undef);
            my $resultInteger = $method->invoke($anyType, undef);
            return ((((int($resultInteger // java::lang::Object::jnpe())) & 4294967295) ^ 2147483648) - 2147483648);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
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
            my $anyType = 'admin::taghelpers::AuthenticationHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $helperClass = ref($anyType);
            my $method = $helperClass->getMethod("isSessionOld", undef);
            my $resultBoolean = $method->invoke($anyType, undef);
            return ($resultBoolean // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "isSessionOld()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


# throws LicensingException
sub isRoleValid {
    my ($self) = @_;
    return $self->SUPER::isRoleValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isRoleValid');
        try {
            my $anyType = 'admin::taghelpers::AuthenticationRequestHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $addressHelperClass = ref($anyType);
            my $methodParams = [ref($self->{userName}), ref($self->{password}), ref($self->{roles})];
            my $method = $addressHelperClass->getMethod("isRoleValid", $methodParams);
            my $methodArgs = [$self->{userName}, $self->{password}, $self->{roles}];
            my $resultBoolean = $method->invoke($anyType, $methodArgs);
            return ($resultBoolean // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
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
            my $anyType = 'admin::taghelpers::AuthenticationHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $addressHelperClass = ref($anyType);
            my $method = $addressHelperClass->getMethod("validRole", undef);
            my $result = $method->invoke($anyType, undef);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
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
            my $anyType = 'admin::taghelpers::AuthenticationHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $addressHelperClass = ref($anyType);
            my $method = $addressHelperClass->getMethod("invalidRole", undef);
            my $result = $method->invoke($anyType, undef);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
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
            my $anyType = 'admin::taghelpers::AuthenticationHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $addressHelperClass = ref($anyType);
            my $methodParams = [ref($self->{roles})];
            my $method = $addressHelperClass->getMethod("isAuthenticationSessionValid", $methodParams);
            my $methodArgs = [$self->{roles}];
            my $resultBoolean = $method->invoke($anyType, $methodArgs);
            return ($resultBoolean // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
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
            my $anyType = 'admin::taghelpers::AuthenticationHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $helperClass = ref($anyType);
            my $methodParams = [ref($self->{userName}), ref($self->{password})];
            my $method = $helperClass->getMethod("processIfNewLogin", $methodParams);
            my $methodArgs = [$self->{userName}, $self->{password}];
            my $resultBoolean = $method->invoke($anyType, $methodArgs);
            return ($resultBoolean // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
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
            my $anyType = 'admin::taghelpers::AuthenticationHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $addressHelperClass = ref($anyType);
            my $method = $addressHelperClass->getMethod("processInvalidation", undef);
            my $resultBoolean = $method->invoke($anyType, undef);
            return ($resultBoolean // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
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
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                my $request = $self->{pageContext}->getRequest();
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append(" Request URI: ");
                $stringBuffer->append($request->getRequestURI());
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{tagStrings}->{DO_START_TAG});
            }
            if (defined($self->{command})) {
                $self->{propertiesHashMap} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
                if (($self->{command} cmp ($org::allbinary::globals::GLOBALS2::NEWPASSWORD // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'NEWPASSWORD'))) == 0) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                        $self->{logUtil}->putF("New Password", $self, $self->{tagStrings}->{DO_START_TAG});
                    }
                    if (!($self->newPassword())) {
                        $self->{pageContext}->getOut()->print("New Password Request Failed.<p/>");
                        return ((((java::lang::Object::jstatic('admin::tags::AuthenticationTag', 'EVAL_BODY_INCLUDE')) & 4294967295) ^ 2147483648) - 2147483648);
                    } else {
                        $self->{pageContext}->getOut()->print("New Password Was Sent.<p/>");
                        return ((((java::lang::Object::jstatic('admin::tags::AuthenticationTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
                    }
                } elsif (($self->{command} cmp ($org::allbinary::globals::GLOBALS2::CHANGEPASSWORD // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'CHANGEPASSWORD'))) == 0) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                        $self->{logUtil}->putF("Change Password", $self, $self->{tagStrings}->{DO_START_TAG});
                    }
                    if (!($self->changePassword())) {
                        $self->{pageContext}->getOut()->print("Password Change Attempt Failed.<p/>");
                        return ((((java::lang::Object::jstatic('admin::tags::AuthenticationTag', 'EVAL_BODY_INCLUDE')) & 4294967295) ^ 2147483648) - 2147483648);
                    } else {
                        $self->{pageContext}->getOut()->print("Password Changed Successfully.<p/>");
                        return ((((java::lang::Object::jstatic('admin::tags::AuthenticationTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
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
                                return ((((java::lang::Object::jstatic('admin::tags::AuthenticationTag', 'EVAL_BODY_INCLUDE')) & 4294967295) ^ 2147483648) - 2147483648);
                            } else {
                                return ((((java::lang::Object::jstatic('admin::tags::AuthenticationTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
                            }
                        } else {
                            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                                $self->{logUtil}->putF("Role is not valid - Processing new login", $self, $self->{tagStrings}->{DO_START_TAG});
                            }
                            $self->{pageContext}->getOut()->print($self->invalidRole());
                            if (($self->{command} cmp ($org::allbinary::globals::GLOBALS2::PROCESSBODYIFAUTHENTICATED // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) == 0) {
                                return ((((java::lang::Object::jstatic('admin::tags::AuthenticationTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
                            } else {
                                return ((((java::lang::Object::jstatic('admin::tags::AuthenticationTag', 'EVAL_BODY_INCLUDE')) & 4294967295) ^ 2147483648) - 2147483648);
                            }
                        }
                    } else {
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                            $self->{logUtil}->putF("Invalid Login", $self, $self->{tagStrings}->{DO_START_TAG});
                        }
                        if (defined($self->{userName}) && ($self->{userName} cmp $stringUtil->{EMPTY_STRING}) != 0 && defined($self->{password}) && ($self->{password} cmp $stringUtil->{EMPTY_STRING}) != 0) {
                            $self->{pageContext}->getOut()->print("Sorry your username and/or password is invalid.<p/>");
                        }
                    }
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
                        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Major authentication error - userName: ")->append($self->{userName})->append(" Password: ")->append($self->{password})->append(" Command: ")->append($self->{command})), $self, $self->{tagStrings}->{DO_START_TAG});
                    }
                    if (($self->{command} cmp ($org::allbinary::globals::GLOBALS2::PROCESSBODYIFAUTHENTICATED // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'PROCESSBODYIFAUTHENTICATED'))) == 0) {
                        return ((((($javax::servlet::jsp::tagext::TagSupport::SKIP_BODY // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'SKIP_BODY'))) & 4294967295) ^ 2147483648) - 2147483648);
                    } else {
                        return ((((($javax::servlet::jsp::tagext::TagSupport::EVAL_BODY_INCLUDE // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'EVAL_BODY_INCLUDE'))) & 4294967295) ^ 2147483648) - 2147483648);
                    }
                }
            }
            return ((((java::lang::Object::jstatic('admin::tags::AuthenticationTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagLicensingRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('admin::tags::AuthenticationTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('admin::tags::AuthenticationTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::lang::reflect::Method ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::JspTagException ();
# use javax::servlet::jsp::tagext::TagSupport ();
use admin::taghelpers::AuthenticationHelperFactory ();
use admin::taghelpers::AuthenticationRequestHelperFactory ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::http::request::AbResponseHandler ();
use org::allbinary::logic::communication::http::request::session::WeblisketSessionData ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
use tags::CustomTagSupport ();
use org::allbinary::globals::GLOBALS2 ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

