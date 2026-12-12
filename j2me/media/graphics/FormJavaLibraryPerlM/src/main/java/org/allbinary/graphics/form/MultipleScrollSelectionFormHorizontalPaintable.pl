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

package org::allbinary::graphics::form::MultipleScrollSelectionFormHorizontalPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::ItemIndexPaintable';


sub _init_fields {
    my ($self) = @_;
    $self->{multipleScrollSelectionForm} = undef unless exists $self->{multipleScrollSelectionForm};
}


sub new {
    my ($class, $multipleScrollSelectionForm) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{multipleScrollSelectionForm} = $multipleScrollSelectionForm;
    return $self;
}


# throws Exception
sub paint {
    my ($self, $graphics, $index, $item, $dx, $dy) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 6 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::paint');
        return unpack('l', pack('L', ($self->{multipleScrollSelectionForm}->paintHorizontal($graphics, $index, $item, $dx, $dy)) & 0xffffffff));
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::form::item::ABCustomItem ();
use org::allbinary::graphics::form::ItemIndexPaintable ();

1;

