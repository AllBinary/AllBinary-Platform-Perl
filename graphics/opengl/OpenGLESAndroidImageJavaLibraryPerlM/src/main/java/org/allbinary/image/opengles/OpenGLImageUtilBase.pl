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

package org::allbinary::image::opengles::OpenGLImageUtilBase;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub paint_j3 {
    my ($self, $alphaBitmap, $originalBitmap, $index) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub paint_j4 {
    my ($self, $colorBitmap, $originalBitmap, $alpha, $basicColor) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

sub paint {
    my ($invocant, @arguments) = @_;
    return paint_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return paint_j4($invocant, @arguments) if scalar(@arguments) == 4;
    die "No method paint takes " . scalar(@arguments) . " arguments";
}


# throws IOException
sub createImage {
    my ($self, $name) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws IOException
sub createImageFromInputStream {
    my ($self, $inputStream) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
# use java::io::IOException ();
use java::io::InputStream ();
# lazy: use org::allbinary::graphics::OpenGLBitmap ();
# lazy: use org::allbinary::graphics::color::BasicColor ();

1;

