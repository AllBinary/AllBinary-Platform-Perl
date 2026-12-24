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

package org::allbinary::game::ag::ai::sequence::NumberLayersSequenceAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ag::ai::sequence::SequenceAI';


sub _init_fields {
    my ($self) = @_;
    $self->{numberOfLayersLeft} = 0 unless exists $self->{numberOfLayersLeft};
}


sub new {
    my ($class, $numberOfEnemiesLeft, $artificialIntelligenceInterface, $ownerLayerInterface, $gameInput) = @_;
    @{$java::lang::Object::jpre{$class}}{'numberOfLayersLeft'} = (0); my $self = $class->SUPER::new($artificialIntelligenceInterface, $ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
        $self->{numberOfLayersLeft} = $numberOfEnemiesLeft;
    return $self;
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
        if ($self->getIndex() == 0) {
            if ($allBinaryLayerManager->getSize() < $self->{numberOfLayersLeft}) {
                $self->setIndex(1);
            }
        }
        $self->SUPER::processAI($allBinaryLayerManager);
}

use java::lang::Object ();
# lazy: use org::allbinary::ai::ArtificialIntelligenceInterface ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
use org::allbinary::game::ag::ai::sequence::SequenceAI ();

1;

