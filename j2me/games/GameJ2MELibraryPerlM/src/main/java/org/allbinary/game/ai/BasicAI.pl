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

package org::allbinary::game::ai::BasicAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::ai::ArtificialIntelligence','org::allbinary::game::input::GameKeyEventSourceInterface';

tie our $AI_VISITOR, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(2) };
tie our $ID, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(1) };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{gameKeyEventFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance();
    $self->{ownerLayerInterface} = undef unless exists $self->{ownerLayerInterface};
    $self->{gameInput} = undef unless exists $self->{gameInput};
    $self->{lastKey} = -1;
}


sub new {
    my ($class, $ownerLayerInterface, $gameInput) = @_;
    @{$java::lang::Object::jpre{$class}}{'lastKey'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{ownerLayerInterface} = $ownerLayerInterface;
        $self->{gameInput} = $gameInput;
    return $self;
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


# throws Exception
sub processKeyAI {
    my ($self, $key) = @_;
    return $self->SUPER::processKeyAI(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::processKeyAI');
        if ($key != -1) {
            $self->{gameInput}->add($self->{gameKeyEventFactory}->getInstanceForKey($self, $key));
        }
}


sub setLastKey {
    my ($self, $lastKey) = @_;
    return $self->SUPER::setLastKey(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setLastKey');
        $self->{lastKey} = $lastKey;
}


sub getLastKey {
    my ($self) = @_;
    return $self->SUPER::getLastKey(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLastKey');
        return $self->{lastKey};
}


sub getOwnerLayerInterface {
    my ($self) = @_;
    return $self->SUPER::getOwnerLayerInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getOwnerLayerInterface');
        return $self->{ownerLayerInterface};
}


sub getGameInput {
    my ($self) = @_;
    return $self->SUPER::getGameInput(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGameInput');
        return $self->{gameInput};
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
        return ref($self);
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE});
        $stringBuffer->append($self->getName());
        $stringBuffer->append(" LastKey: ");
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::CanvasUtil'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::CanvasUtil'))->getKeyName($self->getLastKey()));
        return java::lang::Object::jstring($stringBuffer);
}


sub getSourceId {
    my ($self) = @_;
    return $self->SUPER::getSourceId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSourceId');
        return 1;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::ai::ArtificialIntelligence ();
# lazy: use org::allbinary::game::displayable::canvas::CanvasUtil ();
# lazy: use org::allbinary::game::input::GameInput ();
use org::allbinary::game::input::GameKeyEventSourceInterface ();
# lazy: use org::allbinary::game::input::event::GameKeyEventFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

