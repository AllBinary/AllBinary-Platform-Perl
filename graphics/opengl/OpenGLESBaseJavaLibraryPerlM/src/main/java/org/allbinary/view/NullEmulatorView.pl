# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::view::NullEmulatorView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::view::EmulatorViewInterface';

tie our $NULL_EMULATOR_VIEW, 'java::lang::LazyStatic', sub { 'org::allbinary::view::NullEmulatorView'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub setMidlet {
    my ($self, $midlet) = @_;
}


sub onEmulatorInitComplete {
    my ($self, $midletActivity) = @_;
}


sub onSetDisplayable {
    my ($self, $displayable) = @_;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Displayable ();
# lazy: use javax::microedition::midlet::MIDlet ();
use org::allbinary::view::EmulatorViewInterface ();

1;

