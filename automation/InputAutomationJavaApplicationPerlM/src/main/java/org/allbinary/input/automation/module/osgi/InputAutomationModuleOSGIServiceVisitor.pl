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

package org::allbinary::input::automation::module::osgi::InputAutomationModuleOSGIServiceVisitor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::osgi::OSGIServiceVisitorInterface';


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


sub visit_j1_1 {
    my ($self, $anyType) = @_;
        return $self->visit_jsig_OSGIServiceInterface($anyType);
}
BEGIN { *visit_jsig_Object = \&visit_j1_1; }


sub visit_j1_2 {
    my ($self, $osgiServiceInterface) = @_;
        try {
            my $inputAutomationModuleService = $osgiServiceInterface;
            my $inputAutomationModuleInterfaceArray = $inputAutomationModuleService->getInputAutomationModuleInterfaceArray();
            for (my $index = 0; $index < scalar(@{$inputAutomationModuleInterfaceArray}); $index++) {
                ($java::lang::Object::jloaded{'org::allbinary::input::automation::InputAutomationJFrame'} // java::lang::Object::jload('org::allbinary::input::automation::InputAutomationJFrame'))->getInstance()->onAdd_jsig_InputAutomationConfigurationModuleChangeEvent(($java::lang::Object::jloaded{'org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil'} // java::lang::Object::jload('org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil'))->getChangeEvent($inputAutomationModuleInterfaceArray->[$index]));
            }
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "visit", $e);
            return 0;
            } else { die $jexception; }}
}
BEGIN { *visit_jsig_OSGIServiceInterface = \&visit_j1_2; }

sub visit {
    my ($invocant, @arguments) = @_;
    return visit_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method visit takes " . scalar(@arguments) . " arguments";
}

sub visit_j1 {
    my ($invocant, @arguments) = @_;
    return visit_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return visit_j1_2($invocant, @arguments);
}

use java::lang::Object ();
use bundle::input::automation::module::InputAutomationModuleService ();
# lazy: use org::allbinary::input::automation::InputAutomationJFrame ();
# lazy: use org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil ();
# lazy: use org::allbinary::input::automation::module::InputAutomationModuleFactoryInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::osgi::OSGIServiceInterface ();
use org::allbinary::osgi::OSGIServiceVisitorInterface ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

