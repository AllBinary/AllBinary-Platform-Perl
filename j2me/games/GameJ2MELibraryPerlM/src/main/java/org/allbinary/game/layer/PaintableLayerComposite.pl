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

package org::allbinary::game::layer::PaintableLayerComposite;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::paint::Paintable';


sub _init_fields {
    my ($self) = @_;
    $self->{paintableArray} = undef unless exists $self->{paintableArray};
}


sub new {
    my ($class, $paintableArray) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{paintableArray} = $paintableArray;
    return $self;
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        for (my $index = scalar(@{$self->{paintableArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{paintableArray}->[$index]->paint($graphics);
        }
}


sub paintThreed {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintThreed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintThreed');
        my $paintableInterface = undef;
        for (my $index = scalar(@{$self->{paintableArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $paintableInterface = $self->{paintableArray}->[$index];
            $paintableInterface->paintThreed($graphics);
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::graphics::paint::PaintableInterface ();
# lazy: use org::allbinary::layer::Layer ();

1;

