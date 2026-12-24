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

package org::allbinary::business::user::commerce::shipping::modules::PickUpShippingModule;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::user::commerce::shipping::modules::ShippingInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{name} = "No Shipping (For Pickup Orders Only)";
    $self->{description} = "This shipping method is for pickup orders only.";
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getCost {
    my ($self, $order) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::Money'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::Money'))->new();
}


sub getDescription {
    my ($self) = @_;
        return $self->{description};
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}

use java::lang::Object ();
# lazy: use org::allbinary::business::user::commerce::inventory::order::OrderInterface ();
# lazy: use org::allbinary::business::user::commerce::money::Money ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::business::user::commerce::shipping::modules::ShippingInterface ();

1;

