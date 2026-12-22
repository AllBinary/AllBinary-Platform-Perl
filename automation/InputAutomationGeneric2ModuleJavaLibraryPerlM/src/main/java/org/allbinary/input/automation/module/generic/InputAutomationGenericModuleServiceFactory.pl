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

package org::allbinary::input::automation::module::generic::InputAutomationGenericModuleServiceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceFactory';

tie our $inputAutomationGenericModuleServiceFactory, 'java::lang::LazyStatic', sub { 'org::allbinary::input::automation::module::generic::InputAutomationGenericModuleServiceFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        try {
            my $inputAutomationModuleInterfaceArray = [(undef) x (1)];
            $inputAutomationModuleInterfaceArray->[0] = ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::GenericModuleFactory'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::GenericModuleFactory'))->new();
            $self->setInputAutomationModuleInterfaceArray($inputAutomationModuleInterfaceArray);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::input::automation::module::generic::InputAutomationGenericModuleServiceFactory::inputAutomationGenericModuleServiceFactory;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::input::automation::module::InputAutomationModuleFactoryInterface ();
use org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::input::automation::module::generic::GenericModuleFactory ();

1;

