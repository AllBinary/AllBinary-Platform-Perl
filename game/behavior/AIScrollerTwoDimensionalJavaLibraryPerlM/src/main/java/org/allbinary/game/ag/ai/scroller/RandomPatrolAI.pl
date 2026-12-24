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

package org::allbinary::game::ag::ai::scroller::RandomPatrolAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ag::ai::scroller::BasePatrolAI';


sub _init_fields {
    my ($self) = @_;
    $self->{changedDirection} = 1;
}


sub new {
    my ($class, $hashtable, $ownerLayerInterface, $gameInput) = @_;
    @{$java::lang::Object::jpre{$class}}{'changedDirection'} = (0); my $self = $class->SUPER::new($hashtable, $ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
        $self->updateRandomDistance();
    return $self;
}


sub updateRandomDistance {
    my ($self) = @_;
    return $self->SUPER::updateRandomDistance(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateRandomDistance');
        $self->{currentDistance} = ($java::lang::Object::jloaded{'org::allbinary::game::rand::MyRandomFactory'} // java::lang::Object::jload('org::allbinary::game::rand::MyRandomFactory'))->getInstance()->getAbsoluteNextInt(int($self->{maxDistance} // java::lang::Object::jnpe()));
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
        $self->SUPER::update();
        $self->SUPER::processKeyAI($self->{keyDirection});
        if ($self->{changedDirection}) {
            $self->SUPER::processKeyAI(($javax::microedition::lcdui::Canvas::KEY_NUM1 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM1')));
            $self->updateRandomDistance();
            $self->{changedDirection} = 0;
        }
}


sub nextDirection {
    my ($self) = @_;
    return $self->SUPER::nextDirection(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextDirection');
        $self->SUPER::nextDirection();
        $self->{changedDirection} = 1;
}

use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::util::ABHashtable ();
use org::allbinary::game::ag::ai::scroller::BasePatrolAI ();

1;

