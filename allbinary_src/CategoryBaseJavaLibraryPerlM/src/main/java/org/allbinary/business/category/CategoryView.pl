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

package org::allbinary::business::category::CategoryView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{categoryInterface} = undef unless exists $self->{categoryInterface};
}


sub new {
    my ($class, $categoryInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{categoryInterface} = $categoryInterface;
    return $self;
}


sub getCategoryInterface {
    my ($self) = @_;
        return $self->{categoryInterface};
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $node = $document->createElement(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{NAME});
        my $childCategoryVector = $self->{categoryInterface}->getChildNodes();
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
            $self->{logUtil}->putF("Number Of Children: " . $childCategoryVector->size(), $self, "toXmlNode");
        }
        my $size = $childCategoryVector->size();
        for (my $i = 0; $i < $size; $i++) {
            my $anyType = $childCategoryVector->get($i);
            my $categoryPropertiesInterface = undef;
            if (($java::lang::Object::jloaded{'org::allbinary::logic::java::anyType::InterfaceUtil'} // java::lang::Object::jload('org::allbinary::logic::java::anyType::InterfaceUtil'))->isImplemented("CategoryPropertiesInterface", $anyType)) {
                $categoryPropertiesInterface = $anyType;
            } elsif (($java::lang::Object::jloaded{'org::allbinary::logic::java::anyType::InterfaceUtil'} // java::lang::Object::jload('org::allbinary::logic::java::anyType::InterfaceUtil'))->isImplemented("CategoryInterface", $anyType)) {
                my $categoryInterface = $anyType;
                $categoryPropertiesInterface = $categoryInterface->getProperties();
            } else {
                my $isImpl = ($java::lang::Object::jloaded{'org::allbinary::logic::java::anyType::InterfaceUtil'} // java::lang::Object::jload('org::allbinary::logic::java::anyType::InterfaceUtil'))->viewAll(ref($anyType), ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE});
                die java::lang::Throwable::jnew('java::lang::Exception', "CategoryView found unknown object.\n" . "Show Testing:" . ($isImpl // 'null'));
            }
            my $childCategoryNode = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::CategoryPropertiesView'} // java::lang::Object::jload('org::allbinary::business::category::properties::CategoryPropertiesView'))->new($categoryPropertiesInterface)->toXmlNode($document);
            $node->appendChild($childCategoryNode);
        }
        return $node;
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::category::properties::CategoryPropertiesInterface ();
# lazy: use org::allbinary::business::category::properties::CategoryPropertiesView ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::java::anyType::InterfaceUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::business::category::CategoryData ();

1;

