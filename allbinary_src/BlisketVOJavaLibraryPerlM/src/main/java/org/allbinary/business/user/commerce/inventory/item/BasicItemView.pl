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

package org::allbinary::business::user::commerce::inventory::item::BasicItemView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{basicItemData} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemData'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemData'))->getInstance();
    $self->{itemInterface} = undef unless exists $self->{itemInterface};
    $self->{vector} = undef unless exists $self->{vector};
}


sub new {
    my ($class, $itemInterface, $vector) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{itemInterface} = $itemInterface;
        $self->{vector} = $vector;
    return $self;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRODUCTSEARCHLOGGING})) {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "toXmlNode");
        }
        my $hashMap = $self->{itemInterface}->toHashMap();
        my $EMPTY_STRING = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        $hashMap->put($self->{basicItemData}->{IMAGE}, $EMPTY_STRING);
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $keySet = $hashMap->keySet();
        my $node = $document->createElement($self->{basicItemData}->{ITEM});
        my $nameArray = $keySet->toArray();
        my $size2 = scalar(@{$nameArray});
        for (my $index = 0; $index < $size2; $index++) {
            my $name = $nameArray->[$index];
            my $value = $hashMap->get($name);
            $value = $stringUtil->getNonNull($value);
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, $name, $value));
        }
        my $totalNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, $self->{basicItemData}->{TOTAL}, java::lang::Object::jstring($self->{itemInterface}->getTotal()));
        $node->appendChild($totalNode);
        my $size = $self->{vector}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $domNodeInterface = $self->{vector}->get($index);
            my $customNode = $domNodeInterface->toXmlNode($document);
            $node->appendChild($customNode);
        }
        return $node;
}


sub toXmlDoc {
    my ($self) = @_;
        return undef;
}


sub view {
    my ($self) = @_;
        return undef;
}

use java::lang::Object ();
use java::util::HashMap ();
use java::util::Set ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();

1;

