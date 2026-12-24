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

package org::allbinary::input::automation::osgi::InputAutomationServiceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::osgi::framework::ServiceFactory';

tie our $inputAutomationServiceFactory, 'java::lang::LazyStatic', sub { 'org::allbinary::input::automation::osgi::InputAutomationServiceFactory'->new() };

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


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::input::automation::osgi::InputAutomationServiceFactory::inputAutomationServiceFactory;
}


sub getService {
    my ($self, $bundle, $registration) = @_;
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "getService");
        return ($java::lang::Object::jloaded{'org::allbinary::input::automation::InputAutomationJFrame'} // java::lang::Object::jload('org::allbinary::input::automation::InputAutomationJFrame'))->getInstance();
}


sub ungetService {
    my ($self, $bundle, $registration, $service) = @_;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::osgi::framework::Bundle ();
use org::osgi::framework::ServiceFactory ();
# lazy: use org::osgi::framework::ServiceRegistration ();
# lazy: use org::allbinary::input::automation::InputAutomationJFrame ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

