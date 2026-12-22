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

package org::allbinary::game::layer::UpgradableWideRTSLayerPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::RTSLayerCompositePaintable';


sub _init_fields {
    my ($self) = @_;
    $self->{cost} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub new {
    my ($class, $upgradableRTSLayerHudPaintable) = @_;
    my $self = $class->SUPER::new($upgradableRTSLayerHudPaintable);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub update {
    my ($self, $rtsLayer) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::update');
        $self->SUPER::update($rtsLayer);
        $self->setCost(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->getUpgradeCost())->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE})->append($self->getDownGradeCost())));
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $graphics->drawString($self->getCost(), $self->{upgradableRTSLayerHudPaintable}->{textX}, $self->{upgradableRTSLayerHudPaintable}->{costY}, 0);
}


sub setCost {
    my ($self, $cost) = @_;
    return $self->SUPER::setCost(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCost');
        $self->{cost} = $cost;
}


sub getCost {
    my ($self) = @_;
    return $self->SUPER::getCost(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCost');
        return $self->{cost};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::game::layer::RTSLayerCompositePaintable ();

1;

