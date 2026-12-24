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

package org::allbinary::graphics::displayable::screen::ScreenRepaintProcessorFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::displayable::screen::ScreenRepaintProcessorFactory'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::displayable::screen::ScreenRepaintProcessorFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub create {
    my ($self, $displayable) = @_;
        if (!(($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isJ2ME())) {
            return ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::screen::ScreenRepaintProcessor'} // java::lang::Object::jload('org::allbinary::graphics::displayable::screen::ScreenRepaintProcessor'))->new($displayable);
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::canvas::Processor'} // java::lang::Object::jload('org::allbinary::canvas::Processor'))->getInstance();
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Displayable ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::canvas::Processor ();
# lazy: use org::allbinary::graphics::displayable::screen::ScreenRepaintProcessor ();

1;

