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

#ImageCacheBaseJavaLibrary - J2ME
package org::allbinary::image::ImageFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::image::ImageFactory'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::image::ImageFactory::instance;
}


# throws Exception
sub createImageUrl {
    my ($self, $url) = @_;
        return ($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createImage($url);
}


# throws Exception
sub createImage {
    my ($self, $caller, $width, $height) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::MIDPUtil'} // java::lang::Object::jload('org::allbinary::MIDPUtil'))->getInstance()->createImageWH($width, $height);
}


# throws Exception
sub createImageFromInputStream_j2 {
    my ($self, $key, $inputStream) = @_;
        my $image = ($java::lang::Object::jloaded{'org::allbinary::MIDPUtil'} // java::lang::Object::jload('org::allbinary::MIDPUtil'))->getInstance()->createImageFromInputStream($inputStream);
        return $image;
}


# throws Exception
sub createImageFromInputStream_j1 {
    my ($self, $inputStream) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::MIDPUtil'} // java::lang::Object::jload('org::allbinary::MIDPUtil'))->getInstance()->createImageFromInputStream($inputStream);
}

sub createImageFromInputStream {
    my ($invocant, @arguments) = @_;
    return createImageFromInputStream_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return createImageFromInputStream_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method createImageFromInputStream takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::InputStream ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::MIDPUtil ();

1;

