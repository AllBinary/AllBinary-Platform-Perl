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

package org::allbinary::graphics::canvas::transition::progress::AndroidBasicTitleProgressBar;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::canvas::transition::progress::ProgressCanvas','org::allbinary::graphics::displayable::event::DisplayChangeEventListener';

our $RESOURCE = "ProgressImage";
our $background = 0;

sub _init_fields {
    my ($self) = @_;
    $self->{showTitleProgressBarRunnable} = ($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))->getInstance();
    $self->{dismissTitleProgressBarRunnable} = ($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))->getInstance();
    $self->{titleProgressDialogPortionSetProgressRunnable} = ($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))->getInstance();
    $self->{titleProgressDialogSetProgressRunnable} = ($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))->getInstance();
    $self->{midletActivity} = ($org::allbinary::AndroidUtil::NULL_ACTIVITY // java::lang::Object::jstatic('org::allbinary::AndroidUtil', 'NULL_ACTIVITY'));
    $self->{portion} = 0;
    $self->{IMAGE} = [(undef) x (4)];
    $self->{image} = ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE'));
    $self->{animation} = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0);
}


sub new {
    my ($class, $title, $backgroundBasicColor, $foregroundBasicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'portion'} = (0); my $self = $class->SUPER::new($title, $backgroundBasicColor, $foregroundBasicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->init();
        ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::event::DisplayChangeEventHandler'} // java::lang::Object::jload('org::allbinary::graphics::displayable::event::DisplayChangeEventHandler'))->getInstance()->addListenerInterface($self);
        my $size = scalar(@{$self->{IMAGE}});
        for (my $index = 0; $index < $size; $index++) {
            $self->{IMAGE}->[$index] = ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE'));
        }
    return $self;
}


sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        try {
            if ($org::allbinary::graphics::canvas::transition::progress::AndroidBasicTitleProgressBar::background != 0) {
                ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance()->addResource($org::allbinary::graphics::canvas::transition::progress::AndroidBasicTitleProgressBar::RESOURCE, $org::allbinary::graphics::canvas::transition::progress::AndroidBasicTitleProgressBar::background);
                ($java::lang::Object::jloaded{'org::allbinary::image::GameFeatureImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::GameFeatureImageCacheFactory'))->init();
                $self->{image} = ($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))->getInstance()->getWithKey($org::allbinary::graphics::canvas::transition::progress::AndroidBasicTitleProgressBar::RESOURCE);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{INIT}, $e);
            } else { die $jexception; }}
}


sub initActivity {
    my ($self, $activity) = @_;
    return $self->SUPER::initActivity(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initActivity');
        try {
            if (!java::lang::Object::jsame($self->{midletActivity}, $activity)
            ) {
                $self->{midletActivity} = $activity;
                $self->{showTitleProgressBarRunnable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ShowTitleProgressBarRunnable'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ShowTitleProgressBarRunnable'))->new($self->{midletActivity}, $self);
                $self->{dismissTitleProgressBarRunnable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::DismissTitleProgressBarRunnable'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::DismissTitleProgressBarRunnable'))->new($self->{midletActivity}, $self);
                $self->{titleProgressDialogSetProgressRunnable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::TitleProgressBarSetProgressRunnable'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::TitleProgressBarSetProgressRunnable'))->new($self->{midletActivity}, $self);
                $self->{titleProgressDialogPortionSetProgressRunnable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::TitleProgressBarPortionSetProgressRunnable'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::TitleProgressBarPortionSetProgressRunnable'))->new($self->{midletActivity}, $self);
                $self->loadProgressImages();
            }
            $self->updateCurrent();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{INIT}, $e);
            } else { die $jexception; }}
}


sub updateCurrent {
    my ($self) = @_;
    return $self->SUPER::updateCurrent(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateCurrent');
        try {
            if (!($self->isBackground())) {
                $self->{animation} = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0);
            } elsif ($org::allbinary::graphics::canvas::transition::progress::AndroidBasicTitleProgressBar::background != 0) {
                my $displayInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
                my $currentImage = undef;
                if ($displayInfo->isPortrait()) {
                    $currentImage = $self->getImage(0);
                } else {
                    $currentImage = $self->getImage(2);
                }
                if (!defined($currentImage)) {
                    $self->{animation} = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0);
                } else {
                    $self->{animation} = ($java::lang::Object::jloaded{'org::allbinary::animation::image::ImageAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::ImageAnimation'))->new($currentImage, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))->getInstance());
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{UPDATE}, $e);
            } else { die $jexception; }}
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


sub onDisplayChangeEvent {
    my ($self, $displayChangeEvent) = @_;
    return $self->SUPER::onDisplayChangeEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::displayable::event::DisplayChangeEvent'))) && __PACKAGE__->can('SUPER::onDisplayChangeEvent');
        try {
            $self->loadProgressImages();
            $self->updateCurrent();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->putF(($self->{commonStrings}->{EXCEPTION_LABEL} // 'null') . (($java::lang::Object::jloaded{'org::allbinary::logic::java::exception::ExceptionUtil'} // java::lang::Object::jload('org::allbinary::logic::java::exception::ExceptionUtil'))->getInstance()->getStackTrace($e) // 'null'), $self, $self->{canvasStrings}->{ON_DISPLAY_CHANGE_EVENT});
            $self->{animation} = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0);
            } else { die $jexception; }}
}


sub loadProgressImages {
    my ($self) = @_;
    return $self->SUPER::loadProgressImages(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::loadProgressImages');
        try {
            my $displayInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
            my $lastWidth = $displayInfo->getLastWidth();
            my $lastHeight = $displayInfo->getLastHeight();
            if ($displayInfo->isPortraitWH($lastWidth, $lastHeight)) {
                $self->setImages(0, $lastWidth, $lastHeight);
            } else {
                $self->setImages(2, $lastWidth, $lastHeight);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::IllegalArgumentException')) { my $e = $jexception;
            $self->{logUtil}->putF("IllegalArgumentException " . (($java::lang::Object::jloaded{'org::allbinary::logic::java::exception::ExceptionUtil'} // java::lang::Object::jload('org::allbinary::logic::java::exception::ExceptionUtil'))->getInstance()->getStackTrace($e) // 'null'), $self, "loadProgressImages");
            $self->{animation} = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->putF(($self->{commonStrings}->{EXCEPTION_LABEL} // 'null') . (($java::lang::Object::jloaded{'org::allbinary::logic::java::exception::ExceptionUtil'} // java::lang::Object::jload('org::allbinary::logic::java::exception::ExceptionUtil'))->getInstance()->getStackTrace($e) // 'null'), $self, "loadProgressImages");
            $self->{animation} = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0);
            } else { die $jexception; }}
}


sub isInitialized {
    my ($self) = @_;
    return $self->SUPER::isInitialized(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isInitialized');
        if (!java::lang::Object::jsame($self->{midletActivity}, ($org::allbinary::AndroidUtil::NULL_ACTIVITY // java::lang::Object::jstatic('org::allbinary::AndroidUtil', 'NULL_ACTIVITY')))
            ) {
            return 1;
        } else {
            return 0;
        }
}


sub start {
    my ($self) = @_;
    return $self->SUPER::start(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::start');
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{START_METHOD_NAME});
            $self->SUPER::start();
            $self->{midletActivity}->runOnUiThread($self->{showTitleProgressBarRunnable});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{START_METHOD_NAME}, $e);
            } else { die $jexception; }}
}


sub end {
    my ($self) = @_;
    return $self->SUPER::end(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::end');
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{END_METHOD_NAME});
            $self->{midletActivity}->runOnUiThread($self->{dismissTitleProgressBarRunnable});
            $self->SUPER::end();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{END_METHOD_NAME}, $e);
            } else { die $jexception; }}
}


sub addEarlyPortion {
    my ($self, $value, $text, $index) = @_;
    return $self->SUPER::addEarlyPortion(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::addEarlyPortion');
        try {
            $self->{portion} = $value;
            $self->SUPER::addEarlyPortion($value, $text, $index);
            if (!java::lang::Object::jsame($self->{midletActivity}, ($org::allbinary::AndroidUtil::NULL_ACTIVITY // java::lang::Object::jstatic('org::allbinary::AndroidUtil', 'NULL_ACTIVITY')))
            ) {
                $self->{midletActivity}->runOnUiThread($self->{titleProgressDialogPortionSetProgressRunnable});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{ADD_PORTION}, $e);
            } else { die $jexception; }}
}


sub addPortion {
    my ($self, $value, $text, $index) = @_;
    return $self->SUPER::addPortion(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::addPortion');
        try {
            $self->{portion} = $value;
            $self->SUPER::addPortion($value, $text, $index);
            $self->{midletActivity}->runOnUiThread($self->{titleProgressDialogPortionSetProgressRunnable});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{ADD_PORTION}, $e);
            } else { die $jexception; }}
}


sub addNormalPortion {
    my ($self, $value, $text) = @_;
    return $self->SUPER::addNormalPortion(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::addNormalPortion');
        try {
            $self->{portion} = $value;
            $self->SUPER::addNormalPortion($value, $text);
            $self->{midletActivity}->runOnUiThread($self->{titleProgressDialogPortionSetProgressRunnable});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{ADD_PORTION}, $e);
            } else { die $jexception; }}
}


sub setValue {
    my ($self, $value) = @_;
    return $self->SUPER::setValue(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setValue');
        try {
            $self->SUPER::setValue($value);
            $self->{midletActivity}->runOnUiThread($self->{titleProgressDialogSetProgressRunnable});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "setValue", $e);
            } else { die $jexception; }}
}


sub waitUntilDisplayed {
    my ($self) = @_;
    return $self->SUPER::waitUntilDisplayed(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::waitUntilDisplayed');
}


# throws Exception
sub setImages {
    my ($self, $index, $lastWidth, $lastHeight) = @_;
    return $self->SUPER::setImages(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::setImages');
        my $image = $self->{image};
        if (!java::lang::Object::jsame($image, ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')))
            ) {
            if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::MainFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::MainFeatureFactory'))->getInstance()->{FULL_SCREEN})) {
                if (java::lang::Object::jsame($self->{IMAGE}->[$index], ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')))
            ) {
                    do { my $ja = $self->{IMAGE}; my $ji = $index; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageScaleUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageScaleUtil'))->getInstance()->createImage2(($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))->getInstance(), $image, $lastWidth, $image->getWidth(), $lastHeight - 20.0, $image->getHeight(), 0) };
                }
            } else {
                my $nextIndex = (((($index + 1) & 4294967295) ^ 2147483648) - 2147483648);
                if (java::lang::Object::jsame($self->{IMAGE}->[$nextIndex], ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')))
            ) {
                    do { my $ja = $self->{IMAGE}; my $ji = $nextIndex; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageScaleUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageScaleUtil'))->getInstance()->createImage2(($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))->getInstance(), $image, $lastWidth, $image->getWidth(), $lastHeight - 28.0, $image->getHeight(), 0) };
                }
            }
        }
}


# throws Exception
sub initOpenGL {
    my ($self, $graphics) = @_;
    return $self->SUPER::initOpenGL(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initOpenGL');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{INIT});
        $self->{image} = ($java::lang::Object::jloaded{'org::allbinary::image::GameFeatureImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::GameFeatureImageCacheFactory'))->getInstance()->getWithKey($org::allbinary::graphics::canvas::transition::progress::AndroidBasicTitleProgressBar::RESOURCE);
        my $preResourceImageUtil = ($java::lang::Object::jloaded{'org::allbinary::image::PreResourceImageUtil'} // java::lang::Object::jload('org::allbinary::image::PreResourceImageUtil'))->getInstance();
        my $size = scalar(@{$self->{IMAGE}});
        for (my $index = 0; $index < $size; $index++) {
            if (!java::lang::Object::jsame($self->{IMAGE}->[$index], ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')))
            ) {
                do { my $ja = $self->{IMAGE}; my $ji = $index; $ja->[$ji] = $preResourceImageUtil->encapsulate($self->{IMAGE}->[$index]) };
            }
        }
        $self->updateCurrent();
}


# throws Exception
sub update {
    my ($self, $graphics) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::update');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{UPDATE});
        $self->initOpenGL($graphics);
        $self->{image} = ($java::lang::Object::jloaded{'org::allbinary::image::GameFeatureImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::GameFeatureImageCacheFactory'))->getInstance()->getWithKey($org::allbinary::graphics::canvas::transition::progress::AndroidBasicTitleProgressBar::RESOURCE);
        my $preResourceImageUtil = ($java::lang::Object::jloaded{'org::allbinary::image::PreResourceImageUtil'} // java::lang::Object::jload('org::allbinary::image::PreResourceImageUtil'))->getInstance();
        my $size = scalar(@{$self->{IMAGE}});
        for (my $index = 0; $index < $size; $index++) {
            if (!java::lang::Object::jsame($self->{IMAGE}->[$index], ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')))
            ) {
                $preResourceImageUtil->update($graphics, $self->{IMAGE}->[$index]);
            }
        }
}


# throws Exception
sub getImage {
    my ($self, $index) = @_;
    return $self->SUPER::getImage(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getImage');
        my $image = ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE'));
        if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::MainFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::MainFeatureFactory'))->getInstance()->{FULL_SCREEN})) {
            $image = $self->{IMAGE}->[$index];
        } else {
            $image = $self->{IMAGE}->[$index + 1];
        }
        return $image;
}


sub paint2 {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint2(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint2');
        try {
            $self->{animation}->paintXY($graphics, 0, 20);
            $self->SUPER::paint2($graphics);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{canvasStrings}->{PAINT}, $e);
            } else { die $jexception; }}
}


sub setBackgroundResource {
    my ($class, $background) = @_;
        $org::allbinary::graphics::canvas::transition::progress::AndroidBasicTitleProgressBar::background = $background;
}


sub setBackground {
    my ($self, $background) = @_;
    return $self->SUPER::setBackground(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setBackground');
        $self->SUPER::setBackground($background);
        $self->updateCurrent();
}


sub setPortion {
    my ($self, $portion) = @_;
    return $self->SUPER::setPortion(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPortion');
        $self->{portion} = $portion;
}


sub getPortion {
    my ($self) = @_;
    return $self->SUPER::getPortion(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPortion');
        return $self->{portion};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
# use android::app::Activity ();
use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::image::GameFeatureImageCacheFactory ();
# lazy: use org::allbinary::image::PreResourceImageUtil ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::java::exception::ExceptionUtil ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::MainFeatureFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEvent ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEventHandler ();
use org::allbinary::graphics::displayable::event::DisplayChangeEventListener ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::media::image::ImageScaleUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::animation::image::ImageAnimation ();
# lazy: use org::allbinary::data::resource::ResourceUtil ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
# lazy: use org::allbinary::thread::ARunnable ();
# lazy: use org::allbinary::thread::NullRunnable ();
use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ShowTitleProgressBarRunnable ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::DismissTitleProgressBarRunnable ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::TitleProgressBarSetProgressRunnable ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::TitleProgressBarPortionSetProgressRunnable ();

1;

