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

package org::allbinary::business::context::modules::storefront::StoreFrontView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{storeFrontInterface} = undef unless exists $self->{storeFrontInterface};
}


sub new {
    my ($class, $storeFrontInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->putF("Constructing: StoreFrontView for: " . ($storeFrontInterface->getName() // 'null'), $self, $commonStrings->{GET_INSTANCE});
        }
        $self->{storeFrontInterface} = $storeFrontInterface;
    return $self;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $hashMap = $self->{storeFrontInterface}->toHashMap();
        my $storeFrontData = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance();
        $hashMap->put($storeFrontData->{CURRENTHOMEHOSTNAME}, $self->{storeFrontInterface}->getCurrentHomeHostName());
        $hashMap->put($storeFrontData->{CURRENTHOMEHOSTNAMEPATH}, $self->{storeFrontInterface}->getCurrentHomeHostNamePath());
        $hashMap->put($storeFrontData->{CURRENTHOSTNAME}, $self->{storeFrontInterface}->getCurrentHostName());
        $hashMap->put($storeFrontData->{CURRENTHOSTNAMEPATH}, $self->{storeFrontInterface}->getCurrentHostNamePath());
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::basket::BasketData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::basket::BasketData', 'NAME')), $self->{storeFrontInterface}->getBasketName());
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, $storeFrontData->{NAME}, $hashMap);
        return $node;
}

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::business::user::commerce::inventory::basket::BasketData ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();

1;

