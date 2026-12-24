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

package org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getChangeEvent {
    my ($class, $inputAutomationModuleInterface) = @_;
        my $inputAutomationModuleConfiguration = ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration'} // java::lang::Object::jload('org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration'))->new($inputAutomationModuleInterface);
        my $inputAutomationConfigurationModuleChangeEvent = ($java::lang::Object::jloaded{'org::allbinary::input::automation::configuration::InputAutomationConfigurationModuleChangeEvent'} // java::lang::Object::jload('org::allbinary::input::automation::configuration::InputAutomationConfigurationModuleChangeEvent'))->new($inputAutomationModuleConfiguration);
        return $inputAutomationConfigurationModuleChangeEvent;
}

use java::lang::Object ();
# lazy: use org::allbinary::input::automation::module::InputAutomationModuleFactoryInterface ();
# lazy: use org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration ();
# lazy: use org::allbinary::input::automation::configuration::InputAutomationConfigurationModuleChangeEvent ();

1;

