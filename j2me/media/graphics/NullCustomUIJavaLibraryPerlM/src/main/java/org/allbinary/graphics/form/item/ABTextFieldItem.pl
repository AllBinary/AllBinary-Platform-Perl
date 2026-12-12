# Generated Code Do Not Modify

package org::allbinary::graphics::form::item::ABTextFieldItem;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::item::ABTextItem';


sub _init_fields {
    my ($self) = @_;
    $self->{font} = undef unless exists $self->{font};
}


sub new {
    my ($class, $canvas, $visitor, $label, $value, $maxSize, $layout, $altText, $font, $backgroundBasicColor, $foregroundBasicColor) = @_;
    my $self = $class->SUPER::new($label, $layout, $altText, $backgroundBasicColor, $foregroundBasicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{font} = $font;
    return $self;
}


sub getLabel {
    my ($self) = @_;
    return $self->SUPER::getLabel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLabel');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub setLabel {
    my ($self, $label) = @_;
    return $self->SUPER::setLabel(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setLabel');
}


sub getString {
    my ($self) = @_;
    return $self->SUPER::getString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getString');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub setString {
    my ($self, $string) = @_;
    return $self->SUPER::setString(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setString');
}


sub setFocus {
    my ($self, $state) = @_;
    return $self->SUPER::setFocus(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFocus');
}


sub getFontHeight {
    my ($self) = @_;
    return $self->SUPER::getFontHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFontHeight');
        return unpack('l', pack('L', ($self->{font}->getHeight()) & 0xffffffff));
}


sub setBackgroundBasicColorP {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBackgroundBasicColorP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBackgroundBasicColorP');
}


sub setForegroundBasicColorP {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setForegroundBasicColorP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setForegroundBasicColorP');
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Canvas ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::util::visitor::Visitor ();
use org::allbinary::graphics::form::item::ABTextItem ();

1;

