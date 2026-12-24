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

package org::allbinary::animation::image::BaseImageAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::animation::AnimationInterfaceFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{animationFactoryImageScaleUtil} = ($java::lang::Object::jloaded{'org::allbinary::image::AnimationFactoryImageScaleUtil'} // java::lang::Object::jload('org::allbinary::image::AnimationFactoryImageScaleUtil'))->getInstance();
    $self->{image} = undef unless exists $self->{image};
    $self->{animationBehaviorFactory} = undef unless exists $self->{animationBehaviorFactory};
    $self->{sequenceArray} = undef unless exists $self->{sequenceArray};
    $self->{animationFactoryInitializationVisitor} = undef unless exists $self->{animationFactoryInitializationVisitor};
    $self->{scaleProperties} = ($org::allbinary::media::ScaleProperties::instance // java::lang::Object::jstatic('org::allbinary::media::ScaleProperties', 'instance'));
}


# throws Exception
sub createFactoryBase {
    my ($class, $image, $sequenceArray, $width, $height, $animationBehaviorFactory) = @_;
        return 'org::allbinary::animation::image::BaseImageAnimationFactory'->new($image, $sequenceArray, $width, $height, 0, 0, $animationBehaviorFactory);
}


sub new {
    my ($class, $image, $sequenceArray, $width, $height, $dx, $dy, $animationBehaviorFactory) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{animationFactoryInitializationVisitor} = ($java::lang::Object::jloaded{'org::allbinary::animation::image::AnimationFactoryInitializationVisitor'} // java::lang::Object::jload('org::allbinary::animation::image::AnimationFactoryInitializationVisitor'))->new();
        $self->{image} = $image;
        $self->{animationFactoryInitializationVisitor}->{width} = $width;
        $self->{animationFactoryInitializationVisitor}->{height} = $height;
        $self->{animationBehaviorFactory} = $animationBehaviorFactory;
        $self->{sequenceArray} = $sequenceArray;
        $self->{animationFactoryInitializationVisitor}->{dx} = $dx;
        $self->{animationFactoryInitializationVisitor}->{dy} = $dy;
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance($instanceId);
}


sub getImage {
    my ($self) = @_;
        return $self->{image};
}


sub getSequenceArray {
    my ($self) = @_;
        return $self->{sequenceArray};
}


sub setInitialScale {
    my ($self, $scaleProperties) = @_;
        $self->{scaleProperties} = $scaleProperties;
        if ($self->{scaleProperties}->{shouldScale}) {
            $self->{scaleProperties}->{scaleWidth} = java::lang::Object::jd2i(($self->{animationFactoryInitializationVisitor}->{width} * $self->{scaleProperties}->{scaleX}));
            $self->{scaleProperties}->{scaleHeight} = java::lang::Object::jd2i(($self->{animationFactoryInitializationVisitor}->{height} * $self->{scaleProperties}->{scaleY}));
        } else {
        }
}


sub getAnimationFactoryInitializationVisitorP {
    my ($self) = @_;
        return $self->{animationFactoryInitializationVisitor};
}


sub getScalePropertiesP {
    my ($self) = @_;
        return $self->{scaleProperties};
}


sub toString {
    my ($self) = @_;
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        my $commonLabels = ($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->SUPER::toString());
        $stringBuffer->append($commonLabels->{HEIGHT_LABEL});
        $stringBuffer->appendint($self->{image}->getHeight());
        $stringBuffer->append($commonSeps->{SPACE});
        $stringBuffer->append(java::lang::Object::jstring($self->{animationFactoryInitializationVisitor}));
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::image::AnimationFactoryImageScaleUtil ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::animation::image::AnimationFactoryInitializationVisitor ();

1;

