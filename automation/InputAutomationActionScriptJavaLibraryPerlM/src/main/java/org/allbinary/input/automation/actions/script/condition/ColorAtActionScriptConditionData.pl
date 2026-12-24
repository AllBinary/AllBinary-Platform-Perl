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

package org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $NAME = "COLOR_AT_ACTION_CONDITION_NAME";
our $LOCATION_X = "COLOR_AT_ACTION_CONDITION_LOCATION_X";
our $LOCATION_Y = "COLOR_AT_ACTION_CONDITION_LOCATION_Y";
our $MIN_RED = "COLOR_AT_ACTION_CONDITION_MIN_RED";
our $MAX_RED = "COLOR_AT_ACTION_CONDITION_MAX_RED";
our $MIN_GREEN = "COLOR_AT_ACTION_CONDITION_MIN_GREEN";
our $MAX_GREEN = "COLOR_AT_ACTION_CONDITION_MAX_GREEN";
our $MIN_BLUE = "COLOR_AT_ACTION_CONDITION_MIN_BLUE";
our $MAX_BLUE = "COLOR_AT_ACTION_CONDITION_MAX_BLUE";


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}

use java::lang::Object ();

1;

