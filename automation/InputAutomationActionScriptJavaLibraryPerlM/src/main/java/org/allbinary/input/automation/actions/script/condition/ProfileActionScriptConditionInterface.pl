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
package org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface','org::allbinary::input::automation::actions::script::condition::CustomTreeNodeInterface','org::allbinary::input::automation::actions::script::ProfileActionScriptItemInterface';



sub addProcessor {
    my ($self, $profileActionProcessorInterface) = @_;
    return $self->SUPER::addProcessor(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface'))) && __PACKAGE__->can('SUPER::addProcessor');
    die "abstract method addProcessor";
}


sub removeProcessor {
    my ($self, $profileActionProcessorInterface) = @_;
    return $self->SUPER::removeProcessor(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface'))) && __PACKAGE__->can('SUPER::removeProcessor');
    die "abstract method removeProcessor";
}


# throws Exception
sub shouldProcess {
    my ($self, $frame) = @_;
    return $self->SUPER::shouldProcess(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::shouldProcess');
    die "abstract method shouldProcess";
}

use org::allbinary::input::automation::actions::script::ProfileActionScriptItemInterface ();
use org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface ();
# lazy: use org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface ();
use org::allbinary::input::automation::actions::script::condition::CustomTreeNodeInterface ();

1;

