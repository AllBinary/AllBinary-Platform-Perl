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

package org::allbinary::business::category::properties::CategoryPropertiesView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{categoryPropertiesInterface} = undef unless exists $self->{categoryPropertiesInterface};
}


sub new {
    my ($class, $categoryPropertiesInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{categoryPropertiesInterface} = $categoryPropertiesInterface;
    return $self;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $categoryNode = $document->createElement(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{NAME});
        my $newCategoryNode = $categoryNode;
        $newCategoryNode->setAttribute(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{LABEL}, $self->{categoryPropertiesInterface}->getValue());
        return $categoryNode;
}

use java::lang::Object ();
# lazy: use org::allbinary::business::category::CategoryData ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Element ();
# lazy: use org::w3c::dom::Node ();

1;

