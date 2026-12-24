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

package org::allbinary::logic::system::security::crypt::jcehelper::AbCrypt;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::init::crypt::jcehelper::CryptInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
    $self->{secretComposite} = ($org::allbinary::logic::system::security::crypt::jcehelper::BaseSecretComposite::NULL_SECRET_COMPOSITE // java::lang::Object::jstatic('org::allbinary::logic::system::security::crypt::jcehelper::BaseSecretComposite', 'NULL_SECRET_COMPOSITE'));
    $self->{algorithm} = undef unless exists $self->{algorithm};
}


sub new {
    my ($class, $algorithm) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{algorithm} = $algorithm;
    return $self;
}


sub init {
    my ($self, $keyAsString) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        try {
            try {
                'java::security::Security'->addProvider(($java::lang::Object::jloaded{'org::bouncycastle::jce::provider::BouncyCastleProvider'} // java::lang::Object::jload('org::bouncycastle::jce::provider::BouncyCastleProvider'))->new());
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($commonStrings->{EXCEPTION}, $self, $commonStrings->{INIT}, $e);
                } else { die $jexception; }
        }
            my $key = $self->{tsUtil}->getByteArray($keyAsString);
            my $keySpec = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory'))->getInstance()->getInstance($self->{algorithm}, $key);
            my $keyFactory = 'javax::crypto::SecretKeyFactory'->getInstance($self->{algorithm});
            my $secretKey = $keyFactory->generateSecret($keySpec);
            my $cipher = 'javax::crypto::Cipher'->getInstance($self->{algorithm});
            $self->{secretComposite} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::jcehelper::SecretComposite'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::jcehelper::SecretComposite'))->new($secretKey, $cipher, $key);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE("init Failed", $self, $commonStrings->{INIT}, $e);
            } else { die $jexception; }}
}


sub encrypt {
    my ($self, $array) = @_;
        try {
            return $self->{secretComposite}->encrypt($array);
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
            return $self->{secretComposite}->decrypt($array);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE("decrypt Failed", $self, "decrypt", $e);
            return ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_BYTE_ARRAY};
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::security::Security ();
# use java::security::spec::KeySpec ();
# use javax::crypto::Cipher ();
# use javax::crypto::SecretKey ();
# use javax::crypto::SecretKeyFactory ();
# lazy: use org::allbinary::TsUtil ();
use org::allbinary::init::crypt::jcehelper::CryptInterface ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::bouncycastle::jce::provider::BouncyCastleProvider ();
use org::allbinary::logic::system::security::crypt::jcehelper::BaseSecretComposite ();
# lazy: use org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory ();
# lazy: use org::allbinary::logic::system::security::crypt::jcehelper::SecretComposite ();

1;

