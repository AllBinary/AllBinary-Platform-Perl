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

package org::allbinary::graphics::j2me::workarea::color::ColorChooser;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{jColorChooser1} = undef unless exists $self->{jColorChooser1};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->initComponents();
    return $self;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{jColorChooser1} = 'javax::swing::JColorChooser'->new();
        $self->setLayout('java::awt::BorderLayout'->new());
        $self->add($self->{jColorChooser1}, ($java::awt::BorderLayout::CENTER // java::lang::Object::jstatic('java::awt::BorderLayout', 'CENTER')));
}

use java::lang::Object ();
# use java::awt::BorderLayout ();
# use javax::swing::JColorChooser ();
# use javax::swing::JPanel ();

1;

