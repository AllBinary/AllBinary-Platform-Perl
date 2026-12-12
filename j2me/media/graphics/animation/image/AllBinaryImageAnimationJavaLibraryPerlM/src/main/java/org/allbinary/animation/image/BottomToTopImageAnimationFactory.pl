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

package org::allbinary::animation::image::BottomToTopImageAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::BaseImageAnimationFactory';



sub new {
    my ($class, $image, $animationBehaviorFactory) = @_;
    my $self = $class->SUPER::new($image, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), $image->getWidth(), $image->getHeight(), 0, 0, $animationBehaviorFactory);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstance');
        my $scaledImage = $self->{animationFactoryImageScaleUtil}->createImage($self->getImage(), $self->{animationFactoryInitializationVisitor}->{width}, $self->{animationFactoryInitializationVisitor}->{height}, $self->{scaleProperties}->{scaleWidth}, $self->{scaleProperties}->{scaleHeight});
        return ($java::lang::Object::jloaded{'org::allbinary::animation::image::BottomToTopImageAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::BottomToTopImageAnimation'))->new($scaledImage, $self->{animationBehaviorFactory}->getOrCreateInstance());
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
use org::allbinary::animation::image::BaseImageAnimationFactory ();
# lazy: use org::allbinary::animation::image::BottomToTopImageAnimation ();

1;

