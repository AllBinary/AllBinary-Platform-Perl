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

package org::allbinary::game::displayable::canvas::NullAllBinaryGameCanvas;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface';

tie our $NULL_ALLBINARY_GAME_CANVAS, 'java::lang::LazyStatic', sub { 'org::allbinary::game::displayable::canvas::NullAllBinaryGameCanvas'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getLayerManager {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub addCommand {
    my ($self, $cmd) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getHeight {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getWidth {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub removeCommand {
    my ($self, $cmd) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub setCommandListener {
    my ($self, $l) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Command ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
use org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface ();

1;

