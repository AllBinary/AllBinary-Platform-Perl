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

package views::generic::basket::BasketView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::business::context::modules::storefront::HttpStoreComponentView','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{request} = undef unless exists $self->{request};
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{request} = $self->getPageContext()->getRequest();
    return $self;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        try {
            my $inventoryEntity = 'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'->getInstance()->getInventoryEntityInstance();
            my $basketInterface = $self->getWeblisketSession()->getOrder()->getBasket();
            my $basketNode = $document->createElement(($org::allbinary::business::user::commerce::inventory::basket::BasketData::BASKET // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::basket::BasketData', 'BASKET')));
            my $itemsAndNumberInBasket = $basketInterface->getItems();
            my $numberOfResults = 1;
            my $items = $itemsAndNumberInBasket->keySet();
            my $productArray = $items->toArray();
            my $size = scalar(@{$productArray});
            for (my $index = 0; $index < $size; $index++) {
                my $product = ("" . $productArray->[$index]);
                my $itemInterface = $inventoryEntity->getItem($product);
                if (defined($itemInterface)) {
                    my $basicItemView = 'org::allbinary::business::user::commerce::inventory::item::BasicItemView'->new($itemInterface, 'org::allbinary::util::BasicArrayListD'->new());
                    my $node = $basicItemView->toXmlNode($document);
                    my $numberInBasket = java::lang::Object::jstring($basketInterface->getNumberOf($product));
                    $node->appendChild('org::allbinary::data::tree::dom::ModDomHelper'->createNameValueNodes($document, ($org::allbinary::business::user::commerce::inventory::basket::BasketData::ITEMTOTALINBASKET // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::basket::BasketData', 'ITEMTOTALINBASKET')), $numberInBasket));
                    my $itemPrice = $itemInterface->getPrice();
                    my $itemTotal = 'org::allbinary::business::user::commerce::money::Money'->new($itemPrice);
                    $itemTotal->multiply(int($basketInterface->getNumberOf($product)));
                    $node->appendChild('org::allbinary::data::tree::dom::ModDomHelper'->createNameValueNodes($document, ($org::allbinary::business::user::commerce::inventory::basket::BasketData::ITEMTOTAL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::basket::BasketData', 'ITEMTOTAL')), java::lang::Object::jstring($itemTotal)));
                    $basketNode->appendChild($node);
                } else {
                    $self->{logUtil}->putF("Product Failed: " . $product, $self, "toXmlNode");
                }
                $numberOfResults++;
            }
            my $totalNumberNode = $document->createElement(($org::allbinary::logic::control::search::SearchData::TOTAL_NUMBER_ITEMS // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'TOTAL_NUMBER_ITEMS')));
            my $totalNumberTextNode = $document->createTextNode(java::lang::Object::jstring($basketInterface->getNumberOfItems()));
            $totalNumberNode->appendChild($totalNumberTextNode);
            my $totalWeightNode = $document->createElement(($org::allbinary::business::user::commerce::inventory::basket::BasketData::TOTALWEIGHT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::basket::BasketData', 'TOTALWEIGHT')));
            my $totalWeightTextNode = $document->createTextNode(java::lang::Object::jstring($basketInterface->getTotalWeight()));
            $totalWeightNode->appendChild($totalWeightTextNode);
            my $subTotalNode = $document->createElement(($org::allbinary::business::user::commerce::inventory::basket::BasketData::SUBTOTAL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::basket::BasketData', 'SUBTOTAL')));
            my $subTotalTextNode = $document->createTextNode(java::lang::Object::jstring($basketInterface->getSubTotal()));
            $subTotalNode->appendChild($subTotalTextNode);
            $basketNode->appendChild($totalNumberNode);
            $basketNode->appendChild($totalWeightNode);
            $basketNode->appendChild($subTotalNode);
            return $basketNode;
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{XSLLOGGINGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "toXmlNode", $e);
            }
            die $e;
        }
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
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{TAGHELPERERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "view()", $e);
            }
            die $e;
        }
}

use java::lang::Object ();
use java::util::HashMap ();
use java::util::Set ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::http::HttpServletRequest ();
use org::allbinary::business::user::commerce::inventory::basket::BasketData ();
use org::allbinary::business::user::commerce::inventory::basket::BasketInterface ();
use org::allbinary::business::user::commerce::inventory::item::BasicItemView ();
use org::allbinary::business::user::commerce::inventory::item::ItemInterface ();
use org::allbinary::business::user::commerce::money::Money ();
use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity ();
use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
use org::allbinary::data::tree::dom::ModDomHelper ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::control::search::SearchData ();
use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
use org::w3c::dom::Document ();
use org::w3c::dom::Node ();
use views::business::context::modules::storefront::HttpStoreComponentView ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

