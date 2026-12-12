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

package org::allbinary::animation::image::ImageArraySingletonAnimationInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::SingletonAnimationInterfaceFactory';



sub new {
    my ($class, $imageArray) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::animation::image::ImageArrayAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::ImageArrayAnimation'))->new($imageArray, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))->getInstance()));
        # super(...) made $self above
    return $self;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
use org::allbinary::animation::SingletonAnimationInterfaceFactory ();
# lazy: use org::allbinary::image::IndexedAnimationToImageArrayUtil ();
# lazy: use org::allbinary::animation::image::ImageArrayAnimation ();

1;

