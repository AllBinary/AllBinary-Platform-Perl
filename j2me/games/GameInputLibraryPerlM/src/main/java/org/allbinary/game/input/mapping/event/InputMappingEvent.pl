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

package org::allbinary::game::input::mapping::event::InputMappingEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::AllBinaryEventObject';


sub _init_fields {
    my ($self) = @_;
    $self->{inputToGameKeyMapping} = ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::InputToGameKeyMapping'} // java::lang::Object::jload('org::allbinary::game::input::mapping::InputToGameKeyMapping'))->getNullInstance();
}


sub new {
    my ($class, $anyType) = @_;
    my $self = $class->SUPER::new($anyType);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub setInputToGameKeyMapping {
    my ($self, $inputToGameKeyMapping) = @_;
    return $self->SUPER::setInputToGameKeyMapping(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::mapping::InputToGameKeyMapping'))) && __PACKAGE__->can('SUPER::setInputToGameKeyMapping');
        $self->{inputToGameKeyMapping} = $inputToGameKeyMapping;
}


sub getInputToGameKeyMapping {
    my ($self) = @_;
    return $self->SUPER::getInputToGameKeyMapping(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInputToGameKeyMapping');
        return $self->{inputToGameKeyMapping};
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::mapping::InputToGameKeyMapping ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();

1;

