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

package org::allbinary::game::input::NoPlayerGameInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::PlayerGameInput';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::game::input::NoPlayerGameInput'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::input::NoPlayerGameInput::SINGLETON;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new(), -1);
        # super(...) made $self above
    return $self;
}


sub onDownGameKeyEvent {
    my ($self, $gameKeyEvent) = @_;
    return $self->SUPER::onDownGameKeyEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::onDownGameKeyEvent');
}


sub onUpGameKeyEvent {
    my ($self, $gameKeyEvent) = @_;
    return $self->SUPER::onUpGameKeyEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::onUpGameKeyEvent');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::game::input::PlayerGameInput ();

1;

