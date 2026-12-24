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

package org::allbinary::bundle::logic::preloader::AllBinaryPreloaderActivator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::osgi::framework::BundleActivator';

our $context = undef;
our $CRYPT_REGISTRY_NAME = "bundle.abcs.logic.system.loader.CryptService";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getBundleContext {
    my ($class) = @_;
        return $org::allbinary::bundle::logic::preloader::AllBinaryPreloaderActivator::context;
}


# throws Exception
sub start {
    my ($self, $context) = @_;
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "start");
            $org::allbinary::bundle::logic::preloader::AllBinaryPreloaderActivator::context = $context;
            $self->registerAsService();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "start", $e);
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub registerAsService {
    my ($self) = @_;
        my $properties = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
        my $serviceRegistration = $org::allbinary::bundle::logic::preloader::AllBinaryPreloaderActivator::context->registerService($CRYPT_REGISTRY_NAME, ($java::lang::Object::jloaded{'org::allbinary::bundle::logic::system::loader::CryptServiceFactory'} // java::lang::Object::jload('org::allbinary::bundle::logic::system::loader::CryptServiceFactory'))->new(), $properties);
        my $serviceReference = $serviceRegistration->getReference();
        $serviceReference = $org::allbinary::bundle::logic::preloader::AllBinaryPreloaderActivator::context->getServiceReference($CRYPT_REGISTRY_NAME);
        if (!defined($serviceReference)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "No Such Service Reference");
        }
}


# throws Exception
sub stop {
    my ($self, $context) = @_;
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "stop");
}

use java::lang::Object ();
use org::osgi::framework::BundleActivator ();
# lazy: use org::osgi::framework::BundleContext ();
# lazy: use org::osgi::framework::ServiceReference ();
# lazy: use org::osgi::framework::ServiceRegistration ();
# lazy: use org::allbinary::bundle::logic::system::loader::CryptServiceFactory ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::ABHashtable ();

1;

