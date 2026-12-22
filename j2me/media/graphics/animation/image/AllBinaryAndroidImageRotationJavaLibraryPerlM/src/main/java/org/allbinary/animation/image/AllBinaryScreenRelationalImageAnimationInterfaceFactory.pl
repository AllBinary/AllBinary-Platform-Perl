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

package org::allbinary::animation::image::AllBinaryScreenRelationalImageAnimationInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::BaseImageAnimationFactory';


sub _init_fields {
    my ($self) = @_;
    $self->{lastImage} = ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE'));
}


sub new {
    my ($class, $image, $animationBehaviorFactory) = @_;
    my $self = $class->SUPER::new($image, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), 0, 0, 0, 0, $animationBehaviorFactory);
    _init_fields($self);
        # super(...) made $self above
        if (!java::lang::Object::jsame($self->{lastImage}, ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')))
            ) {
            my $androidImageInterface = $self->{lastImage};
            $androidImageInterface->getBitmap()->recycle();
        }
        my $scale = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::ScreenRelationalUtil'} // java::lang::Object::jload('org::allbinary::graphics::displayable::ScreenRelationalUtil'))->getInstance()->getScaleImage($image);
        $self->{lastImage} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageScaleUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageScaleUtil'))->getInstance()->createImage(($java::lang::Object::jloaded{'org::allbinary::image::GameFeatureImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::GameFeatureImageCacheFactory'))->getInstance(), $self->getImage(), $scale, $scale, 0);
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstance');
        return ($java::lang::Object::jloaded{'org::allbinary::animation::image::ImageAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::ImageAnimation'))->new($self->{lastImage}, $self->{animationBehaviorFactory}->getOrCreateInstance());
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
# lazy: use org::allbinary::image::GameFeatureImageCacheFactory ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
# lazy: use org::allbinary::graphics::displayable::ScreenRelationalUtil ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::media::image::ImageScaleUtil ();
# lazy: use org::microemu::android::device::AndroidImageInterface ();
use org::allbinary::animation::image::BaseImageAnimationFactory ();
# lazy: use org::allbinary::animation::image::ImageAnimation ();

1;

