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

package tags::generic::inventory::InventoryTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'tags::StoreValidationTransformTag';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws LicensingException
sub search {
    my ($self) = @_;
    return $self->SUPER::search(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::search');
        try {
            my $anyType = 'taghelpers::InventoryHelperFactory'->new()->getInstance($self->getPropertiesHashMap(), $self->{pageContext});
            my $addressHelperClass = ref($anyType);
            my $method = $addressHelperClass->getMethod("search", undef);
            my $result = $method->invoke($anyType, undef);
            $self->{pageContext}->getOut()->print($result);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to search Inventory by keyword";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "search()", $e);
            }
            try {
                $self->{pageContext}->getOut()->print(($error // 'null') . "<br>");
                $self->{pageContext}->getOut()->print("Exception: " . ($e // 'null') . "<br>");
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e2 = $jexception;
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LICENSINGERROR})) {
                    $self->{logUtil}->put("Exception in Exception Handling", $self, "search()", $e);
                }
                } else { die $jexception; }
        }
            } else { die $jexception; }}
}


# throws LicensingException
sub viewSummary {
    my ($self) = @_;
    return $self->SUPER::viewSummary(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::viewSummary');
        try {
            my $anyType = 'taghelpers::InventoryHelperFactory'->new()->getInstance($self->getPropertiesHashMap(), $self->{pageContext});
            my $helperClass = ref($anyType);
            my $method = $helperClass->getMethod("viewSummary", undef);
            my $result = $method->invoke($anyType, undef);
            $self->{pageContext}->getOut()->print($result);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to View Summary";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "viewSummary()", $e);
            }
            try {
                $self->{pageContext}->getOut()->print(($error // 'null') . "<br>");
                $self->{pageContext}->getOut()->print("Exception: " . ($e // 'null') . "<br>");
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e2 = $jexception;
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{LICENSINGERROR})) {
                    $self->{logUtil}->put("Exception in Exception Handling", $self, "viewSummary())", $e);
                }
                } else { die $jexception; }
        }
            } else { die $jexception; }}
}


# throws JspTagException
sub doStartTag {
    my ($self) = @_;
    return $self->SUPER::doStartTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doStartTag');
        try {
            if (defined($self->getCommand())) {
                if ($self->getCommand()->compareTo(($org::allbinary::globals::GLOBALS2::SEARCH // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'SEARCH'))) == 0) {
                    $self->setName("Basic Search Inventory View");
                    $self->setObjectFile("views.generic.inventory.AutoSearchValidationInventoryView");
                    $self->search();
                    return ((((java::lang::Object::jstatic('tags::generic::inventory::InventoryTag', 'EVAL_BODY_INCLUDE')) & 4294967295) ^ 2147483648) - 2147483648);
                } elsif ($self->getCommand()->compareTo(($org::allbinary::globals::GLOBALS2::VIEWSUMMARY // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'VIEWSUMMARY'))) == 0) {
                    $self->setName("Basic Inventory View");
                    $self->setObjectFile("views.generic.inventory.AutoValidationInventoryView");
                    $self->viewSummary();
                    return ((((java::lang::Object::jstatic('tags::generic::inventory::InventoryTag', 'EVAL_BODY_INCLUDE')) & 4294967295) ^ 2147483648) - 2147483648);
                } elsif ($self->getCommand()->compareTo(($org::allbinary::globals::GLOBALS2::VIEW // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'VIEW'))) == 0) {
                    $self->setName("Basic Inventory View");
                    $self->setObjectFile("views.generic.inventory.AutoValidationInventoryView");
                    return (((($self->SUPER::doStartTag()) & 4294967295) ^ 2147483648) - 2147483648);
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', "No Such View Command: " . ($self->getCommand() // 'null'));
                }
            }
            die java::lang::Throwable::jnew('java::lang::Exception', "Command Null");
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagLicensingRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('tags::generic::inventory::InventoryTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('tags::generic::inventory::InventoryTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::lang::reflect::Method ();
# use javax::servlet::jsp::JspTagException ();
# lazy: use org::allbinary::logic::communication::http::request::AbResponseHandler ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
use taghelpers::InventoryHelperFactory ();
use tags::StoreValidationTransformTag ();
use org::allbinary::globals::GLOBALS2 ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

