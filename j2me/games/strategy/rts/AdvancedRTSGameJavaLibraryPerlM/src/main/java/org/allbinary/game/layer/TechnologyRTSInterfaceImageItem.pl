# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::layer::TechnologyRTSInterfaceImageItem;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::item::ABCustomImageItem','org::allbinary::graphics::font::UpdateMyFontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{rtsInterface} = undef unless exists $self->{rtsInterface};
    $self->{primitiveLongUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveLongUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveLongUtil'))->createPowerOfTen(10000);
    $self->{LEVEL} = "Level";
    $self->{COST} = "Cost";
    $self->{DOLLAR} = "\$";
    $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{costString} = ($java::lang::Object::jloaded{'org::allbinary::logic::java::character::CharArrayFactory'} // java::lang::Object::jload('org::allbinary::logic::java::character::CharArrayFactory'))->getInstance()->getZeroCharArray();
    $self->{costLength} = 0 unless exists $self->{costLength};
    $self->{levelString} = ($java::lang::Object::jloaded{'org::allbinary::logic::java::character::CharArrayFactory'} // java::lang::Object::jload('org::allbinary::logic::java::character::CharArrayFactory'))->getInstance()->getZeroCharArray();
    $self->{levelLength} = 0 unless exists $self->{levelLength};
    $self->{adjustedCostLabelY} = 0 unless exists $self->{adjustedCostLabelY};
    $self->{adjustedCostX} = 0 unless exists $self->{adjustedCostX};
    $self->{adjustedCostY} = 0 unless exists $self->{adjustedCostY};
    $self->{adjustedLevelX} = 0 unless exists $self->{adjustedLevelX};
    $self->{adjustedLevelY} = 0 unless exists $self->{adjustedLevelY};
}


sub new {
    my ($class, $label, $img, $layout, $altText, $basicColor, $rtsInterface) = @_;
    @{$java::lang::Object::jpre{$class}}{'costLength', 'levelLength', 'adjustedCostLabelY', 'adjustedCostX', 'adjustedCostY', 'adjustedLevelX', 'adjustedLevelY'} = (0, 0, 0, 0, 0, 0, 0); my $self = $class->SUPER::new($label, $img, $layout, $altText, $basicColor, 0);
    _init_fields($self);
        # super(...) made $self above
        $self->{rtsInterface} = $rtsInterface;
        $self->update();
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        my $fontHeight = $font->getHeight();
        my $imageHeight = 0;
        my $image = $self->getImage();
        if (!java::lang::Object::jsame($image, ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')))
            ) {
            $imageHeight = $image->getHeight();
        }
        $self->{adjustedCostLabelY} = ((((((((-($self->{yOffset})) & 4294967295) ^ 2147483648) - 2147483648) + $imageHeight - (((((3 * $fontHeight) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{adjustedCostY} = ((((((((-($self->{yOffset})) & 4294967295) ^ 2147483648) - 2147483648) + $imageHeight - (((((2 * $fontHeight) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{adjustedCostX} = ((((2 + (((((length($self->{DOLLAR}) * ((((($fontHeight - 1) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{adjustedLevelY} = ((((((((-($self->{yOffset})) & 4294967295) ^ 2147483648) - 2147483648) + $imageHeight - $fontHeight) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{adjustedLevelX} = ((((2 + (((((length($self->{LEVEL}) * ((((($fontHeight - 1) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


sub getRtsInterface {
    my ($self) = @_;
    return $self->SUPER::getRtsInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRtsInterface');
        return $self->{rtsInterface};
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        $self->{costString} = $self->{primitiveLongUtil}->getCharArray($self->getRtsInterface()->getUpgradeCost());
        $self->{levelString} = $self->{primitiveLongUtil}->getCharArray($self->getRtsInterface()->getLevel());
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{myFontProcessor}->process($graphics);
        $self->SUPER::paintXY($graphics, $x, $y);
        my $xa = (((($x + 2) & 4294967295) ^ 2147483648) - 2147483648);
        $graphics->drawString($self->{COST}, $xa, (((($y + $self->{adjustedCostLabelY}) & 4294967295) ^ 2147483648) - 2147483648), 0);
        $graphics->drawString($self->{DOLLAR}, $xa, (((($y + $self->{adjustedCostY}) & 4294967295) ^ 2147483648) - 2147483648), 0);
        $graphics->drawChars($self->{costString}, 0, $self->{costLength}, (((($x + $self->{adjustedCostX}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{adjustedCostY}) & 4294967295) ^ 2147483648) - 2147483648), 0);
        $graphics->drawString($self->{LEVEL}, $xa, (((($y + $self->{adjustedLevelY}) & 4294967295) ^ 2147483648) - 2147483648), 0);
        $graphics->drawChars($self->{levelString}, 0, $self->{levelLength}, (((($x + $self->{adjustedLevelX}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{adjustedLevelY}) & 4294967295) ^ 2147483648) - 2147483648), 0);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
use org::allbinary::graphics::form::item::ABCustomImageItem ();
# lazy: use org::allbinary::logic::java::character::CharArrayFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
# lazy: use org::allbinary::logic::math::PrimitiveLongUtil ();

1;

