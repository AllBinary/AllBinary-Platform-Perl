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

package admin::tags::BasketTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'tags::CustomTagSupport';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{command} = undef unless exists $self->{command};
    $self->{storeName} = undef unless exists $self->{storeName};
    $self->{propertiesHashMap} = undef unless exists $self->{propertiesHashMap};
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


sub setStoreName {
    my ($self, $value) = @_;
    return $self->SUPER::setStoreName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setStoreName');
        $self->{storeName} = $value;
}


# throws LicensingException
sub isBasketEmpty {
    my ($self) = @_;
    return $self->SUPER::isBasketEmpty(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isBasketEmpty');
        try {
            my $anyType = 'admin::taghelpers::BasketHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $method = ref($anyType)->getMethod("isBasketEmpty", undef);
            my $emptyBoolean = $method->invoke($anyType, undef);
            return ($emptyBoolean // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "isBasketEmpty()", $e);
            }
            return 1;
            } else { die $jexception; }}
}


# throws LicensingException
sub addItemToBasket {
    my ($self) = @_;
    return $self->SUPER::addItemToBasket(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addItemToBasket');
        try {
            my $anyType = 'admin::taghelpers::BasketRequestHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $method = ref($anyType)->getMethod("addItemToBasket", undef);
            my $emptyBoolean = $method->invoke($anyType, undef);
            return ($emptyBoolean // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to add item from Basket";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "addItemToBasket()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


# throws LicensingException
sub removeItemFromBasket {
    my ($self) = @_;
    return $self->SUPER::removeItemFromBasket(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::removeItemFromBasket');
        try {
            my $anyType = 'admin::taghelpers::BasketRequestHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $method = ref($anyType)->getMethod("removeItemFromBasket", undef);
            my $emptyBoolean = $method->invoke($anyType, undef);
            return ($emptyBoolean // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to remove item from Basket";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "removeItemFromBasket()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


# throws LicensingException
sub adjustBasket {
    my ($self) = @_;
    return $self->SUPER::adjustBasket(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::adjustBasket');
        try {
            my $anyType = 'admin::taghelpers::BasketRequestHelperFactory'->new()->getInstance($self->{propertiesHashMap}, $self->{pageContext});
            my $method = ref($anyType)->getMethod("adjustBasket", undef);
            my $emptyBoolean = $method->invoke($anyType, undef);
            return ($emptyBoolean // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to Adjust Basket";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "adjustBasket()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


# throws JspTagException
sub doStartTag {
    my ($self) = @_;
    return $self->SUPER::doStartTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doStartTag');
        try {
            if (defined($self->{command})) {
                $self->{propertiesHashMap} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
                $self->{propertiesHashMap}->put(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}, $self->{storeName});
                if (($self->{command} cmp ($org::allbinary::business::user::commerce::inventory::basket::BasketData::INSERT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::basket::BasketData', 'INSERT'))) == 0) {
                    if (!($self->addItemToBasket())) {
                        $self->{pageContext}->getOut()->println("Item is not currently being sold.<p/>");
                    }
                } elsif (($self->{command} cmp ($org::allbinary::business::user::commerce::inventory::basket::BasketData::DELETE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::basket::BasketData', 'DELETE'))) == 0) {
                    $self->removeItemFromBasket();
                } elsif (($self->{command} cmp ($org::allbinary::business::user::commerce::inventory::basket::BasketData::ADJUST // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::basket::BasketData', 'ADJUST'))) == 0) {
                    $self->adjustBasket();
                } elsif (($self->{command} cmp ($org::allbinary::business::user::commerce::inventory::basket::BasketData::ISEMPTY // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::basket::BasketData', 'ISEMPTY'))) == 0) {
                    if ($self->isBasketEmpty()) {
                        return (((($self->{EVAL_BODY_INCLUDE}) & 4294967295) ^ 2147483648) - 2147483648);
                    } else {
                        return ((((java::lang::Object::jstatic('admin::tags::BasketTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
                    }
                }
            }
            return ((((java::lang::Object::jstatic('admin::tags::BasketTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagLicensingRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('admin::tags::BasketTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('admin::tags::BasketTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::lang::reflect::Method ();
use java::util::HashMap ();
# use javax::servlet::jsp::JspTagException ();
use admin::taghelpers::BasketHelperFactory ();
use admin::taghelpers::BasketRequestHelperFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
use org::allbinary::business::user::commerce::inventory::basket::BasketData ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::http::request::AbResponseHandler ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
use tags::CustomTagSupport ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

