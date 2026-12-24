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

package org::allbinary::graphics::paint::ProcessPaintableSingletonFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::ProcessPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::ProcessPaintable'))->new() };


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::paint::ProcessPaintableSingletonFactory::SINGLETON;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::paint::ProcessPaintable ();

1;

