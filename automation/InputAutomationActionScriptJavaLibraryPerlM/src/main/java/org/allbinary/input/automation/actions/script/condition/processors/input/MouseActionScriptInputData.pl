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

package org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $NAME = "MOUSE_ACTION_INPUT_NAME";
our $BUTTONS = "MOUSE_ACTION_INPUT_BUTTONS";
our $MOVE = "MOUSE_ACTION_INPUT_MOVE";
our $MOVE_X = "MOUSE_ACTION_INPUT_MOVE_X";
our $MOVE_Y = "MOUSE_ACTION_INPUT_MOVE_Y";


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}

use java::lang::Object ();

1;

