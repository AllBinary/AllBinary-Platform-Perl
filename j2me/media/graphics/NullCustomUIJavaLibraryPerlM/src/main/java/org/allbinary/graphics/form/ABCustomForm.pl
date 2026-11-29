# Generated Code Do Not Modify

package org::allbinary::graphics::form::ABCustomForm;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::CustomScreen';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{commonStrings} = 'org::allbinary::string::CommonStrings'->getInstance();
}


sub new {
    my ($class, $title, $items, $backgroundBasicColor, $foregroundBasicColor) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getAllitems {
    my ($self) = @_;
    return $self->SUPER::getAllitems(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAllitems');
        return [(undef) x (0)];
}


sub size {
    my ($self) = @_;
    return $self->SUPER::size(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::size');
        return 0;
}


sub setSelectedIndex {
    my ($self, $index) = @_;
    return $self->SUPER::setSelectedIndex(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSelectedIndex');
}


sub getSelectedIndex {
    my ($self) = @_;
    return $self->SUPER::getSelectedIndex(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSelectedIndex');
        return 0;
}


sub deleteAll {
    my ($self) = @_;
    return $self->SUPER::deleteAll(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::deleteAll');
}


sub delete {
    my ($self, $itemNum) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::delete');
}


sub append {
    my ($self, $item) = @_;
    return $self->SUPER::append(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::append');
        return unpack('l', pack('L', (-1) & 0xffffffff));
}


sub insert {
    my ($self, $itemNum, $item) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::insert');
}


sub set {
    my ($self, $itemNum, $item) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::set');
}


sub get {
    my ($self, $itemNum) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::get');
        return 'org::allbinary::graphics::form::item::ABCustomItem'->getNullInstance();
}


sub getWidth {
    my ($self) = @_;
    return $self->SUPER::getWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWidth');
        die ("RuntimeException");
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
}


sub getTitle {
    my ($self) = @_;
    return $self->SUPER::getTitle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTitle');
        return 'org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING};
}

use java::lang::Object ();
use javax::microedition::lcdui::Graphics ();
use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::graphics::form::item::ABCustomItem ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::graphics::form::CustomScreen ();

1;

