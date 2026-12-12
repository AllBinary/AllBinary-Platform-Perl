# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::game::displayable::canvas::InGameMenuBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::displayable::canvas::BaseMenuBehavior';

tie our $instanceC, 'java::lang::LazyStatic', sub { 'org::allbinary::game::displayable::canvas::InGameMenuBehavior'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::displayable::canvas::InGameMenuBehavior::instanceC;
}


# throws Exception
sub onDisplayChangeEvent {
    my ($self, $allBinaryGameCanvas, $displayChangeEvent) = @_;
    return $self->SUPER::onDisplayChangeEvent(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::displayable::event::DisplayChangeEvent'))) && __PACKAGE__->can('SUPER::onDisplayChangeEvent');
        $allBinaryGameCanvas->updateMenuFromEvent($displayChangeEvent);
}


sub initSpecialPaint {
    my ($self, $allBinaryGameCanvas) = @_;
    return $self->SUPER::initSpecialPaint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initSpecialPaint');
        $allBinaryGameCanvas->setNonBotPaintableP(($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::GameCanvasNonBotPaintable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::GameCanvasNonBotPaintable'))->new($allBinaryGameCanvas));
}


# throws Exception
sub initMenu {
    my ($self, $allBinaryGameCanvas) = @_;
    return $self->SUPER::initMenu(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initMenu');
        $allBinaryGameCanvas->initMenu2();
}


# throws Exception
sub updateMenu {
    my ($self, $allBinaryGameCanvas) = @_;
    return $self->SUPER::updateMenu(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMenu');
        $allBinaryGameCanvas->initMenu2();
}


# throws Exception
sub popupMenu {
    my ($self, $allBinaryGameCanvas) = @_;
    return $self->SUPER::popupMenu(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::popupMenu');
        $allBinaryGameCanvas->popupMenu2();
}


sub closeMenu {
    my ($self, $allBinaryGameCanvas) = @_;
    return $self->SUPER::closeMenu(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::closeMenu');
        $allBinaryGameCanvas->closeMenu2();
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEvent ();
use org::allbinary::game::displayable::canvas::BaseMenuBehavior ();
# lazy: use org::allbinary::game::displayable::canvas::GameCanvasNonBotPaintable ();

1;

