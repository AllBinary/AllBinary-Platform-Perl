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

package org::allbinary::game::layer::RTSLayerCompositePaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::paint::Paintable';


sub _init_fields {
    my ($self) = @_;
    $self->{upgradeCost} = 'org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING};
    $self->{downGradeCost} = 'org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING};
    $self->{UPGRADE} = "Up: \$";
    $self->{DOWNGRADE} = "Down: \$-";
    $self->{upgradableRTSLayerHudPaintable} = undef unless exists $self->{upgradableRTSLayerHudPaintable};
}


sub new {
    my ($class, $upgradableRTSLayerHudPaintable) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{upgradableRTSLayerHudPaintable} = $upgradableRTSLayerHudPaintable;
    return $self;
}


sub update {
    my ($self, $rtsLayer) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::update');
        if ($rtsLayer->isUpgradeable()) {
            $self->setUpgradeCost(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append($self->{UPGRADE})->appendint(int($rtsLayer->getUpgradeCost()))));
        } else {
            $self->setUpgradeCost('org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING});
        }
        if ($rtsLayer->isDowngradeable()) {
            $self->setDownGradeCost(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append($self->{DOWNGRADE})->appendint(int($rtsLayer->getDowngradeCost()))));
        } else {
            $self->setDownGradeCost('org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING});
        }
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $graphics->drawString($self->getDownGradeCost(), $self->{upgradableRTSLayerHudPaintable}->{textX}, $self->{upgradableRTSLayerHudPaintable}->{costY1}, 0);
        $graphics->drawString($self->getUpgradeCost(), $self->{upgradableRTSLayerHudPaintable}->{textX}, $self->{upgradableRTSLayerHudPaintable}->{costY}, 0);
}


sub setUpgradeCost {
    my ($self, $upgradeCost) = @_;
    return $self->SUPER::setUpgradeCost(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setUpgradeCost');
        $self->{upgradeCost} = $upgradeCost;
}


sub getUpgradeCost {
    my ($self) = @_;
    return $self->SUPER::getUpgradeCost(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getUpgradeCost');
        return $self->{upgradeCost};
}


sub setDownGradeCost {
    my ($self, $downGradeCost) = @_;
    return $self->SUPER::setDownGradeCost(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDownGradeCost');
        $self->{downGradeCost} = $downGradeCost;
}


sub getDownGradeCost {
    my ($self) = @_;
    return $self->SUPER::getDownGradeCost(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDownGradeCost');
        return $self->{downGradeCost};
}

use java::lang::Object ();
use javax::microedition::lcdui::Graphics ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::graphics::paint::Paintable ();
use org::allbinary::logic::string::StringMaker ();

1;

