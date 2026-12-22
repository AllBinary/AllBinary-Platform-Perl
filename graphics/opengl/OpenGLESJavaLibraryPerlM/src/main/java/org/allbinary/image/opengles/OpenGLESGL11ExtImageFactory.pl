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

package org::allbinary::image::opengles::OpenGLESGL11ExtImageFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::image::opengles::OpenGLImageFactory';


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getInstance {
    my ($self, $image, $bitmapFactory, $textureFactory) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 4 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::platform::graphics::PlatformBitmapBaseFactory')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::platform::opengles::PlatformTextureBaseFactory'))) && __PACKAGE__->can('SUPER::getInstance');
        return ($java::lang::Object::jloaded{'org::allbinary::image::opengles::OpenGLESGL11ExtImage'} // java::lang::Object::jload('org::allbinary::image::opengles::OpenGLESGL11ExtImage'))->new($image, $bitmapFactory, $textureFactory);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::platform::graphics::PlatformBitmapBaseFactory ();
# lazy: use org::allbinary::platform::opengles::PlatformTextureBaseFactory ();
use org::allbinary::image::opengles::OpenGLImageFactory ();
# lazy: use org::allbinary::image::opengles::OpenGLESGL11ExtImage ();

1;

