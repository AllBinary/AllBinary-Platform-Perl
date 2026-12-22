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

package taghelpers::OrderHistoryHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::taghelpers::TagHelper';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{weblisketSession} = undef unless exists $self->{weblisketSession};
    $self->{storeFrontInterface} = undef unless exists $self->{storeFrontInterface};
    $self->{propertiesHashMap} = undef unless exists $self->{propertiesHashMap};
    $self->{pageContext} = undef unless exists $self->{pageContext};
    $self->{request} = undef unless exists $self->{request};
    $self->{streetAddress} = undef unless exists $self->{streetAddress};
    $self->{id} = undef unless exists $self->{id};
    $self->{groupId} = undef unless exists $self->{groupId};
    $self->{status} = undef unless exists $self->{status};
    $self->{newStatus} = undef unless exists $self->{newStatus};
}


sub new {
    my ($class, $propertiesHashMap, $pageContext) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{propertiesHashMap} = $propertiesHashMap;
        $self->{pageContext} = $pageContext;
        $self->{request} = $pageContext->getRequest();
        my $storeName = $propertiesHashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME});
        $self->{newStatus} = $propertiesHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::STATUS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'STATUS')));
        if (defined($storeName)) {
            $self->{storeFrontInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($storeName);
        }
        $self->getFormData();
    return $self;
}


sub getFormData {
    my ($self) = @_;
    return $self->SUPER::getFormData(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFormData');
        $self->{id} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')));
        $self->{groupId} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::shipping::ShippingMethodData::GROUP // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'GROUP')));
        if (!defined($self->{newStatus})) {
            $self->{newStatus} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::STATUS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'STATUS')));
        }
}


sub setOrderStatus {
    my ($self) = @_;
    return $self->SUPER::setOrderStatus(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setOrderStatus');
        try {
            my $success = "Status successfully set to: " . ($self->{status} // 'null');
            my $orderReviewInterface = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::order::OrderHistoryFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::order::OrderHistoryFactory'))->getInstance($self->{id});
            my $status = $orderReviewInterface->getStatus();
            if (($status cmp ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELLED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELLED'))) == 0) {
                return "Order " . ($self->{id} // 'null') . " Already Cancelled<br/>";
            } elsif (($status cmp ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPED'))) == 0) {
                return "Order " . ($self->{id} // 'null') . " Already Shipped. You can't cancel a shipped order.<br/>";
            } elsif (($status cmp ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PREPROCESSING // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PREPROCESSING'))) == 0) {
                return "Order " . ($self->{id} // 'null') . " has been cancelled.<br/>";
            } elsif (($status cmp ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PARTIALLYSHIPPED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PARTIALLYSHIPPED'))) == 0) {
                return "Order " . ($self->{id} // 'null') . " Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>";
            } elsif (($status cmp ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PROCESSING // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PROCESSING'))) == 0) {
                my $orderHistoryEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory'))->getInstance();
                $orderHistoryEntityInterface->setStatus($self->{id}, $self->{newStatus});
                return "Order " . ($self->{id} // 'null') . " has been cancelled.<br/>";
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "setOrderStatus()");
            }
            return "Error Setting Order Status";
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to set order status";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "setOrderStatus()", $e);
            }
            return ($error // 'null') . "<br/>" . "Exception: " . ($e // 'null') . "<br/>";
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::PageContext ();
use admin::taghelpers::TagHelper ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::address::StreetAddress ();
use org::allbinary::business::user::commerce::inventory::order::OrderData ();
use org::allbinary::business::user::commerce::inventory::order::OrderHistoryData ();
# lazy: use org::allbinary::business::user::commerce::inventory::order::OrderHistoryFactory ();
# lazy: use org::allbinary::business::user::commerce::inventory::order::OrderHistoryInterface ();
use org::allbinary::business::user::commerce::shipping::ShippingMethodData ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityInterface ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSession ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

