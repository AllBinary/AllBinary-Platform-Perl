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
package org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface';



sub setInputRobotInterface {
    my ($self, $inputRobotInterface) = @_;
    return $self->SUPER::setInputRobotInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::automation::robot::InputRobotInterface'))) && __PACKAGE__->can('SUPER::setInputRobotInterface');
    die "abstract method setInputRobotInterface";
}


sub getInputRobotInterface {
    my ($self) = @_;
    return $self->SUPER::getInputRobotInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInputRobotInterface');
    die "abstract method getInputRobotInterface";
}


sub getTime {
    my ($self) = @_;
    return $self->SUPER::getTime(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTime');
    die "abstract method getTime";
}


sub setTime {
    my ($self, $time) = @_;
    return $self->SUPER::setTime(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTime');
    die "abstract method setTime";
}

use org::allbinary::input::automation::actions::script::condition::processors::ProfileActionScriptProcessorInterface ();
# lazy: use org::allbinary::input::automation::robot::InputRobotInterface ();

1;

