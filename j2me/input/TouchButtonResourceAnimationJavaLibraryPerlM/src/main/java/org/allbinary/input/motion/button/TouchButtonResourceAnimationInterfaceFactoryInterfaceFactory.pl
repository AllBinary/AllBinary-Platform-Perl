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

package org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory';



sub createFactory {
    my ($class) = @_;
        return 'org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory'->new("TouchButton Animations");
}


sub new {
    my ($class, $name) = @_;
    my $self = $class->SUPER::new($name, ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable(), ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable(), ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable());
        # super(...) made $self above
    return $self;
}


# throws Exception
sub init {
    my ($self, $level) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::init');
        $self->initImageCache(($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))->getInstance(), $level);
}


# throws Exception
sub initImageCache {
    my ($self, $imageCache, $level) = @_;
    return $self->SUPER::initImageCache(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) && __PACKAGE__->can('SUPER::initImageCache');
        if ($self->isInitialized()) {
            return;
        }
        my $portion = 140;
        my $loadingString = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(java::lang::Object::jstring($self))->append(" Loading: "));
        my $index = 0;
        my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
        $progressCanvas->addPortion(do { my $jc = $portion; $jc }, do { my $jc = $loadingString; $jc }, ($index++ + 0 * ($index > 2147483647 && ($index = -2147483648))));
        my $touchButtonBlankResource = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonBlankResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonBlankResource'))->getInstance();
        my $touchButtonGenericActionResource = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonGenericActionResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonGenericActionResource'))->getInstance();
        my $touchButtonStartResource = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonStartResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonStartResource'))->getInstance();
        my $touchButtonUpResource = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonUpResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonUpResource'))->getInstance();
        my $touchButtonDownResource = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonDownResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonDownResource'))->getInstance();
        my $touchButtonTurnLeftResource = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonTurnLeftResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonTurnLeftResource'))->getInstance();
        my $touchButtonTurnRightResource = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonTurnRightResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonTurnRightResource'))->getInstance();
        my $touchButtonStrafeLeftResource = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonStrafeLeftResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonStrafeLeftResource'))->getInstance();
        my $touchButtonStrafeRightResource = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonStrafeRightResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonStrafeRightResource'))->getInstance();
        my $touchButtonBlankResourceImage = $imageCache->getWithKey($touchButtonBlankResource->{RESOURCE});
        my $touchButtonGenericActionResourceImage = $imageCache->getWithKey($touchButtonGenericActionResource->{RESOURCE});
        my $touchButtonStartResourceImage = $imageCache->getWithKey($touchButtonStartResource->{RESOURCE});
        my $touchButtonUpResourceImage = $imageCache->getWithKey($touchButtonUpResource->{RESOURCE});
        my $touchButtonDownResourceImage = $imageCache->getWithKey($touchButtonDownResource->{RESOURCE});
        my $touchButtonTurnLeftResourceImage = $imageCache->getWithKey($touchButtonTurnLeftResource->{RESOURCE});
        my $touchButtonTurnRightResourceImage = $imageCache->getWithKey($touchButtonTurnRightResource->{RESOURCE});
        my $touchButtonStrafeLeftResourceImage = $imageCache->getWithKey($touchButtonStrafeLeftResource->{RESOURCE});
        my $touchButtonStrafeRightResourceImage = $imageCache->getWithKey($touchButtonStrafeRightResource->{RESOURCE});
        my $nullAnimationFactory = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance();
        if (($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystemFactory'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystemFactory'))->getInstance()->getOperatingSystemInstance()->isOverScan()) {
            $imageCache->getWithKey(($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonStartResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonStartResource'))->getInstance()->{HINT});
        }
        $progressCanvas->addPortion(do { my $jc = $portion; $jc }, do { my $jc = $loadingString; $jc }, ($index++ + 0 * ($index > 2147483647 && ($index = -2147483648))));
        my $imageCompleteUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageCompleteUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageCompleteUtil'))->getInstance();
        $progressCanvas->addPortion(do { my $jc = $portion; $jc }, do { my $jc = $loadingString; $jc }, ($index++ + 0 * ($index > 2147483647 && ($index = -2147483648))));
        $imageCompleteUtil->waitForImage($touchButtonBlankResourceImage, $touchButtonBlankResource->{RESOURCE});
        $self->add($touchButtonBlankResource->{RESOURCE}, ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'))->createFactory($touchButtonBlankResourceImage, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))->getInstance()));
        $self->add($touchButtonBlankResource->{HINT}, $nullAnimationFactory);
        $progressCanvas->addPortion(do { my $jc = $portion; $jc }, do { my $jc = $loadingString; $jc }, ($index++ + 0 * ($index > 2147483647 && ($index = -2147483648))));
        $imageCompleteUtil->waitForImage($touchButtonGenericActionResourceImage, $touchButtonGenericActionResource->{RESOURCE});
        $self->add($touchButtonGenericActionResource->{RESOURCE}, ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'))->createFactory($touchButtonGenericActionResourceImage, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))->getInstance()));
        $self->add($touchButtonGenericActionResource->{HINT}, $nullAnimationFactory);
        $progressCanvas->addPortion(do { my $jc = $portion; $jc }, do { my $jc = $loadingString; $jc }, ($index++ + 0 * ($index > 2147483647 && ($index = -2147483648))));
        $imageCompleteUtil->waitForImage($touchButtonStartResourceImage, $touchButtonStartResource->{RESOURCE});
        $self->add($touchButtonStartResource->{RESOURCE}, ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'))->createFactory($touchButtonStartResourceImage, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))->getInstance()));
        $progressCanvas->addPortion(do { my $jc = $portion; $jc }, do { my $jc = $loadingString; $jc }, ($index++ + 0 * ($index > 2147483647 && ($index = -2147483648))));
        $imageCompleteUtil->waitForImage($touchButtonUpResourceImage, $touchButtonUpResource->{RESOURCE});
        $self->add($touchButtonUpResource->{RESOURCE}, ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'))->createFactory($touchButtonUpResourceImage, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))->getInstance()));
        $self->add($touchButtonUpResource->{HINT}, $nullAnimationFactory);
        $progressCanvas->addPortion(do { my $jc = $portion; $jc }, do { my $jc = $loadingString; $jc }, ($index++ + 0 * ($index > 2147483647 && ($index = -2147483648))));
        $imageCompleteUtil->waitForImage($touchButtonDownResourceImage, $touchButtonDownResource->{RESOURCE});
        $self->add($touchButtonDownResource->{RESOURCE}, ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'))->createFactory($touchButtonDownResourceImage, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))->getInstance()));
        $self->add($touchButtonDownResource->{HINT}, $nullAnimationFactory);
        $progressCanvas->addPortion(do { my $jc = $portion; $jc }, do { my $jc = $loadingString; $jc }, ($index++ + 0 * ($index > 2147483647 && ($index = -2147483648))));
        $imageCompleteUtil->waitForImage($touchButtonTurnLeftResourceImage, $touchButtonTurnLeftResource->{RESOURCE});
        $self->add($touchButtonTurnLeftResource->{RESOURCE}, ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'))->createFactory($touchButtonTurnLeftResourceImage, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))->getInstance()));
        $self->add($touchButtonTurnLeftResource->{HINT}, $nullAnimationFactory);
        $progressCanvas->addPortion(do { my $jc = $portion; $jc }, do { my $jc = $loadingString; $jc }, ($index++ + 0 * ($index > 2147483647 && ($index = -2147483648))));
        $imageCompleteUtil->waitForImage($touchButtonTurnRightResourceImage, $touchButtonTurnRightResource->{RESOURCE});
        $self->add($touchButtonTurnRightResource->{RESOURCE}, ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'))->createFactory($touchButtonTurnRightResourceImage, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))->getInstance()));
        $self->add($touchButtonTurnRightResource->{HINT}, $nullAnimationFactory);
        $progressCanvas->addPortion(do { my $jc = $portion; $jc }, do { my $jc = $loadingString; $jc }, ($index++ + 0 * ($index > 2147483647 && ($index = -2147483648))));
        $imageCompleteUtil->waitForImage($touchButtonStrafeLeftResourceImage, $touchButtonStrafeLeftResource->{RESOURCE});
        $self->add($touchButtonStrafeLeftResource->{RESOURCE}, ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'))->createFactory($touchButtonStrafeLeftResourceImage, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))->getInstance()));
        $self->add($touchButtonStrafeLeftResource->{HINT}, $nullAnimationFactory);
        $progressCanvas->addPortion(do { my $jc = $portion; $jc }, do { my $jc = $loadingString; $jc }, ($index++ + 0 * ($index > 2147483647 && ($index = -2147483648))));
        $imageCompleteUtil->waitForImage($touchButtonStrafeRightResourceImage, $touchButtonStrafeRightResource->{RESOURCE});
        $self->add($touchButtonStrafeRightResource->{RESOURCE}, ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'))->createFactory($touchButtonStrafeRightResourceImage, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))->getInstance()));
        $self->add($touchButtonStrafeRightResource->{HINT}, $nullAnimationFactory);
        if (($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystemFactory'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystemFactory'))->getInstance()->getOperatingSystemInstance()->isOverScan()) {
            my $touchButtonStartHintResource = $imageCache->getWithKey(($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonStartResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonStartResource'))->getInstance()->{HINT});
            $self->add($touchButtonStartResource->{HINT}, ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'))->createFactory($touchButtonStartHintResource, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))->getInstance()));
        } else {
            $self->add($touchButtonStartResource->{HINT}, $nullAnimationFactory);
        }
        $self->SUPER::init($level);
}


sub isLoadingLevel {
    my ($self, $level) = @_;
    return $self->SUPER::isLoadingLevel(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isLoadingLevel');
        my $resourceLoadingLevelFactory = ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevelFactory'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevelFactory'))->getInstance();
        if ($level == $resourceLoadingLevelFactory->{LOAD_TOUCH}->getLevel()) {
            return 1;
        } else {
            return $self->SUPER::isLoadingLevel($level);
        }
}


sub isFeature {
    my ($self) = @_;
    return $self->SUPER::isFeature(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isFeature');
        if (!(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL}))) {
            return 1;
        } else {
            return 0;
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
# lazy: use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory ();
use org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::resource::ResourceLoadingLevelFactory ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::os::OperatingSystemFactory ();
# lazy: use org::allbinary::media::image::ImageCompleteUtil ();
# lazy: use org::allbinary::input::motion::button::TouchButtonBlankResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonGenericActionResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonStartResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonUpResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonDownResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonTurnLeftResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonTurnRightResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonStrafeLeftResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonStrafeRightResource ();

1;

