# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::graphics::font::UpdateMyFontProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::font::MyFontProcessor';


sub _init_fields {
    my ($self) = @_;
    $self->{updateMeasurementProcessor} = undef unless exists $self->{updateMeasurementProcessor};
}


sub new {
    my ($class, $keyValueDrawCharArray) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{updateMeasurementProcessor} = $keyValueDrawCharArray;
    return $self;
}


sub process {
    my ($self, $graphics) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::process');
        $self->{updateMeasurementProcessor}->updateMeasurement($graphics);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::graphics::font::MyFontProcessor ();

1;

