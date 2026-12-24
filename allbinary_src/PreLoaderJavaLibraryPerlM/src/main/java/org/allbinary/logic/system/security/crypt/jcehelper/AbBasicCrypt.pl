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

package org::allbinary::logic::system::security::crypt::jcehelper::AbBasicCrypt;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::init::crypt::jcehelper::CryptInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{cipher} = undef unless exists $self->{cipher};
    $self->{secretKey} = undef unless exists $self->{secretKey};
    $self->{algorithm} = undef unless exists $self->{algorithm};
    $self->{key} = undef unless exists $self->{key};
}


sub new {
    my ($class, $algorithm, $key) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        try {
            $self->{algorithm} = $algorithm;
            $self->{key} = [unpack("C*", $key)];
            $self->init();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($commonStrings->{EXCEPTION}, $self, "AbCrypt(alg,key)", $e);
            } else { die $jexception; }}
    return $self;
}


sub init {
    my ($self) = @_;
        try {
            my $sunJce = ($java::lang::Object::jloaded{'com::sun::crypto::provider::SunJCE'} // java::lang::Object::jload('com::sun::crypto::provider::SunJCE'))->new();
            'java::security::Security'->addProvider($sunJce);
            my $keySpec = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory'))->getInstance()->getInstance($self->{algorithm}, $self->{key});
            my $keyFactory = 'javax::crypto::SecretKeyFactory'->getInstance($self->{algorithm});
            $self->{secretKey} = $keyFactory->generateSecret($keySpec);
            $self->{cipher} = 'javax::crypto::Cipher'->getInstance($self->{algorithm});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE("init Failed", $self, $commonStrings->{INIT}, $e);
            } else { die $jexception; }}
}


sub encrypt {
    my ($self, $array) = @_;
        try {
            $self->{cipher}->init(($javax::crypto::Cipher::ENCRYPT_MODE // java::lang::Object::jstatic('javax::crypto::Cipher', 'ENCRYPT_MODE')), $self->{secretKey});
            my $ivArray = $self->{secretKey}->getEncoded();
            my $encrypted = $self->{cipher}->doFinal($array);
            my $result = [(0) x (((((scalar(@{$ivArray}) + scalar(@{$encrypted})) & 4294967295) ^ 2147483648) - 2147483648))];
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("ivArray Length: " . scalar(@{$ivArray}), $self, "encrypt");
            for (my $index = 0; $index < scalar(@{$ivArray}); $index++) {
                $result->[$index] = $ivArray->[$index];
            }
            for (my $index = 0; $index < scalar(@{$encrypted}); $index++) {
                $result->[$index + scalar(@{$ivArray})] = $encrypted->[$index];
            }
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE("Encrypt Failed", $self, "encrypt", $e);
            return undef;
            } else { die $jexception; }}
}


sub decrypt {
    my ($self, $array) = @_;
        try {
            $self->{cipher}->init(($javax::crypto::Cipher::DECRYPT_MODE // java::lang::Object::jstatic('javax::crypto::Cipher', 'DECRYPT_MODE')), $self->{secretKey});
            my $ivArray = [(0) x (8)];
            for (my $index = 0; $index < 8; $index++) {
                $ivArray->[$index] = $array->[$index];
            }
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("ivArray Length: " . scalar(@{$ivArray}), $self, "encrypt");
            my $result = [(0) x (((((scalar(@{$array}) - scalar(@{$ivArray})) & 4294967295) ^ 2147483648) - 2147483648))];
            for (my $index = scalar(@{$ivArray}); $index < scalar(@{$array}); $index++) {
                $result->[$index - scalar(@{$ivArray})] = $array->[$index];
            }
            my $decrypted = $self->{cipher}->doFinal($result);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE("decrypt Failed", $self, "decrypt", $e);
            return undef;
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::security::Provider ();
# use java::security::Security ();
# use java::security::spec::KeySpec ();
# use javax::crypto::Cipher ();
# use javax::crypto::SecretKey ();
# use javax::crypto::SecretKeyFactory ();
use org::allbinary::init::crypt::jcehelper::CryptInterface ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use com::sun::crypto::provider::SunJCE ();
# lazy: use org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory ();

1;

