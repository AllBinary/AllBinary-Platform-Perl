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

package org::allbinary::input::automation::module::osgi::InputAutomationModuleBundleActivator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::osgi::framework::BundleActivator';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{inputAutomationModuleInterface} = undef unless exists $self->{inputAutomationModuleInterface};
    $self->{serviceFactory} = undef unless exists $self->{serviceFactory};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->init();
    return $self;
}


# throws Exception
sub init {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub getInputAutomationConfigurationModuleChangeListener {
    my ($self, $context) = @_;
        my $serviceReference = $context->getServiceReference((('bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener') =~ s/::/./gr));
        if (defined($serviceReference)) {
            my $inputAutomationConfigurationModuleChangeListener = $context->getService($serviceReference);
            if (!defined($inputAutomationConfigurationModuleChangeListener)) {
                die java::lang::Throwable::jnew('java::lang::Exception', "No Service For ServiceReference");
            }
            return $inputAutomationConfigurationModuleChangeListener;
        } else {
            $self->{logUtil}->putF("No ServiceReference: " . ((('bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener') =~ s/::/./gr) // 'null'), $self, "addModules");
            return undef;
        }
}


sub addModules {
    my ($self, $context) = @_;
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "addModules");
            my $inputAutomationConfigurationModuleChangeListener = $self->getInputAutomationConfigurationModuleChangeListener($context);
            if (defined($inputAutomationConfigurationModuleChangeListener)) {
                for (my $index = 0; $index < scalar(@{$self->getInputAutomationModuleInterface()}); $index++) {
                    my $inputAutomationConfigurationModuleChangeEvent = ($java::lang::Object::jloaded{'org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil'} // java::lang::Object::jload('org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil'))->getChangeEvent($self->getInputAutomationModuleInterface()->[$index]);
                    $inputAutomationConfigurationModuleChangeListener->onAdd($inputAutomationConfigurationModuleChangeEvent);
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->putF($self->{commonStrings}->{EXCEPTION}, $self, "addModules");
            } else { die $jexception; }}
}


# throws Exception
sub registerAsService {
    my ($self, $bundleContext) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::osgi::OSGIActivatorUtil'} // java::lang::Object::jload('org::allbinary::osgi::OSGIActivatorUtil'))->registerAsService($bundleContext, $self->getServiceFactory(), (('bundle::input::automation::module::InputAutomationModuleServiceInterface') =~ s/::/./gr));
}


sub removeModules {
    my ($self, $context) = @_;
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "removeModules");
            my $inputAutomationConfigurationModuleChangeListener = $self->getInputAutomationConfigurationModuleChangeListener($context);
            if (defined($inputAutomationConfigurationModuleChangeListener)) {
                for (my $index = 0; $index < scalar(@{$self->getInputAutomationModuleInterface()}); $index++) {
                    my $inputAutomationConfigurationModuleChangeEvent = ($java::lang::Object::jloaded{'org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil'} // java::lang::Object::jload('org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil'))->getChangeEvent($self->getInputAutomationModuleInterface()->[$index]);
                    $inputAutomationConfigurationModuleChangeListener->onRemove($inputAutomationConfigurationModuleChangeEvent);
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->putF($self->{commonStrings}->{EXCEPTION}, $self, "removeModules");
            } else { die $jexception; }}
}


# throws Exception
sub start {
    my ($self, $context) = @_;
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{START});
        $self->addModules($context);
        $self->registerAsService($context);
}


# throws Exception
sub stop {
    my ($self, $context) = @_;
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "stop");
        $self->removeModules($context);
}


sub getInputAutomationModuleInterface {
    my ($self) = @_;
        return $self->{inputAutomationModuleInterface};
}


sub setInputAutomationModuleInterface {
    my ($self, $inputAutomationModuleInterface) = @_;
        $self->{inputAutomationModuleInterface} = $inputAutomationModuleInterface;
}


sub getServiceFactory {
    my ($self) = @_;
        return $self->{serviceFactory};
}


sub setServiceFactory {
    my ($self, $serviceObject) = @_;
        $self->{serviceFactory} = $serviceObject;
}

use java::lang::Object ();
use org::osgi::framework::BundleActivator ();
# lazy: use org::osgi::framework::BundleContext ();
# lazy: use org::osgi::framework::ServiceFactory ();
# lazy: use org::osgi::framework::ServiceReference ();
use bundle::input::automation::module::InputAutomationModuleServiceInterface ();
use bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener ();
# lazy: use org::allbinary::input::automation::configuration::InputAutomationConfigurationModuleChangeEvent ();
# lazy: use org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil ();
# lazy: use org::allbinary::input::automation::module::InputAutomationModuleFactoryInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::osgi::OSGIActivatorUtil ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

