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

package org::allbinary::media::ScaleProperties;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::ScaleProperties'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{scaleX} = 0.0 unless exists $self->{scaleX};
    $self->{scaleY} = 0.0 unless exists $self->{scaleY};
    $self->{scaleWidth} = 0 unless exists $self->{scaleWidth};
    $self->{scaleHeight} = 0 unless exists $self->{scaleHeight};
    $self->{shouldScale} = 0 unless exists $self->{shouldScale};
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub toString {
    my ($self) = @_;
        return java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{COLON_SEP})->appendboolean($self->{shouldScale})->append("scaleX: ")->appendfloat($self->{scaleX})->append("scaleY: ")->appendfloat($self->{scaleY})->append("scaleWidth: ")->appendint($self->{scaleWidth})->append("scaleHeight: ")->appendint($self->{scaleHeight}));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonLabels ();

1;

