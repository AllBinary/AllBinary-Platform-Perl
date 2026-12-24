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

package org::allbinary::business::user::commerce::shipping::ShippingMethods;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::user::commerce::shipping::ShippingMethodsInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{shippingVector} = undef unless exists $self->{shippingVector};
    $self->{defaultShippingMethodInterface} = undef unless exists $self->{defaultShippingMethodInterface};
}


sub new {
    my ($class, $abeClientInformation, $storeFrontInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{defaultShippingMethodInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory'))->new($abeClientInformation, $storeFrontInterface)->getDefaultInstance();
        $self->{shippingVector} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory'))->new($abeClientInformation, $storeFrontInterface)->getInstance();
    return $self;
}


sub get {
    my ($self) = @_;
        return $self->{shippingVector};
}


# throws Exception
sub getShippingInterface {
    my ($self, $name) = @_;
        my $shipping = undef;
        my $size = $self->{shippingVector}->size();
        for (my $index = 0; $index < $size; $index++) {
            $shipping = $self->{shippingVector}->get($index);
            if (($name cmp $shipping->getName()) == 0) {
                return $shipping;
            }
        }
        my $error = "Error Finding Shipping: " . ($name // 'null');
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SHIPPINGERROR})) {
            $self->{logUtil}->putF($self->{commonStrings}->{EXCEPTION}, $self, "getShippingInterface(String name)");
        }
        die java::lang::Throwable::jnew('java::lang::Exception', $error);
}


# throws Exception
sub getDefault {
    my ($self) = @_;
        return $self->{defaultShippingMethodInterface};
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::commerce::shipping::modules::ShippingInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::business::user::commerce::shipping::ShippingMethodsInterface ();
# lazy: use org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory ();

1;

