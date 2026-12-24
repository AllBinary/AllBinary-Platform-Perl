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

package org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValues;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{propertyValueVector} = undef unless exists $self->{propertyValueVector};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of CssPropertyValues takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{propertyValueVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    return $self;
}


sub _new1 {
    my ($class, $node) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $indexPropertyValueHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $self->{propertyValueVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $cssPropertyNodeVector = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getAllNodes(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData'))->getInstance()->{NAME}, $node->getChildNodes());
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{STYLE})) {
            $self->{logUtil}->putF("Number Of Properties: " . $cssPropertyNodeVector->size(), $self, "CssProperties()");
        }
        my $size = $cssPropertyNodeVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $cssPropertyValueNode = $cssPropertyNodeVector->get($index);
            my $valueNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::data::tree::dom::DomData::VALUE // java::lang::Object::jstatic('org::allbinary::data::tree::dom::DomData', 'VALUE')), $cssPropertyValueNode->getChildNodes());
            my $propertyValue = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($valueNode);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{STYLE})) {
                $self->{logUtil}->putF("Property Value: " . ($propertyValue // 'null'), $self, "CssProperties()");
            }
            my $indexNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::data::tree::dom::DomData::INDEX // java::lang::Object::jstatic('org::allbinary::data::tree::dom::DomData', 'INDEX')), $cssPropertyValueNode->getChildNodes());
            my $indexValue = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($indexNode);
            $indexPropertyValueHashMap->put($indexValue, $propertyValue);
        }
        my $size2 = $indexPropertyValueHashMap->keySet()->size();
        for (my $index = 0; $index < $size2; $index++) {
            my $indexInt = $index;
            my $propertyValue = $indexPropertyValueHashMap->get(("" . ($indexInt)));
            $self->{propertyValueVector}->add($propertyValue);
        }
    return $self;
}


sub toHashMap {
    my ($self) = @_;
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        my $cssPropertyValueData = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData'))->getInstance();
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $size = $self->{propertyValueVector}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $value = $self->{propertyValueVector}->get($index);
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            $stringBuffer->append($cssPropertyValueData->{NAME});
            $stringBuffer->append($commonSeps->{BRACKET_OPEN});
            $stringBuffer->appendint($index);
            $stringBuffer->append($commonSeps->{BRACKET_CLOSE});
            $hashMap->put(java::lang::Object::jstring($stringBuffer), $value);
            (++$index > 2147483647 && ($index = -2147483648));
        }
        return $hashMap;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            my $hashMap = $self->toHashMap();
            $self->{logUtil}->putF("CssPropertyValues HashMap: " . (java::lang::Object::jstring($hashMap) // 'null'), $self, "toXmlNode()");
        }
        return ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueIndexNodes($document, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyData'))->getInstance()->{VALUES}, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData'))->getInstance()->{NAME}, $self->{propertyValueVector});
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::data::tree::dom::DomData ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValueData ();
# lazy: use org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyData ();

1;

