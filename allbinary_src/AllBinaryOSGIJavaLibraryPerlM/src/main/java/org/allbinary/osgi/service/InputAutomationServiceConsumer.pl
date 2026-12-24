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

package org::allbinary::osgi::service::InputAutomationServiceConsumer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{osgiServiceUtil} = ($java::lang::Object::jloaded{'org::allbinary::osgi::service::OSGIServiceUtil'} // java::lang::Object::jload('org::allbinary::osgi::service::OSGIServiceUtil'))->getInstance();
    $self->{registryName} = undef unless exists $self->{registryName};
    $self->{bundleContext} = undef unless exists $self->{bundleContext};
    $self->{osgiServiceVisitorInterface} = undef unless exists $self->{osgiServiceVisitorInterface};
}


sub new {
    my ($class, $registryName, $bundleContext, $osgiServiceVisitorInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setRegistryName($registryName);
        $self->setBundleContext($bundleContext);
        $self->setOsgiServiceVisitorInterface($osgiServiceVisitorInterface);
    return $self;
}


# throws Exception
sub process {
    my ($self) = @_;
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{PROCESS});
        my $vector = $self->{osgiServiceUtil}->getServicesObjectVector($self->getBundleContext(), $self->getServiceReferences());
        $self->{logUtil}->putF("Processing " . $vector->size() . " Services", $self, $self->{commonStrings}->{PROCESS});
        my $size = $vector->size();
        my $osgiServiceInterface = undef;
        for (my $index = 0; $index < $size; $index++) {
            $osgiServiceInterface = $vector->get($index);
            if (!($self->getOsgiServiceVisitorInterface()->visit($osgiServiceInterface))) {
                die java::lang::Throwable::jnew('java::lang::Exception', "Unable to process service: " . ($osgiServiceInterface // 'null'));
            }
        }
}


# throws Exception
sub getServiceReferences {
    my ($self) = @_;
        return $self->getBundleContext()->getServiceReferences($self->getRegistryName(), undef);
}


sub getBundleContext {
    my ($self) = @_;
        return $self->{bundleContext};
}


sub setBundleContext {
    my ($self, $aBundleContext) = @_;
        $self->{bundleContext} = $aBundleContext;
}


sub getRegistryName {
    my ($self) = @_;
        return $self->{registryName};
}


sub setRegistryName {
    my ($self, $registryName) = @_;
        $self->{registryName} = $registryName;
}


sub getOsgiServiceVisitorInterface {
    my ($self) = @_;
        return $self->{osgiServiceVisitorInterface};
}


sub setOsgiServiceVisitorInterface {
    my ($self, $osgiServiceVisitorInterface) = @_;
        $self->{osgiServiceVisitorInterface} = $osgiServiceVisitorInterface;
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::osgi::framework::BundleContext ();
# lazy: use org::osgi::framework::ServiceReference ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::osgi::OSGIServiceInterface ();
# lazy: use org::allbinary::osgi::OSGIServiceVisitorInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::osgi::service::OSGIServiceUtil ();

1;

