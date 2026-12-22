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

package org::allbinary::animation::image::AlphaProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::AlphaBaseProcessor';

tie our $instanceC, 'java::lang::LazyStatic', sub { 'org::allbinary::animation::image::AlphaProcessor'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::animation::image::AlphaProcessor::instanceC;
}


sub setAlpha {
    my ($self, $imageModifierUtil, $originalImage, $imageToShow, $alpha) = @_;
    return $self->SUPER::setAlpha(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::image::ImageModifierUtil'))) && __PACKAGE__->can('SUPER::setAlpha');
        $imageModifierUtil->setAlpha3($imageToShow, $alpha);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::media::image::ImageModifierUtil ();
use org::allbinary::animation::image::AlphaBaseProcessor ();

1;

