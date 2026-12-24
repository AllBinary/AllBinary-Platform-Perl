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

package org::allbinary::input::automation::module::InputAutomationModuleFactoryFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{hashMap} = undef unless exists $self->{hashMap};
    $self->{defaultListModelHelper} = undef unless exists $self->{defaultListModelHelper};
    $self->{helpSetListenerInterface} = undef unless exists $self->{helpSetListenerInterface};
}


sub new {
    my ($class, $inputAutomationModuleConfigurations, $helpSetListenerInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{helpSetListenerInterface} = $helpSetListenerInterface;
        $self->{defaultListModelHelper} = ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::DefaultListModelHelper'} // java::lang::Object::jload('org::allbinary::input::automation::module::DefaultListModelHelper'))->new();
        $self->{hashMap} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $collection = $inputAutomationModuleConfigurations->getHashMap()->values();
        my $iterator = $collection->iterator();
        my $inputAutomationModuleConfiguration = undef;
        while ($iterator->hasNext()) {
            $inputAutomationModuleConfiguration = $iterator->next();
            $self->add($inputAutomationModuleConfiguration);
        }
        $self->{defaultListModelHelper}->initDefaultModelList();
        $self->{logUtil}->putF("Loaded " . $self->{hashMap}->size() . "/" . ($self->{defaultListModelHelper}->getListModel()->getSize() // 'null') . " Input Automation Modules", $self, "Contructor");
    return $self;
}


sub add {
    my ($self, $inputAutomationModuleConfiguration) = @_;
        my $inputAutomationModuleInterface = $inputAutomationModuleConfiguration->getInputAutomationModuleInterface();
        $self->{hashMap}->put($inputAutomationModuleConfiguration->getName(), $inputAutomationModuleInterface);
        $self->{defaultListModelHelper}->add($inputAutomationModuleConfiguration->getName());
        my $helpSet = $inputAutomationModuleInterface->getHelpSet();
        if (!(($java::lang::Object::jloaded{'org::allbinary::logic::java::help::JavaHelpSetNotifier'} // java::lang::Object::jload('org::allbinary::logic::java::help::JavaHelpSetNotifier'))->isNotified($helpSet))) {
            my $helpSetEvent = 'javax::help::event::HelpSetEvent'->new($self, $helpSet, ($javax::help::event::HelpSetEvent::HELPSET_ADDED // java::lang::Object::jstatic('javax::help::event::HelpSetEvent', 'HELPSET_ADDED')));
            $self->{helpSetListenerInterface}->helpSetAdded($helpSetEvent);
        }
}


sub getListModel {
    my ($self) = @_;
        return $self->{defaultListModelHelper}->getListModel();
}


sub getInstance {
    my ($self, $moduleName) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $self->{logUtil}->putF("Getting Module: " . ($moduleName // 'null'), $self, $commonStrings->{GET_INSTANCE});
        my $inputAutomationModuleFactoryInterface = $self->{hashMap}->get($moduleName);
        if (!defined($inputAutomationModuleFactoryInterface)) {
            $self->{logUtil}->putF("Module: " . ($moduleName // 'null') . " was null", $self, $commonStrings->{GET_INSTANCE});
        }
        return $inputAutomationModuleFactoryInterface;
}

use java::lang::Object ();
# use java::util::Collection ();
use java::util::HashMap ();
use java::util::Iterator ();
# use javax::help::HelpSet ();
# use javax::help::event::HelpSetEvent ();
# use javax::help::event::HelpSetListener ();
# use javax::swing::ListModel ();
# lazy: use org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration ();
# lazy: use org::allbinary::input::automation::module::configuration::InputAutomationModuleConfigurations ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::java::help::JavaHelpSetNotifier ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::input::automation::module::DefaultListModelHelper ();

1;

