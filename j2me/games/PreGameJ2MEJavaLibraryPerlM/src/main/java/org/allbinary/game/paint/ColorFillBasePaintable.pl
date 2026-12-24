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

package org::allbinary::game::paint::ColorFillBasePaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::paint::Paintable','org::allbinary::graphics::color::ColorCompositeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{basicColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE};
    $self->{colorP} = 0 unless exists $self->{colorP};
}


sub new {
    my ($class, $basicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'colorP'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->setBasicColorP($basicColor);
    return $self;
}


sub setBasicColorP {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBasicColorP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBasicColorP');
        $self->{basicColor} = $basicColor;
        $self->setColor(int($self->getBasicColorP() // java::lang::Object::jnpe()));
}


sub getBasicColorP {
    my ($self) = @_;
    return $self->SUPER::getBasicColorP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBasicColorP');
        return $self->{basicColor};
}


sub getColor {
    my ($self) = @_;
    return $self->SUPER::getColor(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getColor');
        return $self->{colorP};
}


sub setColor {
    my ($self, $color) = @_;
    return $self->SUPER::setColor(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setColor');
        $self->{colorP} = $color;
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::graphics::color::ColorCompositeInterface ();
use org::allbinary::graphics::paint::Paintable ();

1;

