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

package org::allbinary::game::paint::BasicGameDemoPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::paint::StatePaintable';


sub _init_fields {
    my ($self) = @_;
    $self->{mainDemoStatePaintable} = undef unless exists $self->{mainDemoStatePaintable};
    $self->{ownershipPaintable} = undef unless exists $self->{ownershipPaintable};
    $self->{helpPaintableInterface} = undef unless exists $self->{helpPaintableInterface};
    $self->{currentStatePaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
}


sub new {
    my ($class, $mainDemoStatePaintable, $ownershipPaintable, $helpPaintableInterface) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{mainDemoStatePaintable} = $mainDemoStatePaintable;
        $self->setCurrentStatePaintable(($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance());
        $self->{ownershipPaintable} = $ownershipPaintable;
        $self->{helpPaintableInterface} = $helpPaintableInterface;
    return $self;
}


sub setState {
    my ($self, $state) = @_;
    return $self->SUPER::setState(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setState');
        if ($state == 0) {
            $self->setCurrentStatePaintable($self->getMainDemoStatePaintable());
        } elsif ($state == 1) {
            $self->setCurrentStatePaintable($self->{helpPaintableInterface});
        } else {
            $self->setCurrentStatePaintable($self->{ownershipPaintable});
        }
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->getCurrentStatePaintable()->paint($graphics);
}


sub getHelpPaintableInterface {
    my ($self) = @_;
    return $self->SUPER::getHelpPaintableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHelpPaintableInterface');
        return $self->{helpPaintableInterface};
}


sub setCurrentStatePaintable {
    my ($self, $currentStatePaintable) = @_;
    return $self->SUPER::setCurrentStatePaintable(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::paint::Paintable'))) && __PACKAGE__->can('SUPER::setCurrentStatePaintable');
        $self->{currentStatePaintable} = $currentStatePaintable;
}


sub getCurrentStatePaintable {
    my ($self) = @_;
    return $self->SUPER::getCurrentStatePaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentStatePaintable');
        return $self->{currentStatePaintable};
}


sub getMainDemoStatePaintable {
    my ($self) = @_;
    return $self->SUPER::getMainDemoStatePaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMainDemoStatePaintable');
        return $self->{mainDemoStatePaintable};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::paint::NullPaintable ();
# lazy: use org::allbinary::graphics::paint::Paintable ();
use org::allbinary::graphics::paint::StatePaintable ();

1;

