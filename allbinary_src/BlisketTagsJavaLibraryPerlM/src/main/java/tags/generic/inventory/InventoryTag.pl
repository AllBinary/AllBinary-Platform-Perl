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
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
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
        } catch ($e) {
            die $e;
        }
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
        } catch ($e) {
            die $e;
        }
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
                    return unpack('l', pack('L', (java::lang::Object::jstatic('tags::generic::inventory::InventoryTag', 'EVAL_BODY_INCLUDE')) & 0xffffffff));
                } elsif ($self->getCommand()->compareTo(($org::allbinary::globals::GLOBALS2::VIEWSUMMARY // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'VIEWSUMMARY'))) == 0) {
                    $self->setName("Basic Inventory View");
                    $self->setObjectFile("views.generic.inventory.AutoValidationInventoryView");
                    $self->viewSummary();
                    return unpack('l', pack('L', (java::lang::Object::jstatic('tags::generic::inventory::InventoryTag', 'EVAL_BODY_INCLUDE')) & 0xffffffff));
                } elsif ($self->getCommand()->compareTo(($org::allbinary::globals::GLOBALS2::VIEW // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'VIEW'))) == 0) {
                    $self->setName("Basic Inventory View");
                    $self->setObjectFile("views.generic.inventory.AutoValidationInventoryView");
                    return unpack('l', pack('L', ($self->SUPER::doStartTag()) & 0xffffffff));
                } else {
                    die ("No Such View Command: " . $self->getCommand());
                }
            }
            die ("Command Null");
        } catch ($e) {
            'org::allbinary::logic::communication::http::request::AbResponseHandler'->sendJspTagLicensingRedirect($self->{pageContext}, $e);
            return unpack('l', pack('L', (java::lang::Object::jstatic('tags::generic::inventory::InventoryTag', 'SKIP_BODY')) & 0xffffffff));
        }
}

use java::lang::Object ();
# use java::lang::reflect::Method ();
# use javax::servlet::jsp::JspTagException ();
use org::allbinary::logic::communication::http::request::AbResponseHandler ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::system::security::licensing::LicensingException ();
use taghelpers::InventoryHelperFactory ();
use tags::StoreValidationTransformTag ();
use org::allbinary::globals::GLOBALS2 ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

