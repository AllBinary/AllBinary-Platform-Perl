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

package org::allbinary::graphics::form::CommandCurrentSelectionForm;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::ScrollCurrentSelectionForm','org::allbinary::graphics::font::UpdateMyFontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{selectedAnimationArray} = [(undef) x (16)];
    $self->{unSelectedAnimationArray} = [(undef) x (16)];
}


sub new {
    my ($class, $title, $items, $border, $moveForSmallScreen, $backgroundBasicColor, $foregroundBasicColor) = @_;
    my $self = $class->SUPER::new($title, $items, ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ItemPaintableFactory'} // java::lang::Object::jload('org::allbinary::graphics::form::ItemPaintableFactory'))->getInstance(), $border, -3, $moveForSmallScreen, $backgroundBasicColor, $foregroundBasicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->initAnimations();
        $self->addAll($items);
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        $self->updateAll($graphics, $self->getAllitems());
        $self->SUPER::updateMeasurement($graphics);
}


sub initAnimations {
    my ($self) = @_;
    return $self->SUPER::initAnimations(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initAnimations');
        my $nullAnimation = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0);
        for (my $index = scalar(@{$self->{selectedAnimationArray}}); --$index >= 0; ) {
            $self->{selectedAnimationArray}->[$index] = $nullAnimation;
        }
        for (my $index = scalar(@{$self->{unSelectedAnimationArray}}); --$index >= 0; ) {
            $self->{unSelectedAnimationArray}->[$index] = $nullAnimation;
        }
}


sub addAll {
    my ($self, $items) = @_;
    return $self->SUPER::addAll(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addAll');
        for (my $index = scalar(@{$items}); --$index >= 0; ) {
            $self->addAt($index, $items->[$index]);
        }
}


sub addAt {
    my ($self, $index, $item) = @_;
    return $self->SUPER::addAt(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::addAt');
        my $basicColorFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
        my $buttonColor = $basicColorFactory->{TRANSPARENT_GREY};
        my $selectedButtonColor = $basicColorFactory->{TRANSPARENT_RED};
        my $width = $item->getMinimumWidth();
        my $height = $item->getMinimumHeight();
        my $adjustedBorder = 3;
        my $offset = -($self->{halfBorder} + $adjustedBorder);
        my $rectWidth = $width + $self->{border} - $adjustedBorder;
        my $rectHeight = $height + $self->{border} - $adjustedBorder;
        if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isJ2ME() || ($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
            $self->{selectedAnimationArray}->[$index] = ($java::lang::Object::jloaded{'org::allbinary::animation::vector::RectangleAdjustedAnimation'} // java::lang::Object::jload('org::allbinary::animation::vector::RectangleAdjustedAnimation'))->new($rectWidth, $rectHeight, $offset, $offset, $selectedButtonColor);
        } else {
            $self->{selectedAnimationArray}->[$index] = ($java::lang::Object::jloaded{'org::allbinary::animation::vector::RectangleFilledAdjustedAnimation'} // java::lang::Object::jload('org::allbinary::animation::vector::RectangleFilledAdjustedAnimation'))->new($rectWidth, $rectHeight, $offset, $offset, $selectedButtonColor);
        }
        $adjustedBorder = 4;
        if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isJ2ME() || ($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
            $self->{unSelectedAnimationArray}->[$index] = ($java::lang::Object::jloaded{'org::allbinary::animation::vector::RectangleAdjustedAnimation'} // java::lang::Object::jload('org::allbinary::animation::vector::RectangleAdjustedAnimation'))->new($rectWidth, $rectHeight, $offset, $offset, $buttonColor);
        } else {
            $self->{unSelectedAnimationArray}->[$index] = ($java::lang::Object::jloaded{'org::allbinary::animation::vector::RectangleFilledAdjustedAnimation'} // java::lang::Object::jload('org::allbinary::animation::vector::RectangleFilledAdjustedAnimation'))->new($rectWidth, $rectHeight, $offset, $offset, $buttonColor);
        }
}


sub updateAll {
    my ($self, $graphics, $items) = @_;
    return $self->SUPER::updateAll(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::updateAll');
        for (my $index = scalar(@{$items}); --$index >= 0; ) {
            $items->[$index]->preMeasurement($graphics);
            $self->updateAt($index, $items->[$index]);
        }
}


sub updateAt {
    my ($self, $index, $item) = @_;
    return $self->SUPER::updateAt(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::updateAt');
        my $basicColorFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
        my $buttonColor = $basicColorFactory->{TRANSPARENT_GREY};
        my $selectedButtonColor = $basicColorFactory->{TRANSPARENT_RED};
        my $width = $item->getMinimumWidth();
        my $height = $item->getMinimumHeight();
        my $adjustedBorder = 3;
        my $offset = -($self->{halfBorder} + $adjustedBorder);
        my $rectWidth = $width + $self->{border} - $adjustedBorder;
        my $rectHeight = $height + $self->{border} - $adjustedBorder;
        if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isJ2ME() || ($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
            my $rectangleAdjustedAnimation = $self->{selectedAnimationArray}->[$index];
            $rectangleAdjustedAnimation->setWidth($rectWidth);
            $rectangleAdjustedAnimation->setHeight($rectHeight);
            $rectangleAdjustedAnimation->setOffsetX($offset);
            $rectangleAdjustedAnimation->setOffsetY($offset);
            $rectangleAdjustedAnimation->setBasicColorP($selectedButtonColor);
        } else {
            my $rectangleAdjustedAnimation = $self->{selectedAnimationArray}->[$index];
            $rectangleAdjustedAnimation->setWidth($rectWidth);
            $rectangleAdjustedAnimation->setHeight($rectHeight);
            $rectangleAdjustedAnimation->setOffsetX($offset);
            $rectangleAdjustedAnimation->setOffsetY($offset);
            $rectangleAdjustedAnimation->setBasicColorP($selectedButtonColor);
        }
        $adjustedBorder = 4;
        if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isJ2ME() || ($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
            my $rectangleAdjustedAnimation = $self->{unSelectedAnimationArray}->[$index];
            $rectangleAdjustedAnimation->setWidth($rectWidth);
            $rectangleAdjustedAnimation->setHeight($rectHeight);
            $rectangleAdjustedAnimation->setOffsetX($offset);
            $rectangleAdjustedAnimation->setOffsetY($offset);
            $rectangleAdjustedAnimation->setBasicColorP($buttonColor);
        } else {
            my $rectangleAdjustedAnimation = $self->{unSelectedAnimationArray}->[$index];
            $rectangleAdjustedAnimation->setWidth($rectWidth);
            $rectangleAdjustedAnimation->setHeight($rectHeight);
            $rectangleAdjustedAnimation->setOffsetX($offset);
            $rectangleAdjustedAnimation->setOffsetY($offset);
            $rectangleAdjustedAnimation->setBasicColorP($buttonColor);
        }
}


sub getSelectedCommand {
    my ($self) = @_;
    return $self->SUPER::getSelectedCommand(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSelectedCommand');
        my $index = $self->SUPER::getSelectedIndex();
        my $commandTextItem = $self->get($index);
        return $commandTextItem->getCommand();
}


sub append {
    my ($self, $item) = @_;
    return $self->SUPER::append(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::append');
        my $result = $self->SUPER::append($item);
        $self->addAt($result, $item);
        return unpack('l', pack('L', ($result) & 0xffffffff));
}


sub delete {
    my ($self, $itemNum) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::delete');
        $self->SUPER::delete($itemNum);
}


sub deleteAll {
    my ($self) = @_;
    return $self->SUPER::deleteAll(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::deleteAll');
        $self->initAnimations();
        $self->SUPER::deleteAll();
}


sub insert {
    my ($self, $itemNum, $item) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::insert');
        $self->SUPER::insert($itemNum, $item);
}


sub set {
    my ($self, $itemNum, $item) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::set');
        $self->SUPER::set($itemNum, $item);
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{myFontProcessor}->process($graphics);
        $self->SUPER::paint($graphics);
}


# throws Exception
sub paintItem {
    my ($self, $graphics, $index, $item, $x, $y) = @_;
    return $self->SUPER::paintItem(@_[1..$#_]) if (@_ != 6 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::paintItem');
        $self->{selectedAnimationArray}->[$index]->paintXY($graphics, $x, $y);
        return unpack('l', pack('L', ($self->SUPER::paintItem($graphics, $index, $item, $x, $y)) & 0xffffffff));
}


# throws Exception
sub paintUnselectedItem {
    my ($self, $graphics, $index, $item, $x, $y) = @_;
    return $self->SUPER::paintUnselectedItem(@_[1..$#_]) if (@_ != 6 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::paintUnselectedItem');
        $self->{unSelectedAnimationArray}->[$index]->paintXY($graphics, $x, $y);
        return unpack('l', pack('L', ($self->SUPER::paintUnselectedItem($graphics, $index, $item, $x, $y)) & 0xffffffff));
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Command ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::animation::vector::RectangleAdjustedAnimation ();
# lazy: use org::allbinary::animation::vector::RectangleFilledAdjustedAnimation ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::form::item::CommandTextItem ();
# lazy: use org::allbinary::graphics::form::item::ABCustomItem ();
use org::allbinary::graphics::form::ScrollCurrentSelectionForm ();
# lazy: use org::allbinary::graphics::form::ItemPaintableFactory ();

1;

