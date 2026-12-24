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

package org::allbinary::logic::system::security::crypt::jcehelper::BasicCrypt;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::init::crypt::jcehelper::CryptInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{byteUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::java::byteutil::ByteUtil'} // java::lang::Object::jload('org::allbinary::logic::java::byteutil::ByteUtil'))->getInstance();
    $self->{key} = undef unless exists $self->{key};
}


sub new {
    my ($class, $keyAsString) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $key = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_BYTE_ARRAY};
        try {
            $key = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->getByteArray($keyAsString);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($commonStrings->{EXCEPTION}, $self, "AbCrypt(alg,key)", $e);
            } else { die $jexception; }}
        $self->{key} = $key;
    return $self;
}


sub encrypt {
    my ($self, $array) = @_;
        try {
            return $self->mutilate($array);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE("Encrypt Failed", $self, "encrypt", $e);
            return ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_BYTE_ARRAY};
            } else { die $jexception; }}
}


sub decrypt {
    my ($self, $array) = @_;
        try {
            return $self->mutilate($array);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE("decrypt Failed", $self, "decrypt", $e);
            return ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_BYTE_ARRAY};
            } else { die $jexception; }}
}


sub mutilate {
    my ($self, $array) = @_;
        my $value = 0;
        for (my $index = 0; $index < scalar(@{$self->{key}}); $index++) {
            $value = $self->{key}->[$index];
            $array = $self->{byteUtil}->xor($array, $value);
        }
        return $array;
}

use java::lang::Object ();
# lazy: use org::allbinary::TsUtil ();
use org::allbinary::init::crypt::jcehelper::CryptInterface ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::java::byteutil::ByteUtil ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

