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

package views::generic::basket::mini::MiniBasketView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::business::context::modules::storefront::HttpStoreComponentView','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        try {
            my $basketInterface = $self->getWeblisketSession()->getOrder()->getBasket();
            my $basketNode = $document->createElement(($org::allbinary::business::user::commerce::inventory::basket::BasketData::BASKET // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::basket::BasketData', 'BASKET')));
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

use java::lang::Object ();
use org::allbinary::business::user::commerce::inventory::basket::BasketData ();
# lazy: use org::allbinary::business::user::commerce::inventory::basket::BasketInterface ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::control::search::SearchData ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use views::business::context::modules::storefront::HttpStoreComponentView ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

