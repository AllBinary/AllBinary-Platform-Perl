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

package org::allbinary::game::ag::ai::sequence::SequenceAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ag::ai::ArrayAI';

our $SEQUENCE_AI = "Sequence AI";

sub _init_fields {
    my ($self) = @_;
    $self->{index} = 0 unless exists $self->{index};
}


sub new {
    my ($class, $artificialIntelligenceInterfaceArray, $ownerLayerInterface, $gameInput) = @_;
    @{$java::lang::Object::jpre{$class}}{'index'} = (0); my $self = $class->SUPER::new($artificialIntelligenceInterfaceArray, $ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
        $self->getArtificialIntelligenceInterface()->[$self->{index}]->processAI($allBinaryLayerManager);
}


sub next {
    my ($self) = @_;
    return $self->SUPER::next(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::next');
        (++$self->{index} > 2147483647 && ($self->{index} = -2147483648));
        my $artificialIntelligenceInterface = $self->getSelectedArtificialIntelligenceInterface();
        if ($artificialIntelligenceInterface->getId() == ($org::allbinary::ai::ArtificialIntelligence::AI_ID // java::lang::Object::jstatic('org::allbinary::ai::ArtificialIntelligence', 'AI_ID'))) {
            my $artificialIntelligenceTransitionInterface = $artificialIntelligenceInterface;
            $artificialIntelligenceTransitionInterface->transition();
        }
}


sub getIndex {
    my ($self) = @_;
    return $self->SUPER::getIndex(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getIndex');
        return $self->{index};
}


sub setIndex {
    my ($self, $index) = @_;
    return $self->SUPER::setIndex(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setIndex');
        $self->{index} = $index;
}


sub getSelectedArtificialIntelligenceInterface {
    my ($self) = @_;
    return $self->SUPER::getSelectedArtificialIntelligenceInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSelectedArtificialIntelligenceInterface');
        return $self->getArtificialIntelligenceInterface()->[$self->{index}];
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
        return $org::allbinary::game::ag::ai::sequence::SequenceAI::SEQUENCE_AI;
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->SUPER::toString());
        $stringBuffer->append(" Selected AI: ");
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($self->getSelectedArtificialIntelligenceInterface()));
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use org::allbinary::ai::ArtificialIntelligence ();
# lazy: use org::allbinary::ai::ArtificialIntelligenceInterface ();
# lazy: use org::allbinary::ai::ArtificialIntelligenceTransitionInterface ();
use org::allbinary::game::ag::ai::ArrayAI ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

