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

package org::allbinary::animation::image::AllBinaryPlatformImageRotationAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory';



sub new {
    my ($class, $image, $width, $height, $angleIncrement, $animationBehaviorFactory, $resizeCanvasForRotation) = @_;
    my $self = $class->SUPER::new($image, $width, $height, $angleIncrement, $animationBehaviorFactory, $resizeCanvasForRotation);
        # super(...) made $self above
    return $self;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
use org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory ();

1;

