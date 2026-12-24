#
# AllBinary Open License Version 1
# Copyright (c) 2022 AllBinary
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

package org::allbinary::graphics::displayable::screen::AboutCommandProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::displayable::screen::AboutCommandProcessor'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::displayable::screen::AboutCommandProcessor::instance;
}


sub process {
    my ($self, $midletCommandListener, $command, $canvas) = @_;
        $midletCommandListener->commandAction($command, $canvas);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Canvas ();
# lazy: use javax::microedition::lcdui::Command ();
# lazy: use javax::microedition::lcdui::CommandListener ();

1;

