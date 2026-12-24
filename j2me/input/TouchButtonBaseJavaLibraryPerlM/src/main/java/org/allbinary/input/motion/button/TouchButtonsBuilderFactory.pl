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

package org::allbinary::input::motion::button::TouchButtonsBuilderFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $NO_TOUCH_BUTTON_BUILDER_FACTORY, 'java::lang::LazyStatic', sub { 'org::allbinary::input::motion::button::TouchButtonsBuilderFactory'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::NoButtonsTouchInputFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::NoButtonsTouchInputFactory'))->getInstance();
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::input::motion::button::NoButtonsTouchInputFactory ();

1;

