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

package org::allbinary::graphics::form::TempHorizontalItemIndexDx;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::ItemIndexDx';


sub _init_fields {
    my ($self) = @_;
    $self->{scrollCurrentSelectionForm} = undef unless exists $self->{scrollCurrentSelectionForm};
}


sub new {
    my ($class, $scrollCurrentSelectionForm) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{scrollCurrentSelectionForm} = $scrollCurrentSelectionForm;
    return $self;
}


# throws Exception
sub getDx {
    my ($self, $index, $item, $dx, $dy) = @_;
    return $self->SUPER::getDx(@_[1..$#_]) if (@_ != 5 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::getDx');
        return unpack('l', pack('L', ($self->{scrollCurrentSelectionForm}->getXTempHorizontalForm($index, $item, $dx, $dy)) & 0xffffffff));
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::form::item::ABCustomItem ();
use org::allbinary::graphics::form::ItemIndexDx ();

1;

