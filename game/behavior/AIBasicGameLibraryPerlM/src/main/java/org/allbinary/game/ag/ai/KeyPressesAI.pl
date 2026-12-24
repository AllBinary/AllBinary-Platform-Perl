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

package org::allbinary::game::ag::ai::KeyPressesAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ai::BasicAI';


sub _init_fields {
    my ($self) = @_;
    $self->{on} = 1;
    $self->{keys} = undef unless exists $self->{keys};
}


sub new {
    my ($class, $hashtable, $ownerLayerInterface, $gameInput) = @_;
    @{$java::lang::Object::jpre{$class}}{'on'} = (0); my $self = $class->SUPER::new($ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
        $self->{keys} = [(undef) x ($hashtable->size())];
        my $objectArray = ($java::lang::Object::jloaded{'org::allbinary::util::HashtableUtil'} // java::lang::Object::jload('org::allbinary::util::HashtableUtil'))->getInstance()->getKeysAsArray($hashtable);
        my $size = scalar(@{$objectArray});
        for (my $index = 0; $index < $size; $index++) {
            do { my $ja = $self->{keys}; my $ji = $index; $ja->[$ji] = $hashtable->get($objectArray->[$index]) };
        }
    return $self;
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
        if ($self->{on}) {
            for (my $index = 0; $index < scalar(@{$self->{keys}}); $index++) {
                $self->SUPER::processKeyAI(int($self->{keys}->[$index] // java::lang::Object::jnpe()));
            }
        }
}


# throws Exception
sub toggle {
    my ($self) = @_;
    return $self->SUPER::toggle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toggle');
        if ($self->isOn()) {
            $self->setOn(0);
        } else {
            $self->setOn(1);
        }
}


# throws Exception
sub disable {
    my ($self) = @_;
    return $self->SUPER::disable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::disable');
        $self->setOn(0);
}


# throws Exception
sub enable {
    my ($self) = @_;
    return $self->SUPER::enable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::enable');
        $self->setOn(1);
}


sub setOn {
    my ($self, $on) = @_;
    return $self->SUPER::setOn(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setOn');
        $self->{on} = $on;
}


sub isOn {
    my ($self) = @_;
    return $self->SUPER::isOn(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isOn');
        return $self->{on};
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::util::HashtableUtil ();
use org::allbinary::game::ai::BasicAI ();
# lazy: use org::allbinary::util::ABHashtable ();

1;

