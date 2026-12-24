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

package org::allbinary::game::combat::destroy::event::DestroyEventFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::util::event::AllBinaryEventObjectFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{combatGameCanvas} = undef unless exists $self->{combatGameCanvas};
}


sub new {
    my ($class, $combatGameCanvas) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{combatGameCanvas} = $combatGameCanvas;
    return $self;
}


sub getInstance {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::combat::destroy::event::DestroyedEvent'} // java::lang::Object::jload('org::allbinary::game::combat::destroy::event::DestroyedEvent'))->new($self->{combatGameCanvas});
}

use java::lang::Object ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::logic::util::event::AllBinaryEventObjectFactoryInterface ();
# lazy: use org::allbinary::game::combat::destroy::event::DestroyedEvent ();

1;

