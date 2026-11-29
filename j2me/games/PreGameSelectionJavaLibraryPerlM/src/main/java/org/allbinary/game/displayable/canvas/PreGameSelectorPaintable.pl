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

package org::allbinary::game::displayable::canvas::PreGameSelectorPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::paint::InitUpdatePaintable';


sub _init_fields {
    my ($self) = @_;
    $self->{title} = undef unless exists $self->{title};
    $self->{canvasDrawLineString} = undef unless exists $self->{canvasDrawLineString};
    $self->{preGameScrollSelectionForm} = undef unless exists $self->{preGameScrollSelectionForm};
}


sub new {
    my ($class, $title, $preGameScrollSelectionForm) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{title} = $title;
        my $displayInfo = 'org::allbinary::graphics::displayable::DisplayInfoSingleton'->getInstance();
        $self->{canvasDrawLineString} = 'org::allbinary::graphics::draw::CanvasDrawLineString'->new($displayInfo->getLastHalfWidth(), 0);
        $self->{preGameScrollSelectionForm} = $preGameScrollSelectionForm;
    return $self;
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        my $displayInfo = 'org::allbinary::graphics::displayable::DisplayInfoSingleton'->getInstance();
        $self->{canvasDrawLineString} = 'org::allbinary::graphics::draw::CanvasDrawLineString'->new($displayInfo->getLastHalfWidth(), 0);
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $graphics->setColor(int('org::allbinary::graphics::color::BasicColorFactory'->getInstance()->{WHITE}));
        $self->{canvasDrawLineString}->paint($graphics, $self->{title}, 0);
        $self->getPreGameSelectionForm()->paint($graphics);
}


sub getPreGameSelectionForm {
    my ($self) = @_;
    return $self->SUPER::getPreGameSelectionForm(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPreGameSelectionForm');
        return $self->{preGameScrollSelectionForm};
}

use java::lang::Object ();
use javax::microedition::lcdui::Graphics ();
use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
use org::allbinary::graphics::draw::CanvasDrawLineString ();
use org::allbinary::graphics::paint::InitUpdatePaintable ();

1;

