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

package org::allbinary::graphics::form::item::SelectableTextItem;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::item::ABTextItem';



sub new {
    my ($class, $label, $layout, $altText, $backgroundBasicColor, $foregroundBasicColor) = @_;
    my $self = $class->SUPER::new($label, $layout, $altText, $backgroundBasicColor, $foregroundBasicColor);
        # super(...) made $self above
    return $self;
}


sub isFocusable {
    my ($self) = @_;
    return $self->SUPER::isFocusable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isFocusable');
        return 1;
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{myFontProcessor}->process($graphics);
        my $stringComponent = $self->getLabelStringComponent();
        if (defined($stringComponent)) {
            $graphics->setColor(int($stringComponent->getForegroundBasicColor() // java::lang::Object::jnpe()));
        }
        $graphics->drawString($self->getLabel(), (((($x + 2) & 4294967295) ^ 2147483648) - 2147483648), $y, 0);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::graphics::form::item::ABTextItem ();

1;

