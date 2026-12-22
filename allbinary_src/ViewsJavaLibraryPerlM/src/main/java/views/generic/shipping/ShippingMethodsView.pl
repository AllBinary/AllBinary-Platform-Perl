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

package views::generic::shipping::ShippingMethodsView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::business::context::modules::storefront::HttpStoreComponentView','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{shippingMethods} = undef unless exists $self->{shippingMethods};
    $self->{storeFrontInterface} = undef unless exists $self->{storeFrontInterface};
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{storeFrontInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($self->getTransformInfoInterface()->getStoreName());
        $self->{shippingMethods} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::shipping::ShippingMethods'} // java::lang::Object::jload('org::allbinary::business::user::commerce::shipping::ShippingMethods'))->new($self->{abeClientInformation}, $self->{storeFrontInterface});
    return $self;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        try {
            my $shippingMethodsNode = $document->createElement(($org::allbinary::business::user::commerce::shipping::ShippingMethodsData::SHIPPINGMETHODSORDERSUMMARIES // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodsData', 'SHIPPINGMETHODSORDERSUMMARIES')));
            my $order = $self->getWeblisketSession()->getOrder();
            my $basket = $self->getWeblisketSession()->getOrder()->getBasket();
            my $shippingAddressesEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory'))->getInstance()->getInstance($self->getWeblisketSession()->getUserName());
            my $streetAddress = $shippingAddressesEntityInterface->getDefault();
            my $shippingVector = $self->{shippingMethods}->get();
            my $size = $shippingVector->size();
            for (my $index = 0; $index < $size; $index++) {
                my $shippingMethodNode = $document->createElement(($org::allbinary::business::user::commerce::shipping::ShippingMethodsData::SHIPPINGMETHODORDERSUMMARY // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodsData', 'SHIPPINGMETHODORDERSUMMARY')));
                my $shipping = $shippingVector->get($index);
                my $shippingView = $shipping;
                $shippingMethodNode->appendChild($shippingView->toXmlNode($document));
                my $shippingCost = $shipping->getCost($order);
                my $subTotal = $basket->getSubTotal();
                my $taxRate = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::tax::TaxFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::tax::TaxFactory'))->getInstance()->getInstance($self->{abeClientInformation}, $self->{storeFrontInterface})->getTaxRate($streetAddress, $self->{storeFrontInterface});
                my $tax = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::Money'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::Money'))->new();
                my $total = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::Money'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::Money'))->new();
                $total->add(java::lang::Object::jstring($shippingCost));
                $total->add(java::lang::Object::jstring($subTotal));
                $tax->add(java::lang::Object::jstring($total));
                $tax->multiply($taxRate);
                $total->add(java::lang::Object::jstring($tax));
                $shippingMethodNode->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::business::user::commerce::shipping::ShippingMethodsData::SHIPPINGCOST // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodsData', 'SHIPPINGCOST')), java::lang::Object::jstring($shippingCost)));
                $shippingMethodNode->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::business::user::commerce::shipping::ShippingMethodsData::TAXRATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodsData', 'TAXRATE')), ("" . ($taxRate))));
                $shippingMethodNode->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::business::user::commerce::shipping::ShippingMethodsData::SUBTOTAL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodsData', 'SUBTOTAL')), java::lang::Object::jstring($subTotal)));
                $shippingMethodNode->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::business::user::commerce::shipping::ShippingMethodsData::TAX // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodsData', 'TAX')), java::lang::Object::jstring($tax)));
                $shippingMethodNode->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::business::user::commerce::shipping::ShippingMethodsData::TOTAL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodsData', 'TOTAL')), java::lang::Object::jstring($total)));
                $shippingMethodNode->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{DEFAULT}, $self->{shippingMethods}->getDefault()->getName()));
                $shippingMethodsNode->appendChild($shippingMethodNode);
            }
            return $shippingMethodsNode;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{XSLLOGGINGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "toXmlNode", $e);
            }
            die $e;
            } else { die $jexception; }}
}


sub addDomNodeInterfaces {
    my ($self) = @_;
    return $self->SUPER::addDomNodeInterfaces(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addDomNodeInterfaces');
        $self->addDomNodeInterface($self);
}


sub view {
    my ($self) = @_;
    return $self->SUPER::view(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::view');
        try {
            $self->addDomNodeInterfaces();
            return $self->SUPER::view();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to view ShippingMethods";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "view()", $e);
            }
            return $error;
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::business::user::address::StreetAddress ();
# lazy: use org::allbinary::business::user::commerce::inventory::basket::BasketInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::order::OrderInterface ();
# lazy: use org::allbinary::business::user::commerce::money::Money ();
# lazy: use org::allbinary::business::user::commerce::money::tax::TaxFactory ();
# lazy: use org::allbinary::business::user::commerce::shipping::ShippingMethods ();
use org::allbinary::business::user::commerce::shipping::ShippingMethodsData ();
# lazy: use org::allbinary::business::user::commerce::shipping::modules::ShippingInterface ();
# lazy: use org::allbinary::data::tables::user::address::StreetAddressesEntityInterface ();
# lazy: use org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use views::business::context::modules::storefront::HttpStoreComponentView ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

