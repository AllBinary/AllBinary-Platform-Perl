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

package org::allbinary::input::automation::module::generic::GenericModuleFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::module::AbstractInputAutomationFactory';

tie our $NAME, 'java::lang::LazyStatic', sub { "Generic" . (($org::allbinary::input::automation::module::InputAutomationModuleData::MODULE_NAME_END // java::lang::Object::jstatic('org::allbinary::input::automation::module::InputAutomationModuleData', 'MODULE_NAME_END')) // 'null') };


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new($NAME, ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel'))->new());
        # super(...) made $self above
    return $self;
}


# throws Exception
sub getInstance {
    my ($self) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInstance');
        my $genericProfile = ($self->getConfigurationJPanel())->getSelectedGenericProfile();
        my $inputAutomationActionInterface = ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::GenericInputAutomationAction'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::GenericInputAutomationAction'))->new();
        return ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::GenericInputAutomationWorker'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::GenericInputAutomationWorker'))->new($inputAutomationActionInterface, $genericProfile, ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::constraints::NoMotionRectangleConstraints'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::constraints::NoMotionRectangleConstraints'))->new(), ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::constraints::NoImageComparatorConstraints'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::constraints::NoImageComparatorConstraints'))->new());
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::input::automation::module::AbstractInputAutomationFactory ();
# lazy: use org::allbinary::input::automation::module::InputAutomationActionInterface ();
use org::allbinary::input::automation::module::InputAutomationModuleData ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile ();
# lazy: use org::allbinary::input::automation::module::generic::constraints::NoImageComparatorConstraints ();
# lazy: use org::allbinary::input::automation::module::generic::constraints::NoMotionRectangleConstraints ();
# lazy: use org::allbinary::thread::RunnableInterface ();
# lazy: use org::allbinary::input::automation::module::generic::GenericInputAutomationAction ();
# lazy: use org::allbinary::input::automation::module::generic::GenericInputAutomationWorker ();

1;

