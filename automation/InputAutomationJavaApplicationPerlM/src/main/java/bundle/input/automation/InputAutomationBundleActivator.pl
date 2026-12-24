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

package bundle::input::automation::InputAutomationBundleActivator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::osgi::framework::BundleActivator','bundle::input::automation::InputAutomationBundleActivatorListenerInterface';

our $moduleManagementThread = undef;
our $bundleContext = undef;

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
        return $bundle::input::automation::InputAutomationBundleActivator::bundleContext;
}


# throws Exception
sub start {
    my ($self, $bundleContext) = @_;
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{START});
            $bundle::input::automation::InputAutomationBundleActivator::bundleContext = $bundleContext;
            $bundle::input::automation::InputAutomationBundleActivator::moduleManagementThread = 'java::lang::Thread'->new(($java::lang::Object::jloaded{'org::allbinary::input::automation::module::osgi::InputAutomationNewBundleRunnable'} // java::lang::Object::jload('org::allbinary::input::automation::module::osgi::InputAutomationNewBundleRunnable'))->new($self));
            $bundle::input::automation::InputAutomationBundleActivator::moduleManagementThread->start();
            ($java::lang::Object::jloaded{'org::allbinary::input::automation::InputAutomationJFrame'} // java::lang::Object::jload('org::allbinary::input::automation::InputAutomationJFrame'))->create($self);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{START}, $e);
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub registerAsService {
    my ($self) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::osgi::OSGIActivatorUtil'} // java::lang::Object::jload('org::allbinary::osgi::OSGIActivatorUtil'))->registerAsService($self->getBundleContext(), ($java::lang::Object::jloaded{'org::allbinary::input::automation::osgi::InputAutomationServiceFactory'} // java::lang::Object::jload('org::allbinary::input::automation::osgi::InputAutomationServiceFactory'))->getInstance(), (('bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener') =~ s/::/./gr));
        ($java::lang::Object::jloaded{'org::allbinary::osgi::OSGIActivatorUtil'} // java::lang::Object::jload('org::allbinary::osgi::OSGIActivatorUtil'))->registerAsService($self->getBundleContext(), ($java::lang::Object::jloaded{'org::allbinary::input::automation::osgi::InputAutomationServiceFactory'} // java::lang::Object::jload('org::allbinary::input::automation::osgi::InputAutomationServiceFactory'))->getInstance(), (('bundle::input::automation::robot::InputAutomationRobotChangeListener') =~ s/::/./gr));
}


# throws Exception
sub useServices {
    my ($self) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::input::automation::robot::osgi::InputAutomationRobotServiceConsumer'} // java::lang::Object::jload('org::allbinary::input::automation::robot::osgi::InputAutomationRobotServiceConsumer'))->new($self->getBundleContext())->process();
        ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceConsumer'} // java::lang::Object::jload('org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceConsumer'))->new($self->getBundleContext())->process();
}


# throws Exception
sub stop {
    my ($self, $context) = @_;
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "stop");
        if (defined(($java::lang::Object::jloaded{'org::allbinary::input::automation::InputAutomationJFrame'} // java::lang::Object::jload('org::allbinary::input::automation::InputAutomationJFrame'))->getInstance())) {
            ($java::lang::Object::jloaded{'org::allbinary::input::automation::InputAutomationJFrame'} // java::lang::Object::jload('org::allbinary::input::automation::InputAutomationJFrame'))->destroy();
        } else {
            $self->{logUtil}->putF("Nothing to stop", $self, "stop");
        }
}

use java::lang::Object ();
use org::osgi::framework::BundleActivator ();
# lazy: use org::osgi::framework::BundleContext ();
use bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener ();
use bundle::input::automation::robot::InputAutomationRobotChangeListener ();
# lazy: use org::allbinary::input::automation::InputAutomationJFrame ();
# lazy: use org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceConsumer ();
# lazy: use org::allbinary::input::automation::module::osgi::InputAutomationNewBundleRunnable ();
# lazy: use org::allbinary::input::automation::osgi::InputAutomationServiceFactory ();
# lazy: use org::allbinary::input::automation::robot::osgi::InputAutomationRobotServiceConsumer ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::osgi::OSGIActivatorUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
use bundle::input::automation::InputAutomationBundleActivatorListenerInterface ();
use java::lang::Thread ();

1;

