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

package views::admin::orderhistory::UserNameOrderHistoryView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::business::context::modules::storefront::HttpStoreComponentView','org::allbinary::logic::control::validate::ValidationComponentInterface','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{request} = undef unless exists $self->{request};
    $self->{userName} = undef unless exists $self->{userName};
    $self->{shipped} = undef unless exists $self->{shipped};
    $self->{partiallyShipped} = undef unless exists $self->{partiallyShipped};
    $self->{processing} = undef unless exists $self->{processing};
    $self->{preprocessing} = undef unless exists $self->{preprocessing};
    $self->{cancelled} = undef unless exists $self->{cancelled};
    $self->{ON} = "on";
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{request} = $self->getPageContext()->getRequest();
        $self->{userName} = $self->{request}->getParameter(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')));
        $self->{preprocessing} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PREPROCESSINGNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PREPROCESSINGNAME')));
        $self->{shipped} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPEDNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPEDNAME')));
        $self->{partiallyShipped} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PARTIALLYSHIPPEDNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PARTIALLYSHIPPEDNAME')));
        $self->{processing} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PROCESSINGNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PROCESSINGNAME')));
        $self->{cancelled} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELLEDNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELLEDNAME')));
    return $self;
}


sub addDomNodeInterfaces {
    my ($self) = @_;
    return $self->SUPER::addDomNodeInterfaces(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addDomNodeInterfaces');
        $self->addDomNodeInterface($self);
}


# throws Exception
sub view {
    my ($self) = @_;
    return $self->SUPER::view(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::view');
        try {
            $self->addDomNodeInterfaces();
            return $self->SUPER::view();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "view()", $e);
            }
            die $e;
            } else { die $jexception; }}
}


sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        try {
            my $node = $document->createElement(($org::allbinary::business::user::commerce::inventory::order::OrderData::ORDERS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ORDERS')));
            my $orderHistoryEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity'))->new();
            my $orderReviewVector = $orderHistoryEntity->getOrders($self->{userName});
            my $size = $orderReviewVector->size();
            for (my $index = 0; $index < $size; $index++) {
                my $orderHistory = $orderReviewVector->get($index);
                my $orderHistoryNode = $orderHistory->toXmlNode($document);
                my $orderNode = $document->createElement($orderHistory->getPaymentMethod());
                $node->appendChild($orderHistory->toXmlNode($document));
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Attempt to View a users order history", $self, "view");
            }
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PREPROCESSINGNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PREPROCESSINGNAME')), ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PREPROCESSING // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PREPROCESSING'))));
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PROCESSINGNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PROCESSINGNAME')), ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PROCESSING // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PROCESSING'))));
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELLEDNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELLEDNAME')), ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELLED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELLED'))));
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PARTIALLYSHIPPEDNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PARTIALLYSHIPPEDNAME')), ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PARTIALLYSHIPPED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PARTIALLYSHIPPED'))));
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPEDNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPEDNAME')), ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPED'))));
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::globals::GLOBALS2::VIEWNAME // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'VIEWNAME')), ($org::allbinary::globals::GLOBALS2::VIEW // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'VIEW'))));
            return $node;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{XSLLOGGINGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "toXmlNode", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Started", $self, $self->{commonStrings}->{IS_VALID});
        }
        if (java::lang::Object::jsame(($java::lang::Object::jloaded{'org::allbinary::business::user::username::UserName'} // java::lang::Object::jload('org::allbinary::business::user::username::UserName'))->getInstance()->isValid($self->{userName}), 1)
            ) {
            return 1;
        }
        return 0;
}


sub toValidationInfoDoc {
    my ($self) = @_;
    return $self->SUPER::toValidationInfoDoc(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toValidationInfoDoc');
        return undef;
}


sub toValidationInfoNode {
    my ($self, $document) = @_;
    return $self->SUPER::toValidationInfoNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toValidationInfoNode');
        return undef;
}


sub validationInfo {
    my ($self) = @_;
    return $self->SUPER::validationInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::validationInfo');
        if (!defined($self->{userName})) {
            return "No User Name Specified<br />";
        }
        if (java::lang::Object::jsame(($java::lang::Object::jloaded{'org::allbinary::business::user::username::UserName'} // java::lang::Object::jload('org::allbinary::business::user::username::UserName'))->getInstance()->isValid($self->{userName}), 0)
            ) {
            return "Invalid User Name<br />";
        }
        return "Unknown Error<br />";
}


# throws Exception
sub getTransformInfoInterface {
    my ($self) = @_;
    return $self->SUPER::getTransformInfoInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTransformInfoInterface');
        return $self->SUPER::getTransformInfoInterface();
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::http::HttpServletRequest ();
use org::allbinary::business::user::UserData ();
use org::allbinary::business::user::commerce::inventory::order::OrderData ();
# lazy: use org::allbinary::business::user::commerce::inventory::order::OrderHistory ();
use org::allbinary::business::user::commerce::inventory::order::OrderHistoryData ();
# lazy: use org::allbinary::business::user::username::UserName ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
use org::allbinary::globals::GLOBALS2 ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::control::validate::ValidationComponentInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use views::business::context::modules::storefront::HttpStoreComponentView ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

