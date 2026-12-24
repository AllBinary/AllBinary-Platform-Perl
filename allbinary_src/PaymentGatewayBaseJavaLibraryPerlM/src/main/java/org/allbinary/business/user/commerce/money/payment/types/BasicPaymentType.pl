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

package org::allbinary::business::user::commerce::money::payment::types::BasicPaymentType;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{value} = undef unless exists $self->{value};
    $self->{paymentGatewayInterfaceFactoryInterface} = undef unless exists $self->{paymentGatewayInterfaceFactoryInterface};
    $self->{paymentGatewayDomNodeFactoryInterface} = undef unless exists $self->{paymentGatewayDomNodeFactoryInterface};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    die "No constructor of BasicPaymentType takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $paymentMethod) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->init($paymentMethod);
    return $self;
}


sub _new3 {
    my ($class, $paymentMethod, $paymentGatewayInterfaceFactoryInterface, $paymentGatewayDomNodeFactoryInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->init($paymentMethod);
        $self->{paymentGatewayInterfaceFactoryInterface} = $paymentGatewayInterfaceFactoryInterface;
        $self->{paymentGatewayDomNodeFactoryInterface} = $paymentGatewayDomNodeFactoryInterface;
    return $self;
}


sub init {
    my ($self, $paymentMethod) = @_;
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $UNDERSCORE = "_";
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE}, $UNDERSCORE);
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP}, $UNDERSCORE);
        $hashMap->put("-", $UNDERSCORE);
        my $replace = ($java::lang::Object::jloaded{'org::allbinary::logic::string::regex::replace::Replace'} // java::lang::Object::jload('org::allbinary::logic::string::regex::replace::Replace'))->new($hashMap);
        $self->{name} = $replace->all($paymentMethod);
        $self->{value} = $paymentMethod;
        ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil'))->getInstance()->add($self);
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub getValue {
    my ($self) = @_;
        return $self->{value};
}


# throws Exception
sub getPaymentGatewayInterfaceFactoryInterface {
    my ($self) = @_;
        if (!defined($self->{paymentGatewayInterfaceFactoryInterface})) {
            die java::lang::Throwable::jnew('java::lang::Exception', "PaymentGatewayInterfaceFactoryInterface is Null");
        }
        return $self->{paymentGatewayInterfaceFactoryInterface};
}


# throws Exception
sub getPaymentGatewayDomNodeFactoryInterface {
    my ($self) = @_;
        if (!defined($self->{paymentGatewayDomNodeFactoryInterface})) {
            die java::lang::Throwable::jnew('java::lang::Exception', "PaymentGatewayDomNodeFactoryInterface is Null");
        }
        return $self->{paymentGatewayDomNodeFactoryInterface};
}


sub getKey {
    my ($self) = @_;
        return $self->getName();
}


sub toVector {
    my ($self) = @_;
        my $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $vector->add($self->{name});
        $vector->add($self->{value});
        return $vector;
}


sub toHashMap {
    my ($self) = @_;
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'NAME'))), $self->{name});
        $hashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'VALUE'))), $self->{value});
        return $hashMap;
}


sub toString {
    my ($self) = @_;
        return $self->{name};
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactoryInterface ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::modules::gateway::PaymentGatewayDomNodeFactoryInterface ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::regex::replace::Replace ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil ();

1;

