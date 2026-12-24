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

package org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $NAME = "IMAGE_ACTION_OUTPUT_NAME";
our $SAVE = "SAVE_IMAGE_ACTION_OUTPUT_NAME";
our $DISPLAY = "DISPLAY_IMAGE_ACTION_OUTPUT_NAME";
our $TYPE = "TYPE_IMAGE_ACTION_OUTPUT_NAME";
our $TYPES = "TYPES_IMAGE_ACTION_OUTPUT_NAME";


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}

use java::lang::Object ();

1;

