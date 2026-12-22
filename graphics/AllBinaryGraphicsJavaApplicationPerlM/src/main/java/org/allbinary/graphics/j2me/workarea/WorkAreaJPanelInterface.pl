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

# Java interface
package org::allbinary::graphics::j2me::workarea::WorkAreaJPanelInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';



sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
    die "abstract method getName";
}


sub deselect {
    my ($self) = @_;
    return $self->SUPER::deselect(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::deselect');
    die "abstract method deselect";
}


sub select {
    my ($self) = @_;
    return $self->SUPER::select(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::select');
    die "abstract method select";
}


sub changeZoom {
    my ($self, $factor) = @_;
    return $self->SUPER::changeZoom(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::changeZoom');
    die "abstract method changeZoom";
}


sub explodeAll {
    my ($self) = @_;
    return $self->SUPER::explodeAll(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::explodeAll');
    die "abstract method explodeAll";
}


# throws Exception
sub autoRotate {
    my ($self, $increments, $totalAngle) = @_;
    return $self->SUPER::autoRotate(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::autoRotate');
    die "abstract method autoRotate";
}


# throws Exception
sub autoExplode {
    my ($self, $numberOfFrames, $explodeType) = @_;
    return $self->SUPER::autoExplode(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::autoExplode');
    die "abstract method autoExplode";
}


# throws Exception
sub autoMirror {
    my ($self) = @_;
    return $self->SUPER::autoMirror(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::autoMirror');
    die "abstract method autoMirror";
}


sub play {
    my ($self) = @_;
    return $self->SUPER::play(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::play');
    die "abstract method play";
}


sub stop {
    my ($self) = @_;
    return $self->SUPER::stop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::stop');
    die "abstract method stop";
}


sub isPlaying {
    my ($self) = @_;
    return $self->SUPER::isPlaying(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isPlaying');
    die "abstract method isPlaying";
}


# throws Exception
sub toDocument {
    my ($self) = @_;
    return $self->SUPER::toDocument(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toDocument');
    die "abstract method toDocument";
}

# lazy: use org::w3c::dom::Document ();
# use java::awt::event::KeyListener ();

1;

