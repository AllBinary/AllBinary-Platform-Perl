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

package org::allbinary::game::paint::MainGameDemoStatePaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::paint::Paintable';


sub _init_fields {
    my ($self) = @_;
    $self->{ownershipPaintableInterface} = undef unless exists $self->{ownershipPaintableInterface};
    $self->{menuPaintableInterface} = undef unless exists $self->{menuPaintableInterface};
}


sub new {
    my ($class, $ownershipPaintableInterface, $menuPaintableInterface) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{ownershipPaintableInterface} = $ownershipPaintableInterface;
        $self->{menuPaintableInterface} = $menuPaintableInterface;
    return $self;
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{menuPaintableInterface}->paint($graphics);
        $self->{ownershipPaintableInterface}->paint($graphics);
}


sub getOwnershipPaintableInterface {
    my ($self) = @_;
    return $self->SUPER::getOwnershipPaintableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getOwnershipPaintableInterface');
        return $self->{ownershipPaintableInterface};
}


sub getMenuPaintableInterface {
    my ($self) = @_;
    return $self->SUPER::getMenuPaintableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMenuPaintableInterface');
        return $self->{menuPaintableInterface};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::graphics::paint::Paintable ();

1;

