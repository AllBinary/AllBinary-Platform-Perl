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

package org::allbinary::animation::text::CustomTextAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::animation::AnimationInterfaceFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{animationBehaviorFactory} = undef unless exists $self->{animationBehaviorFactory};
    $self->{basicColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLACK};
    $self->{text} = undef unless exists $self->{text};
    $self->{initScaleHeight} = 0 unless exists $self->{initScaleHeight};
    $self->{dx} = 0;
    $self->{dy} = 0;
    $self->{font} = undef unless exists $self->{font};
    $self->{scaleProperties} = undef unless exists $self->{scaleProperties};
}


sub createDXY {
    my ($class, $text, $fontSize, $dx, $dy, $animationBehaviorFactory) = @_;
        my $customTextAnimationFactory = 'org::allbinary::animation::text::CustomTextAnimationFactory'->new($text, $fontSize, $animationBehaviorFactory);
        $customTextAnimationFactory->{dx} = $dx;
        $customTextAnimationFactory->{dy} = $dy;
        return $customTextAnimationFactory;
}


sub new {
    my ($class, $text, $fontSize, $animationBehaviorFactory) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{scaleProperties} = ($java::lang::Object::jloaded{'org::allbinary::media::ScaleProperties'} // java::lang::Object::jload('org::allbinary::media::ScaleProperties'))->new();
        $self->{text} = $text;
        $self->{scaleProperties}->{scaleHeight} = (((($fontSize - (int($fontSize / 4))) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{initScaleHeight} = $self->{scaleProperties}->{scaleHeight};
        $self->{animationBehaviorFactory} = $animationBehaviorFactory;
        $self->{font} = 'javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_PLAIN // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_PLAIN')), $self->{initScaleHeight});
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
        my $customTextAnimation = undef;
        if ($self->{dx} != 0 || $self->{dy} != 0) {
            $customTextAnimation = ($java::lang::Object::jloaded{'org::allbinary::animation::text::AdjustCustomTextAnimation'} // java::lang::Object::jload('org::allbinary::animation::text::AdjustCustomTextAnimation'))->new($self->{text}, $self->{scaleProperties}->{scaleHeight}, $self->{dx}, $self->{dy}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        } else {
            $customTextAnimation = ($java::lang::Object::jloaded{'org::allbinary::animation::text::CustomTextAnimation'} // java::lang::Object::jload('org::allbinary::animation::text::CustomTextAnimation'))->new($self->{text}, $self->{scaleProperties}->{scaleHeight}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        }
        $customTextAnimation->setBasicColorP($self->{basicColor});
        return $customTextAnimation;
}


sub setInitialScale {
    my ($self, $scaleProperties) = @_;
}


sub getWidth {
    my ($self) = @_;
        return $self->{font}->stringWidth($self->{text});
}


sub getHeight {
    my ($self) = @_;
        return $self->{font}->getHeight();
}

use java::lang::Object ();
use javax::microedition::lcdui::Font ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::animation::text::CustomTextAnimation ();
# lazy: use org::allbinary::animation::text::AdjustCustomTextAnimation ();

1;

