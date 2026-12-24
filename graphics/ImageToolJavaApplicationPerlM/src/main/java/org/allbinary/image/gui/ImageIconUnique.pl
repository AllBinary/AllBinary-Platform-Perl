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

package org::allbinary::image::gui::ImageIconUnique;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{id} = 0 unless exists $self->{id};
}


sub new {
    my ($class, $bufferedImage, $index) = @_;
    @{$java::lang::Object::jpre{$class}}{'id'} = (0); my $self = $class->SUPER::new($bufferedImage);
    _init_fields($self);
        # super(...) made $self above
        $self->setId($index);
    return $self;
}


sub getId {
    my ($self) = @_;
    return $self->SUPER::getId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getId');
        return $self->{id};
}


sub setId {
    my ($self, $id) = @_;
    return $self->SUPER::setId(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setId');
        $self->{id} = $id;
}

use java::lang::Object ();
# use java::awt::image::BufferedImage ();
# use javax::swing::ImageIcon ();

1;

