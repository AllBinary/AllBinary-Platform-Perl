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

package org::allbinary::game::combat::destroy::event::DestroyedEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::AllBinaryEventObject';


sub _init_fields {
    my ($self) = @_;
    $self->{allBinaryGameCanvas} = ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::NullGameCanvas'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::NullGameCanvas'))->getInstance();
    $self->{allBinaryLayerInterface} = ($org::allbinary::layer::AllBinaryLayer::NULL_ALLBINARY_LAYER // java::lang::Object::jstatic('org::allbinary::layer::AllBinaryLayer', 'NULL_ALLBINARY_LAYER'));
}


sub new {
    my ($class, $combatGameCanvas) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::game::combat::destroy::event::DestroyedEventHandler'} // java::lang::Object::jload('org::allbinary::game::combat::destroy::event::DestroyedEventHandler'))->getInstance());
    _init_fields($self);
        # super(...) made $self above
        $self->setAllBinaryGameCanvas($combatGameCanvas);
    return $self;
}


sub getAllBinaryGameCanvas {
    my ($self) = @_;
    return $self->SUPER::getAllBinaryGameCanvas(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAllBinaryGameCanvas');
        return $self->{allBinaryGameCanvas};
}


sub getLayerInterface {
    my ($self) = @_;
    return $self->SUPER::getLayerInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLayerInterface');
        return $self->{allBinaryLayerInterface};
}


sub setAllBinaryGameCanvas {
    my ($self, $allBinaryGameCanvas) = @_;
    return $self->SUPER::setAllBinaryGameCanvas(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::displayable::canvas::AllBinaryGameCanvas'))) && __PACKAGE__->can('SUPER::setAllBinaryGameCanvas');
        $self->{allBinaryGameCanvas} = $allBinaryGameCanvas;
}


sub setLayerInterfaceForCircularStaticPool {
    my ($self, $allBinaryLayerInterface) = @_;
    return $self->SUPER::setLayerInterfaceForCircularStaticPool(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::setLayerInterfaceForCircularStaticPool');
        $self->{allBinaryLayerInterface} = $allBinaryLayerInterface;
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("DestroyedEvent: \n");
        $stringBuffer->append("AllBinaryLayerInterface: ");
        $stringBuffer->append(java::lang::Object::jstring($self->{allBinaryLayerInterface}));
        $stringBuffer->append("\nAllBinaryGameCanvas: ");
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($self->getAllBinaryGameCanvas()));
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
# lazy: use org::allbinary::game::displayable::canvas::NullGameCanvas ();
use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::game::combat::destroy::event::DestroyedEventHandler ();

1;

