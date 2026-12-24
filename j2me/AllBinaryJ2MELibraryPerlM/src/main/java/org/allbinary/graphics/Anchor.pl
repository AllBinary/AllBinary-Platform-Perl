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

package org::allbinary::graphics::Anchor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $TOP_LEFT, 'java::lang::LazyStatic', sub { ((((($javax::microedition::lcdui::Graphics::TOP // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'TOP')) & ($javax::microedition::lcdui::Graphics::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'LEFT'))) & 4294967295) ^ 2147483648) - 2147483648) };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Graphics ();

1;

