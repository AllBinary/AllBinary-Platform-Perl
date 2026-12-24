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

package org::allbinary::input::automation::robot::osgi::InputAutomationRobotBundleActivator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::osgi::framework::BundleActivator';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{inputRobotInterface} = undef unless exists $self->{inputRobotInterface};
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
sub registerAsService {
    my ($self, $bundleContext) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::osgi::OSGIActivatorUtil'} // java::lang::Object::jload('org::allbinary::osgi::OSGIActivatorUtil'))->registerAsService($bundleContext, $self->getServiceFactory(), (('bundle::input::automation::robot::InputAutomationRobotServiceInterface') =~ s/::/./gr));
}


# throws Exception
sub getInputAutomationRobotChangeListener {
    my ($self, $context) = @_;
        my $serviceReference = $context->getServiceReference((('bundle::input::automation::robot::InputAutomationRobotChangeListener') =~ s/::/./gr));
        if (defined($serviceReference)) {
            my $inputAutomationRobotChangeListener = $context->getService($serviceReference);
            if (!defined($inputAutomationRobotChangeListener)) {
                die java::lang::Throwable::jnew('java::lang::Exception', "No Service For ServiceReference");
            }
            return $inputAutomationRobotChangeListener;
        } else {
            $self->{logUtil}->putF("No ServiceReference: " . ((('bundle::input::automation::robot::InputAutomationRobotChangeListener') =~ s/::/./gr) // 'null'), $self, "getInputAutomationRobotChangeListener");
            return undef;
        }
}


sub addRobots {
    my ($self, $context) = @_;
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "addRobots");
            my $inputAutomationRobotChangeListener = $self->getInputAutomationRobotChangeListener($context);
            if (defined($inputAutomationRobotChangeListener)) {
                for (my $index = 0; $index < scalar(@{$self->getInputRobotInterface()}); $index++) {
                    my $inputAutomationRobotChangeEvent = ($java::lang::Object::jloaded{'org::allbinary::input::automation::robot::osgi::InputAutomationRobotUtil'} // java::lang::Object::jload('org::allbinary::input::automation::robot::osgi::InputAutomationRobotUtil'))->getChangeEvent($self->getInputRobotInterface()->[$index]);
                    $inputAutomationRobotChangeListener->onAdd($inputAutomationRobotChangeEvent);
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->putF($self->{commonStrings}->{EXCEPTION}, $self, "addModules");
            } else { die $jexception; }}
}


sub removeRobots {
    my ($self, $context) = @_;
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "removeRobots");
            my $inputAutomationRobotChangeListener = $self->getInputAutomationRobotChangeListener($context);
            if (defined($inputAutomationRobotChangeListener)) {
                for (my $index = 0; $index < scalar(@{$self->getInputRobotInterface()}); $index++) {
                    my $inputAutomationRobotChangeEvent = ($java::lang::Object::jloaded{'org::allbinary::input::automation::robot::osgi::InputAutomationRobotUtil'} // java::lang::Object::jload('org::allbinary::input::automation::robot::osgi::InputAutomationRobotUtil'))->getChangeEvent($self->getInputRobotInterface()->[$index]);
                    $inputAutomationRobotChangeListener->onRemove($inputAutomationRobotChangeEvent);
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->putF($self->{commonStrings}->{EXCEPTION}, $self, "removeRobots");
            } else { die $jexception; }}
}


# throws Exception
sub start {
    my ($self, $context) = @_;
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{START});
        $self->addRobots($context);
        $self->registerAsService($context);
}


# throws Exception
sub stop {
    my ($self, $context) = @_;
        $self->{logUtil}->putF("Stop", $self, $self->{commonStrings}->{START});
        $self->removeRobots($context);
}


sub getServiceFactory {
    my ($self) = @_;
        return $self->{serviceFactory};
}


sub setServiceFactory {
    my ($self, $serviceObject) = @_;
        $self->{serviceFactory} = $serviceObject;
}


sub getInputRobotInterface {
    my ($self) = @_;
        return $self->{inputRobotInterface};
}


sub setInputRobotInterface {
    my ($self, $inputRobotInterface) = @_;
        $self->{inputRobotInterface} = $inputRobotInterface;
}

use java::lang::Object ();
use org::osgi::framework::BundleActivator ();
# lazy: use org::osgi::framework::BundleContext ();
# lazy: use org::osgi::framework::ServiceFactory ();
# lazy: use org::osgi::framework::ServiceReference ();
use bundle::input::automation::robot::InputAutomationRobotChangeListener ();
use bundle::input::automation::robot::InputAutomationRobotServiceInterface ();
# lazy: use org::allbinary::input::automation::robot::InputRobotInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::osgi::OSGIActivatorUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::input::automation::robot::osgi::InputAutomationRobotUtil ();

1;

