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

package org::allbinary::media::image::ImageSwtUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImageSwtUtil'->new() };

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImageSwtUtil::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
BEGIN { require org::eclipse::swt::graphics::Color if grep { !ref($_) && -f "$_/org/eclipse/swt/graphics/Color.pm" } @INC; }
BEGIN { require org::eclipse::swt::graphics::RGB if grep { !ref($_) && -f "$_/org/eclipse/swt/graphics/RGB.pm" } @INC; }
use org::microemu::app::BareMain ();

1;

