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

package org::allbinary::game::layer::UpgradableRTSLayerHudPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::SelectionHudPaintable';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::UpgradableRTSLayerHudPaintable'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{PERCENT} = "%";
    $self->{rtsLayer} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance();
    $self->{costY} = 0 unless exists $self->{costY};
    $self->{costY1} = 0 unless exists $self->{costY1};
    $self->{percentCompleteX2} = 0 unless exists $self->{percentCompleteX2};
    $self->{rtsLayerCompositePaintableLateInit} = undef unless exists $self->{rtsLayerCompositePaintableLateInit};
    $self->{charHeight} = 0 unless exists $self->{charHeight};
    $self->{charWidth} = 0 unless exists $self->{charWidth};
    $self->{percentComplete} = 0 unless exists $self->{percentComplete};
    $self->{percentCompleteX} = 0 unless exists $self->{percentCompleteX};
    $self->{percentCompleteArray} = ($java::lang::Object::jloaded{'org::allbinary::logic::java::character::CharArrayFactory'} // java::lang::Object::jload('org::allbinary::logic::java::character::CharArrayFactory'))->getInstance()->getZeroCharArray();
    $self->{currentTotalDigits} = 0 unless exists $self->{currentTotalDigits};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::UpgradableRTSLayerHudPaintable::instance;
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'costY', 'costY1', 'percentCompleteX2', 'charHeight', 'charWidth', 'percentComplete', 'percentCompleteX', 'currentTotalDigits'} = (0, 0, 0, 0, 0, 0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        $self->SUPER::updateMeasurement($graphics);
        my $font = $graphics->getFont();
        $self->{charHeight} = $font->getHeight();
        $self->{charWidth} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->defaultCharWidth($font);
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        $self->SUPER::update();
        my $commonButtons = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::CommonButtons'} // java::lang::Object::jload('org::allbinary::input::motion::button::CommonButtons'))->getInstance();
        $self->{costY} = ((((($self->{y} + $commonButtons->{STANDARD_BUTTON_SIZE}) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{costY1} = ((((($self->{y} + $commonButtons->{STANDARD_BUTTON_SIZE} - $self->{charHeight}) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{percentCompleteX2} = (((($self->{imageX} + $commonButtons->{STANDARD_BUTTON_SIZE} - $self->{charWidth}) & 4294967295) ^ 2147483648) - 2147483648);
        my $displayInfoSingleton = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        if ($displayInfoSingleton->getLastWidth() > 320) {
            $self->{rtsLayerCompositePaintableLateInit} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::UpgradableWideRTSLayerPaintable'} // java::lang::Object::jload('org::allbinary::game::layer::UpgradableWideRTSLayerPaintable'))->new($self);
        } else {
            $self->{rtsLayerCompositePaintableLateInit} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSLayerCompositePaintable'} // java::lang::Object::jload('org::allbinary::game::layer::RTSLayerCompositePaintable'))->new($self);
        }
}


sub updateSelectionInfo {
    my ($self) = @_;
    return $self->SUPER::updateSelectionInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateSelectionInfo');
        my $rtsLayer = $self->getRtsLayer();
        $self->{rtsLayerCompositePaintableLateInit}->update($rtsLayer);
        $self->setAnimationInterface($rtsLayer->getVerticleBuildAnimationInterface());
        $self->setName($rtsLayer->getName());
}


sub updateInfo {
    my ($self) = @_;
    return $self->SUPER::updateInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateInfo');
        my $rtsLayer = $self->getRtsLayer();
        $self->{percentComplete} = $rtsLayer->getPercentComplete();
        if ($self->{percentComplete} < 10) {
            $self->{percentCompleteX} = 32;
        } elsif ($self->{percentComplete} < 100) {
            $self->{percentCompleteX} = 24;
        } else {
            $self->{percentCompleteX} = 16;
        }
        $self->{percentCompleteArray} = $self->getPrimitiveLongUtil()->getCharArray($self->{percentComplete});
        $self->{currentTotalDigits} = $self->getPrimitiveLongUtil()->getCurrentTotalDigits();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->SUPER::paint($graphics);
        $self->{rtsLayerCompositePaintableLateInit}->paint($graphics);
        $graphics->drawChars($self->{percentCompleteArray}, 0, $self->{currentTotalDigits}, (((($self->{imageX} + $self->{percentCompleteX}) & 4294967295) ^ 2147483648) - 2147483648), $self->{costY}, 0);
        $graphics->drawString($self->{PERCENT}, $self->{percentCompleteX2}, $self->{costY}, 0);
        $self->getAnimationInterface()->paintXY($graphics, $self->{imageX}, $self->{y});
}


sub setRtsLayer {
    my ($self, $rtsLayer) = @_;
    return $self->SUPER::setRtsLayer(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRtsLayer');
        $self->{rtsLayer} = $rtsLayer;
}


sub getRtsLayer {
    my ($self) = @_;
    return $self->SUPER::getRtsLayer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRtsLayer');
        return $self->{rtsLayer};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::logic::java::character::CharArrayFactory ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
# lazy: use org::allbinary::input::motion::button::CommonButtons ();
use org::allbinary::game::layer::SelectionHudPaintable ();
# lazy: use org::allbinary::game::layer::RTSLayerCompositePaintable ();
# lazy: use org::allbinary::game::layer::UpgradableWideRTSLayerPaintable ();

1;

