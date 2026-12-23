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

package admin::tags::StoreFrontsTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::tags::TableTag';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->setTagHelperFactory('admin::taghelpers::StoreFrontsHelperFactory'->new());
        $self->setTagRequestHelperFactory('admin::taghelpers::StoreFrontsRequestHelperFactory'->new());
    return $self;
}


# throws LicensingException
sub generateSelect {
    my ($self) = @_;
    return $self->SUPER::generateSelect(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::generateSelect');
        try {
            my $anyType = $self->getTagHelperFactoryInterface()->getInstance($self->getPropertiesHashMap(), $self->{pageContext});
            my $method = ref($anyType)->getMethod("generateSelect", undef);
            my $result = $method->invoke($anyType, undef);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to generate storefronts select";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "generateSelect()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


# throws LicensingException
sub install {
    my ($self) = @_;
    return $self->SUPER::install(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::install');
        try {
            my $anyType = $self->getTagRequestHelperFactoryInterface()->getInstance($self->getPropertiesHashMap(), $self->{pageContext});
            my $method = ref($anyType)->getMethod("install", undef);
            my $result = $method->invoke($anyType, undef);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to generate storefronts select";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "generateSelect()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


# throws LicensingException
sub sendStoreCreatedEmails {
    my ($self) = @_;
    return $self->SUPER::sendStoreCreatedEmails(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::sendStoreCreatedEmails');
        try {
            my $anyType = $self->getTagRequestHelperFactoryInterface()->getInstance($self->getPropertiesHashMap(), $self->{pageContext});
            my $method = ref($anyType)->getMethod("sendStoreCreatedEmails", undef);
            my $result = $method->invoke($anyType, undef);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to send email";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "sendStoreCreatedEmails()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


# throws JspTagException
sub doStartTag {
    my ($self) = @_;
    return $self->SUPER::doStartTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doStartTag');
        try {
            if ($self->isEnabled()) {
                if (defined($self->getCommand())) {
                    my $storeFrontData = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance();
                    if ($self->getCommand()->compareTo($storeFrontData->{SELECT}) == 0) {
                        $self->{pageContext}->getOut()->print($self->generateSelect());
                    } elsif ($self->getCommand()->compareTo($storeFrontData->{INSTALL}) == 0) {
                        $self->getPropertiesHashMap()->put("current", $self->getCurrent());
                        $self->getPropertiesHashMap()->put("total", $self->getTotal());
                        if (java::lang::Object::jsame(int($self->getCurrent() // java::lang::Object::jnpe()), int($self->getTotal() // java::lang::Object::jnpe()))
            ) {
                            return ((((($javax::servlet::jsp::tagext::TagSupport::EVAL_BODY_INCLUDE // java::lang::Object::jstatic('javax::servlet::jsp::tagext::TagSupport', 'EVAL_BODY_INCLUDE'))) & 4294967295) ^ 2147483648) - 2147483648);
                        }
                        $self->install();
                    } elsif ($self->getCommand()->compareTo($storeFrontData->{INSTALL_COMPLETE}) == 0) {
                        $self->sendStoreCreatedEmails();
                    } else {
                        return (((($self->SUPER::doStartTag()) & 4294967295) ^ 2147483648) - 2147483648);
                    }
                }
            }
            return ((((java::lang::Object::jstatic('admin::tags::StoreFrontsTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagLicensingRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('admin::tags::StoreFrontsTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('admin::tags::StoreFrontsTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::lang::reflect::Method ();
# use javax::servlet::jsp::JspTagException ();
# use javax::servlet::jsp::tagext::TagSupport ();
use admin::taghelpers::StoreFrontsHelperFactory ();
use admin::taghelpers::StoreFrontsRequestHelperFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::logic::communication::http::request::AbResponseHandler ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use admin::tags::TableTag ();

1;

