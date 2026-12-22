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

# Java interface
package bundle::input::automation::module::InputAutomationModuleServiceInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::osgi::OSGIServiceInterface';



sub getInputAutomationModuleInterfaceArray {
    my ($self) = @_;
    return $self->SUPER::getInputAutomationModuleInterfaceArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInputAutomationModuleInterfaceArray');
    die "abstract method getInputAutomationModuleInterfaceArray";
}

# lazy: use org::allbinary::input::automation::module::InputAutomationModuleFactoryInterface ();
use org::allbinary::osgi::OSGIServiceInterface ();

1;

