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

package org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::osgi::framework::ServiceFactory';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{inputAutomationModuleInterfaceArray} = undef unless exists $self->{inputAutomationModuleInterfaceArray};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getService {
    my ($self, $bundle, $registration) = @_;
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "getService");
        return 'bundle::input::automation::module::InputAutomationModuleService'->new($self->getInputAutomationModuleInterfaceArray());
}


sub ungetService {
    my ($self, $bundle, $registration, $service) = @_;
}


sub getInputAutomationModuleInterfaceArray {
    my ($self) = @_;
        return $self->{inputAutomationModuleInterfaceArray};
}


sub setInputAutomationModuleInterfaceArray {
    my ($self, $inputAutomationModuleInterfaceArray) = @_;
        $self->{inputAutomationModuleInterfaceArray} = $inputAutomationModuleInterfaceArray;
}

use java::lang::Object ();
# lazy: use org::osgi::framework::Bundle ();
use org::osgi::framework::ServiceFactory ();
# lazy: use org::osgi::framework::ServiceRegistration ();
use bundle::input::automation::module::InputAutomationModuleService ();
# lazy: use org::allbinary::input::automation::module::InputAutomationModuleFactoryInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

