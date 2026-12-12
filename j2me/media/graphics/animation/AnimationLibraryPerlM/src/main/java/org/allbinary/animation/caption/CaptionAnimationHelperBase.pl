# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::animation::caption::CaptionAnimationHelperBase;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::Animation';

tie our $INSTANCE, 'java::lang::LazyStatic', sub { 'org::allbinary::animation::caption::CaptionAnimationHelperBase'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub isShowing {
    my ($self) = @_;
    return $self->SUPER::isShowing(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isShowing');
        return 0;
}


sub tick {
    my ($self) = @_;
    return $self->SUPER::tick(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::tick');
}


sub update {
    my ($self, $message, $basicColor) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::update');
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::graphics::color::BasicColor ();

1;

