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

#PlatformNullImageJavaLibrary
package javax::microedition::lcdui::PlatformImage;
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


sub getImage {
    my ($self, $graphicsSurface2) = @_;
        return ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE'));
}


sub getSurfaceWidth {
    my ($self, $graphicsSurface2, $width) = @_;
        return $width;
}


sub getSurfaceHeight {
    my ($self, $graphicsSurface2, $height) = @_;
        return $height;
}


sub getWidth {
    my ($self, $image, $width) = @_;
        return $width;
}


sub getHeight {
    my ($self, $image, $height) = @_;
        return $height;
}


sub getGraphics {
    my ($self, $graphicsSurface, $width, $height, $image) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub drawImage {
    my ($self, $image, $x, $y, $anchor, $g2, $g) = @_;
}


sub drawRegion {
    my ($self, $image, $x_src, $y_src, $width, $height, $transform, $x_dst, $y_dst, $anchor, $g) = @_;
}


sub getRGB {
    my ($self, $argb, $offset, $scanlength, $x, $y, $width, $height, $image) = @_;
}


sub setRGB {
    my ($self, $argb, $offset, $scanlength, $x, $y, $width, $height, $image) = @_;
}


sub getData {
    my ($self, $image) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_INT_ARRAY};
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::NullUtil ();
use javax::microedition::lcdui::NullImage ();

1;

