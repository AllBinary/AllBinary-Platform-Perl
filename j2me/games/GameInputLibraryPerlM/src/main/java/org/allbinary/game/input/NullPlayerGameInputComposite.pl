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

package org::allbinary::game::input::NullPlayerGameInputComposite;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::input::PlayerGameInputCompositeInterface';

tie our $NULL_PLAYER_GAME_INPUT_COMPOSITE, 'java::lang::LazyStatic', sub { 'org::allbinary::game::input::NullPlayerGameInputComposite'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getName {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


# throws Exception
sub processInput {
    my ($self, $layerManager) = @_;
}


sub initInputProcessors {
    my ($self) = @_;
}


sub getPlayerGameInput {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::input::NoPlayerGameInput'} // java::lang::Object::jload('org::allbinary::game::input::NoPlayerGameInput'))->getInstance();
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::game::input::PlayerGameInputCompositeInterface ();
# lazy: use org::allbinary::game::input::NoPlayerGameInput ();

1;

