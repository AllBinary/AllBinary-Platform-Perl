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

package org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPrimaryKey;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{storeName} = undef unless exists $self->{storeName};
    $self->{name} = undef unless exists $self->{name};
}


sub new {
    my ($class, $storeName, $gatewayName) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setStoreName($storeName);
        $self->setName($gatewayName);
    return $self;
}


sub getStoreName {
    my ($self) = @_;
        return $self->{storeName};
}


sub setStoreName {
    my ($self, $storeName) = @_;
        $self->{storeName} = $storeName;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub setName {
    my ($self, $name) = @_;
        $self->{name} = $name;
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append((('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayPrimaryKey') =~ s/::/./gr));
        $stringBuffer->append(((($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFront'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFront'))) =~ s/::/./gr));
        $stringBuffer->append(" =");
        $stringBuffer->append($self->getStoreName());
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        $stringBuffer->append(((($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::PaymentGateway'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGateway'))) =~ s/::/./gr));
        $stringBuffer->append("=");
        $stringBuffer->append($self->getName());
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFront ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# use java::io::Serializable ();

1;

