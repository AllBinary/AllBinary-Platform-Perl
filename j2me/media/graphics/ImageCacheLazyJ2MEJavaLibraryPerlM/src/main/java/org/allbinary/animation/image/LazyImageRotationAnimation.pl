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

package org::allbinary::animation::image::LazyImageRotationAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::RotationAnimation';

our $SET_REAL_ANIMATION = "setRealAnimation";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{layoutIndex} = 0 unless exists $self->{layoutIndex};
    $self->{instanceId} = 0 unless exists $self->{instanceId};
    $self->{animationInterfaceFactoryInterface} = undef unless exists $self->{animationInterfaceFactoryInterface};
    $self->{NULL_INDEX_ANIMATION} = undef unless exists $self->{NULL_INDEX_ANIMATION};
    $self->{animation} = undef unless exists $self->{animation};
    $self->{scaleProperties} = ($org::allbinary::media::ScaleProperties::instance // java::lang::Object::jstatic('org::allbinary::media::ScaleProperties', 'instance'));
}


sub new {
    my ($class, $layoutIndex, $instanceId, $scaleProperties, $animationInterfaceFactoryInterface, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'layoutIndex', 'instanceId'} = (0, 0); my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance(($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{QUARTER_TOTAL_ANGLE}), ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(4), $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{layoutIndex} = $layoutIndex;
        $self->{instanceId} = $instanceId;
        $self->{animationInterfaceFactoryInterface} = $animationInterfaceFactoryInterface;
        my $imageCache = ($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))->getInstance();
        $imageCache->add($self);
        $self->{scaleProperties} = $scaleProperties;
        $self->{NULL_INDEX_ANIMATION} = ($java::lang::Object::jloaded{'org::allbinary::animation::NullRotationAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullRotationAnimationFactory'))->getFactoryInstance()->getInstance(0);
        {
        package org::allbinary::animation::image::ActualRotationAnimation;
        use strict;
        use warnings;
        use feature 'try';
        no warnings 'experimental::try';
        use parent -norequire,'org::allbinary::animation::RotationAnimation';
        

        sub _init_fields {
            my ($self) = @_;
            $self->{lazyImageRotationAnimation} = undef unless exists $self->{lazyImageRotationAnimation};
            $self->{index} = 0 unless exists $self->{index};
        }
        

        sub new {
            my ($class, $lazyImageRotationAnimation) = @_;
            @{$java::lang::Object::jpre{$class}}{'index'} = (0); my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance(($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{QUARTER_TOTAL_ANGLE}), ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(4), $java::lang::Object::jcaptures->{animationBehavior});
        $self->{jcaptures} = $java::lang::Object::jcaptures;
        $self->{jouter} = $java::lang::Object::jouter;
            _init_fields($self);
                # super(...) made $self above
                $self->{lazyImageRotationAnimation} = $lazyImageRotationAnimation;
            return $self;
        }
        

        sub setFrame {
            my ($self, $index) = @_;
            return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
                $self->{index} = $index;
        }
        

        sub getFrame {
            my ($self) = @_;
            return $self->SUPER::getFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFrame');
                return $self->{index};
        }
        

        sub paintXY {
            my ($self, $graphics, $x, $y) = @_;
            return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
                try {
                    ($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))->getInstance()->insertFirst($self->{jouter});
                    $self->{lazyImageRotationAnimation}->{animation} = $self->{lazyImageRotationAnimation}->{NULL_INDEX_ANIMATION};
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                    $logUtil->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{PROCESS}, $e);
                    } else { die $jexception; }
        }
        }
        

        sub paintThreedXYZ {
            my ($self, $graphics, $x, $y, $z) = @_;
            return $self->SUPER::paintThreedXYZ(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintThreedXYZ');
                try {
                    ($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))->getInstance()->insertFirst($self->{jouter});
                    $self->{lazyImageRotationAnimation}->{animation} = $self->{lazyImageRotationAnimation}->{NULL_INDEX_ANIMATION};
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                    $logUtil->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{PROCESS}, $e);
                    } else { die $jexception; }
        }
        }
        }

        $self->{animation} = do { local $java::lang::Object::jcaptures = {animationBehavior => $animationBehavior}; local $java::lang::Object::jouter = $self; 'org::allbinary::animation::image::ActualRotationAnimation'->new($self) };
    return $self;
}


sub setRealAnimation {
    my ($self) = @_;
    return $self->SUPER::setRealAnimation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setRealAnimation');
        try {
            my $animation = $self->{animation};
            $self->{animationInterfaceFactoryInterface}->setInitialScale($self->{scaleProperties});
            $self->{animation} = $self->{animationInterfaceFactoryInterface}->getInstance($self->{instanceId});
            $self->{animation}->setState($animation);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $org::allbinary::animation::image::LazyImageRotationAnimation::SET_REAL_ANIMATION, $e);
            } else { die $jexception; }}
}


sub setScale {
    my ($self, $scaleX, $scaleY) = @_;
    return $self->SUPER::setScale(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setScale');
        $self->{animation}->setScale($scaleX, $scaleY);
}


sub getAnimationBehavior {
    my ($self) = @_;
    return $self->SUPER::getAnimationBehavior(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimationBehavior');
        return $self->{animation}->getAnimationBehavior();
}


# throws Exception
sub set {
    my ($self, $gl) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::set');
        $self->{animation}->set($gl);
}


sub setAlpha {
    my ($self, $alpha) = @_;
    return $self->SUPER::setAlpha(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAlpha');
        $self->{animation}->setAlpha($alpha);
}


sub setDx {
    my ($self, $dx) = @_;
    return $self->SUPER::setDx(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDx');
        $self->{animation}->setDx($dx);
}


sub setDy {
    my ($self, $dy) = @_;
    return $self->SUPER::setDy(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDy');
        $self->{animation}->setDy($dy);
}


sub setMaxScale {
    my ($self, $maxScaleX, $maxScaleY) = @_;
    return $self->SUPER::setMaxScale(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setMaxScale');
        $self->{animation}->setMaxScale($maxScaleX, $maxScaleY);
}


sub nextRotation {
    my ($self) = @_;
    return $self->SUPER::nextRotation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextRotation');
        my $rotationAnimation = ($self->{animation});
        $rotationAnimation->nextRotation();
}


sub previousRotation {
    my ($self) = @_;
    return $self->SUPER::previousRotation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousRotation');
        my $rotationAnimation = ($self->{animation});
        $rotationAnimation->previousRotation();
}


sub nextRotationX {
    my ($self) = @_;
    return $self->SUPER::nextRotationX(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextRotationX');
        my $rotationAnimation = ($self->{animation});
        $rotationAnimation->nextRotationX();
}


sub previousRotationX {
    my ($self) = @_;
    return $self->SUPER::previousRotationX(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousRotationX');
        my $rotationAnimation = ($self->{animation});
        $rotationAnimation->previousRotationX();
}


sub nextRotationZ {
    my ($self) = @_;
    return $self->SUPER::nextRotationZ(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextRotationZ');
        my $rotationAnimation = ($self->{animation});
        $rotationAnimation->nextRotationZ();
}


sub previousRotationZ {
    my ($self) = @_;
    return $self->SUPER::previousRotationZ(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousRotationZ');
        my $rotationAnimation = ($self->{animation});
        $rotationAnimation->previousRotationZ();
}


sub changeBasicColor {
    my ($self, $basicColor) = @_;
    return $self->SUPER::changeBasicColor(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::changeBasicColor');
        $self->{animation}->changeBasicColor($basicColor);
}


sub getBasicColorP {
    my ($self) = @_;
    return $self->SUPER::getBasicColorP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBasicColorP');
        return $self->{animation}->getBasicColorP();
}


sub getChangeBasicColor {
    my ($self) = @_;
    return $self->SUPER::getChangeBasicColor(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getChangeBasicColor');
        return $self->{animation}->getChangeBasicColor();
}


sub getChangeColor {
    my ($self) = @_;
    return $self->SUPER::getChangeColor(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getChangeColor');
        return $self->{animation}->getChangeColor();
}


sub getColor {
    my ($self) = @_;
    return $self->SUPER::getColor(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getColor');
        return $self->{animation}->getColor();
}


sub getDx {
    my ($self) = @_;
    return $self->SUPER::getDx(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDx');
        return $self->{animation}->getDx();
}


sub getDy {
    my ($self) = @_;
    return $self->SUPER::getDy(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDy');
        return $self->{animation}->getDy();
}


sub isThreed {
    my ($self) = @_;
    return $self->SUPER::isThreed(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isThreed');
        return $self->{animation}->isThreed();
}


# throws Exception
sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
        $self->{animation}->nextFrame();
}


sub reset {
    my ($self) = @_;
    return $self->SUPER::reset(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::reset');
        $self->{animation}->reset();
}


sub setFrame {
    my ($self, $index) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        $self->{animation}->setFrame($index);
}


sub getFrame {
    my ($self) = @_;
    return $self->SUPER::getFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFrame');
        return $self->{animation}->getFrame();
}


# throws Exception
sub getAnimationSize {
    my ($self) = @_;
    return $self->SUPER::getAnimationSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimationSize');
        return $self->{animation}->getAnimationSize();
}


sub getSize {
    my ($self) = @_;
    return $self->SUPER::getSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSize');
        return $self->{animation}->getSize();
}


sub previousFrame {
    my ($self) = @_;
    return $self->SUPER::previousFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::previousFrame');
        $self->{animation}->previousFrame();
}


sub isLastFrame {
    my ($self) = @_;
    return $self->SUPER::isLastFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isLastFrame');
        return $self->{animation}->isLastFrame();
}


sub setSequence {
    my ($self, $sequence) = @_;
    return $self->SUPER::setSequence(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSequence');
        $self->{animation}->setSequence($sequence);
}


sub getSequence {
    my ($self) = @_;
    return $self->SUPER::getSequence(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSequence');
        return $self->{animation}->getSequence();
}


sub getWidth {
    my ($self) = @_;
    return $self->SUPER::getWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWidth');
        return $self->{animation}->getWidth();
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        try {
            $self->{animation}->paintXY($graphics, $x, $y);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{PROCESS}, $e);
            } else { die $jexception; }}
}


sub paintThreedXYZ {
    my ($self, $graphics, $x, $y, $z) = @_;
    return $self->SUPER::paintThreedXYZ(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintThreedXYZ');
        try {
            $self->{animation}->paintThreedXYZ($graphics, $x, $y, $z);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{PROCESS}, $e);
            } else { die $jexception; }}
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        my $image = $self->{animationInterfaceFactoryInterface}->getImage();
        return java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->SUPER::toString())->append($commonSeps->{SPACE})->append($image->getName())->append($commonSeps->{SPACE})->appendint($image->getWidth())->append($commonSeps->{SPACE})->appendint($image->getHeight()));
}

use java::lang::Object ();
# lazy: use javax::microedition::khronos::opengles::GL ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::animation::NullRotationAnimationFactory ();
use org::allbinary::animation::RotationAnimation ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::util::CircularIndexUtil ();

1;

