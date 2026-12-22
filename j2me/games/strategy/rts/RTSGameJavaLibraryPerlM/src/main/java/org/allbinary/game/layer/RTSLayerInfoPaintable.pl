# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

package org::allbinary::game::layer::RTSLayerInfoPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::paint::InitUpdatePaintable';


sub _init_fields {
    my ($self) = @_;
    $self->{initUpdatePaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullInitUpdatePaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullInitUpdatePaintable'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        $self->{initUpdatePaintable}->update();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{initUpdatePaintable}->paint($graphics);
}


sub updateRTSLayerInfoInit {
    my ($self, $hudPaintable) = @_;
    return $self->SUPER::updateRTSLayerInfoInit(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::paint::InitUpdatePaintable'))) && __PACKAGE__->can('SUPER::updateRTSLayerInfoInit');
        $self->{initUpdatePaintable} = $hudPaintable;
}


sub updateRTSLayerInfoSelection {
    my ($self, $hudPaintable) = @_;
    return $self->SUPER::updateRTSLayerInfoSelection(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateRTSLayerInfoSelection');
        $hudPaintable->updateSelectionInfo();
        $self->{initUpdatePaintable} = $hudPaintable;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::graphics::paint::InitUpdatePaintable ();
# lazy: use org::allbinary::graphics::paint::NullInitUpdatePaintable ();

1;

