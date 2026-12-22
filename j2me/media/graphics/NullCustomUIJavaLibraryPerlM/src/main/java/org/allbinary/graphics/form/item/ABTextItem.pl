# Generated Code Do Not Modify

package org::allbinary::graphics::form::item::ABTextItem;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::item::CustomCustomItem','org::allbinary::graphics::form::item::ABCustomItemInterface';



sub new {
    my ($class, $label, $layout, $altText, $backgroundBasicColor, $foregroundBasicColor) = @_;
    my $self = $class->SUPER::new($label, $backgroundBasicColor, $foregroundBasicColor);
        # super(...) made $self above
    return $self;
}


sub keyPressed {
    my ($self, $keyCode) = @_;
    return $self->SUPER::keyPressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyPressed');
}


sub paintUnselected {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintUnselected(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintUnselected');
}


sub getLabelStringComponent {
    my ($self) = @_;
    return $self->SUPER::getLabelStringComponent(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLabelStringComponent');
        return ($org::allbinary::graphics::form::item::ABStringComponent::NULL_STRING_COMPONENT // java::lang::Object::jstatic('org::allbinary::graphics::form::item::ABStringComponent', 'NULL_STRING_COMPONENT'));
}


sub getMinimumWidth {
    my ($self) = @_;
    return $self->SUPER::getMinimumWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMinimumWidth');
        return (((($self->SUPER::getMinimumWidth()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getMinimumHeight {
    my ($self) = @_;
    return $self->SUPER::getMinimumHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMinimumHeight');
        return (((($self->SUPER::getMinimumHeight()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getLabel {
    my ($self) = @_;
    return $self->SUPER::getLabel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLabel');
        return $self->SUPER::getLabel();
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->SUPER::paintXY($graphics, $x, $y);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::graphics::form::item::CustomCustomItem ();
use org::allbinary::graphics::form::item::ABCustomItemInterface ();
use org::allbinary::graphics::form::item::ABStringComponent ();

1;

