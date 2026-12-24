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

package org::allbinary::image::ImageCache;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'org::allbinary::image::ImageCacheBase';

tie our $NULL_IMAGE_CACHE, 'java::lang::LazyStatic', sub { 'org::allbinary::image::ImageCache'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
    $self->{concurrentImageLoadingProcessor} = ($java::lang::Object::jloaded{'org::allbinary::thread::ConcurrentImageLoadingProcessor'} // java::lang::Object::jload('org::allbinary::thread::ConcurrentImageLoadingProcessor'))->new($self);
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{resourceUtil} = ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance();
    $self->{gameGlobalsFactory} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameGlobalsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameGlobalsFactory'))->getInstance();
    $self->{gdResources} = ($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDResources'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDResources'))->getInstance();
    $self->{loadNowList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{loadSoonList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{loadList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{loadAfterList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{lock} = ($java::lang::Object::jloaded{'org::allbinary::thread::SynchObject'} // java::lang::Object::jload('org::allbinary::thread::SynchObject'))->new();
    $self->{firstTime} = 1;
    $self->{totalLoaded} = 0;
    $self->{progressEnded} = 0;
    $self->{hasAnyLazyAnimationFactories} = 0;
    $self->{processor} = do { local $java::lang::Object::jouter = $self; my $jinner = 'org::allbinary::image::FirstProcessor'->new(); Scalar::Util::weaken($jinner->{jouter}); $jinner };
    $self->{endProcessor} = 'org::allbinary::canvas::Processor'->getInstance();
    $self->{LOAD_IMAGE_FOR_ANIMATION} = "Load Image Animation";
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'firstTime', 'totalLoaded', 'progressEnded', 'hasAnyLazyAnimationFactories'} = (0, 0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub firstProcess {
    my ($self) = @_;
    return $self->SUPER::firstProcess(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::firstProcess');
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $isHTML = ($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML();
        if ($isHTML) {
            $self->{processor} = 'org::allbinary::canvas::Processor'->getInstance();
            $self->{endProcessor} = do { local $java::lang::Object::jouter = $self; my $jinner = 'org::allbinary::image::HTMLEndProcessor'->new(); Scalar::Util::weaken($jinner->{jouter}); $jinner };
        } else {
            $self->{processor} = do { local $java::lang::Object::jouter = $self; my $jinner = 'org::allbinary::image::NotHTMLProcessor'->new(); Scalar::Util::weaken($jinner->{jouter}); $jinner };
            $self->{endProcessor} = do { local $java::lang::Object::jouter = $self; my $jinner = 'org::allbinary::image::NotHTMLEndProcessor'->new(); Scalar::Util::weaken($jinner->{jouter}); $jinner };
            try {
                $self->runTask();
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $logUtil->putF($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{END_METHOD_NAME});
                } else { die $jexception; }
        }
        }
}


sub addListener {
    my ($self, $renderer) = @_;
    return $self->SUPER::addListener(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addListener');
}


# throws Exception
sub waitForLoadNow {
    my ($self) = @_;
    return $self->SUPER::waitForLoadNow(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::waitForLoadNow');
        if ($self->{firstTime}) {
            my $abToGBUtil = ($java::lang::Object::jloaded{'org::allbinary::game::canvas::ABToGBUtil'} // java::lang::Object::jload('org::allbinary::game::canvas::ABToGBUtil'))->getInstance();
            my $abCanvas = $abToGBUtil->{abCanvas};
            while ($self->{loadNowList}->isEmpty() && (!($abCanvas->isInitialized()) || ($abCanvas->isInitialized() && $self->{hasAnyLazyAnimationFactories})) && !($self->{progressEnded})) {
                'java::lang::Thread'->sleep(120);
            }
            $self->{firstTime} = 0;
        }
}


# throws Exception
sub loadImageForAnimation {
    my ($self) = @_;
    return $self->SUPER::loadImageForAnimation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::loadImageForAnimation');
        my $lazyImageRotationAnimation = undef;
        {; # synchronized ($self->{lock})
            if ($self->{loadNowList}->isEmpty()) {
                $self->{endProcessor}->process();
                if ($self->{loadSoonList}->isEmpty()) {
                    if ($self->{loadAfterList}->isEmpty()) {
                        if ($self->{firstTime}) {
                        } elsif ($self->{gameGlobalsFactory}->{newCanvas}) {
                        } else {
                            $self->loadNextImage();
                        }
                        return;
                    } else {
                        $lazyImageRotationAnimation = $self->{loadAfterList}->get(0);
                        if ($self->loadImageForLazyAnimation($lazyImageRotationAnimation)) {
                            $self->{loadAfterList}->remove($lazyImageRotationAnimation);
                        }
                    }
                } else {
                    $lazyImageRotationAnimation = $self->{loadSoonList}->get(0);
                    if ($self->loadImageForLazyAnimation($lazyImageRotationAnimation)) {
                        $self->{loadSoonList}->remove($lazyImageRotationAnimation);
                    }
                }
                return;
            }
            $lazyImageRotationAnimation = $self->{loadNowList}->get(0);
        }
        if ($self->loadImageForLazyAnimation($lazyImageRotationAnimation)) {
            {; # synchronized ($self->{lock})
                $self->{loadNowList}->remove($lazyImageRotationAnimation);
            }
            if ($lazyImageRotationAnimation->{layoutIndex} != 0) {
                my $list = $self->getAssociated($lazyImageRotationAnimation);
                {; # synchronized ($self->{lock})
                    my $size = $list->size();
                    if ($size > 0) {
                        $self->{loadSoonList}->addAllList($list);
                    }
                }
            }
            my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
            my $isHTML = ($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML();
            if ($self->{loadNowList}->isEmpty() && (!($isHTML) || $self->{firstTime})) {
                $progressCanvas->endFromInitialLazyLoadingComplete();
            } else {
                if (do { use integer; $self->{totalLoaded} % 10 } == 0) {
                    $progressCanvas->addNormalPortion(1, $self->{LOAD_IMAGE_FOR_ANIMATION});
                }
            }
        }
}


# throws Exception
sub loadImages {
    my ($self) = @_;
    return $self->SUPER::loadImages(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::loadImages');
        while (!($self->{loadList}->isEmpty()) || !($self->{loadNowList}->isEmpty())) {
            $self->loadImageForAnimations();
            $self->loadNextImage();
        }
}


# throws Exception
sub loadImageForAnimations {
    my ($self) = @_;
    return $self->SUPER::loadImageForAnimations(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::loadImageForAnimations');
        while (!($self->{loadNowList}->isEmpty())) {
            $self->loadImageForAnimation();
        }
}


# throws Exception
sub loadRemainingAnimations {
    my ($self) = @_;
    return $self->SUPER::loadRemainingAnimations(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::loadRemainingAnimations');
        while (!($self->{loadAfterList}->isEmpty()) || !($self->{loadNowList}->isEmpty())) {
            while (!($self->{loadNowList}->isEmpty())) {
                $self->loadImageForAnimation();
            }
            my $lazyImageRotationAnimation = undef;
            {; # synchronized ($self->{lock})
                if (!($self->{loadAfterList}->isEmpty())) {
                    $lazyImageRotationAnimation = $self->{loadAfterList}->removeAt(0);
                }
            }
            if (defined($lazyImageRotationAnimation)) {
                $self->loadImageForLazyAnimation($lazyImageRotationAnimation);
            }
        }
}


# throws Exception
sub loadImageForLazyAnimation {
    my ($self, $lazyImageRotationAnimation) = @_;
    return $self->SUPER::loadImageForLazyAnimation(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::animation::image::LazyImageRotationAnimation'))) && __PACKAGE__->can('SUPER::loadImageForLazyAnimation');
        my $image = $lazyImageRotationAnimation->{animationInterfaceFactoryInterface}->getImage();
        if ($self->loadImage($image)) {
            $lazyImageRotationAnimation->setRealAnimation();
            return 1;
        }
        return 0;
}


# throws Exception
sub loadNextImage {
    my ($self) = @_;
    return $self->SUPER::loadNextImage(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::loadNextImage');
        my $image = undef;
        {; # synchronized ($self->{lock})
            if ($self->{loadList}->size() == 0) {
                return;
            }
            $image = $self->{loadList}->removeAt(0);
        }
        $self->loadImage($image);
}


# throws Exception
sub loadImage {
    my ($self, $image) = @_;
    return $self->SUPER::loadImage(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::loadImage');
        if ($image->isReady()) {
            return 1;
        } else {
            if (defined($image->getImage())) {
                if ($image->setReady()) {
                    if ($image->isReady()) {
                        (++$self->{totalLoaded} > 2147483647 && ($self->{totalLoaded} = -2147483648));
                        return 1;
                    }
                }
            } else {
                my $key = $image->getName();
                my $image2 = $self->creatImage($key);
                if ($image2->isReady()) {
                    $self->init($image, $image2);
                    return 1;
                } else {
                    $image->setImage($image2->getImage());
                }
            }
        }
        return 0;
}


# throws Exception
sub init {
    my ($self, $image, $image2) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::init');
        $image->init($image2->getImage());
}


# throws Exception
sub creatImage {
    my ($self, $key) = @_;
    return $self->SUPER::creatImage(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::creatImage');
        my $inputStream = $self->{resourceUtil}->getResourceAsStream($key);
        my $image = ($java::lang::Object::jloaded{'org::allbinary::image::ImageFactory'} // java::lang::Object::jload('org::allbinary::image::ImageFactory'))->getInstance()->createImageFromInputStream($inputStream);
        $image->setName($key);
        return $image;
}


# throws Exception
sub get {
    my ($self, $caller, $width, $height) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::get');
        my $foundIndex = $self->getIndexWH($width, $height);
        my $image = $self->getFromAvailable($foundIndex, $width, $height);
        if (java::lang::Object::jsame($image, ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')))
            ) {
            $self->{volume} = (((($self->{volume} + ((((($width * $height) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
            if ($self->{volume} > 32000) {
                $self->{tsUtil}->gc();
                $self->{volume} = 0;
            }
            $image = $self->createImage($caller, $width, $height);
            if ($self->{nextIndex} > ((((scalar(@{$self->{widths}}) - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                if ($foundIndex == -1) {
                    $foundIndex = $self->{nextIndex};
                    $self->{widths}->[$self->{nextIndex}] = $width;
                    $self->{heights}->[$self->{nextIndex}] = $height;
                    (++$self->{nextIndex} > 2147483647 && ($self->{nextIndex} = -2147483648));
                }
                $self->{listOfList}->[$foundIndex]->add($image);
            }
        }
        return $image;
}


# throws Exception
sub getWithKey {
    my ($self, $key) = @_;
    return $self->SUPER::getWithKey(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getWithKey');
        my $image = $self->getImage($key);
        if (java::lang::Object::jsame($image, ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')))
            ) {
            my $inputStream = undef;
            try {
                $image = $self->createImageFromInputStream($key, $inputStream);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $self->{logUtil}->put("Exception: Trying Again After GC", $self, $self->{commonStrings}->{GET}, $e);
                $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("InputStream: ")->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($inputStream))), $self, $self->{commonStrings}->{GET});
                $self->{tsUtil}->gc();
                $self->{tsUtil}->gc();
                $self->{logUtil}->putF(($java::lang::Object::jloaded{'org::allbinary::system::Memory'} // java::lang::Object::jload('org::allbinary::system::Memory'))->getInfo(), $self, $self->{commonStrings}->{GET});
                'java::lang::Thread'->sleep(100);
                $image = $self->createImageFromInputStream($key, $inputStream);
                } else { die $jexception; }
        }
            $self->{hashtable}->put($key, $image);
        }
        return $image;
}


sub getIndex {
    my ($self, $key) = @_;
    return $self->SUPER::getIndex(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getIndex');
        my $gdResources = ($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDResources'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDResources'))->getInstance();
        my $resourceStringArray = $gdResources->{resourceStringArray};
        my $size = scalar(@{$resourceStringArray});
        for (my $index = 0; $index < $size; $index++) {
            if (java::lang::Object::jsame($resourceStringArray->[$index], $key)
            ) {
                return $index;
            }
        }
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("unable to find key: ")->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($key))), $self, $self->{commonStrings}->{RUN});
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub createImageFromInputStream {
    my ($self, $key, $inputStream) = @_;
    return $self->SUPER::createImageFromInputStream(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::createImageFromInputStream');
        my $gdLazyResources = ($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDLazyResources'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDLazyResources'))->getInstance();
        my $resourceStringArray = $gdLazyResources->{requiredResourcesBeforeLoadingArray};
        my $size = scalar(@{$resourceStringArray});
        for (my $index = 0; $index < $size; $index++) {
            if (java::lang::Object::jsame($key, $resourceStringArray->[$index])
            ) {
                return $self->creatImage($key);
            }
        }
        $self->runTask();
        my $index = $self->getIndex($key);
        my $width = $gdLazyResources->{imageResourceWidthArray}->[$index];
        my $height = $gdLazyResources->{imageResourceHeightArray}->[$index];
        my $image = $self->createImageLater($key, $width, $height);
        {; # synchronized ($self->{lock})
            $self->{loadList}->add($image);
        }
        return $image;
}


# throws Exception
sub createImageLater {
    my ($self, $key, $width, $height) = @_;
    return $self->SUPER::createImageLater(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::createImageLater');
        return ($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createImageLater($key, $width, $height);
}


sub getAssociated {
    my ($self, $lazyImageRotationAnimation) = @_;
    return $self->SUPER::getAssociated(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::animation::image::LazyImageRotationAnimation'))) && __PACKAGE__->can('SUPER::getAssociated');
        my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        {; # synchronized ($self->{lock})
            my $lazyImageRotationAnimation2 = undef;
            my $size = $self->{loadAfterList}->size();
            for (my $index = 0; $index < $size; $index++) {
                $lazyImageRotationAnimation2 = $self->{loadAfterList}->get($index);
                if ($lazyImageRotationAnimation2->{instanceId} == $lazyImageRotationAnimation->{instanceId}) {
                    $list->add($lazyImageRotationAnimation2);
                }
            }
            my $size2 = $list->size();
            for (my $index = 0; $index < $size2; $index++) {
                $self->{loadAfterList}->remove($list->get($index));
            }
        }
        return $list;
}


sub add {
    my ($self, $lazyImageRotationAnimation) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::animation::image::LazyImageRotationAnimation'))) && __PACKAGE__->can('SUPER::add');
        {; # synchronized ($self->{lock})
            $self->{loadAfterList}->add($lazyImageRotationAnimation);
        }
}


# throws Exception
sub insertFirst {
    my ($self, $lazyImageRotationAnimation) = @_;
    return $self->SUPER::insertFirst(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::animation::image::LazyImageRotationAnimation'))) && __PACKAGE__->can('SUPER::insertFirst');
        if ($self->{loadNowList}->contains($lazyImageRotationAnimation)) {
        } else {
            {; # synchronized ($self->{lock})
                $self->{loadNowList}->add($lazyImageRotationAnimation);
                $self->{loadAfterList}->remove($lazyImageRotationAnimation);
            }
        }
        $self->runTask();
}


sub progressEnded {
    my ($self) = @_;
    return $self->SUPER::progressEnded(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::progressEnded');
        $self->{progressEnded} = 1;
}


# throws Exception
sub runTask {
    my ($self) = @_;
    return $self->SUPER::runTask(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::runTask');
        $self->{processor}->process();
}


sub initProgress {
    my ($self) = @_;
    return $self->SUPER::initProgress(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initProgress');
        if ($self->{firstTime}) {
            $self->{firstTime} = 0;
        }
}


sub isLazy {
    my ($self) = @_;
    return $self->SUPER::isLazy(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isLazy');
        return 1;
}
{
    package org::allbinary::image::NotHTMLProcessor;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use Time::HiRes ();
    use parent -norequire,'org::allbinary::canvas::Processor';
    

    sub new {
        my ($class) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub process {
        my ($self) = @_;
        return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
            $self->{jouter}->{concurrentImageLoadingProcessor}->runTask();
    }
    }

{
    package org::allbinary::image::NotHTMLEndProcessor;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use Time::HiRes ();
    use parent -norequire,'org::allbinary::canvas::Processor';
    

    sub new {
        my ($class) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub process {
        my ($self) = @_;
        return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
            my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
            $progressCanvas->endIfPaintedSinceStart();
    }
    }

{
    package org::allbinary::image::HTMLEndProcessor;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use Time::HiRes ();
    use parent -norequire,'org::allbinary::canvas::Processor';
    

    sub new {
        my ($class) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub process {
        my ($self) = @_;
        return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
            my $size = $self->{jouter}->{gdResources}->{currentLayoutRequiredTotal};
            if ($size == 0) {
                my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
                $progressCanvas->endIfPaintedSinceStart();
            } elsif ($self->{jouter}->{totalLoaded} > int($size / 12)) {
                my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
                $progressCanvas->endIfPaintedSinceStart();
                $self->{jouter}->{endProcessor} = do { local $java::lang::Object::jouter = $self->{jouter}; 'org::allbinary::image::NotHTMLEndProcessor'->new() };
            }
    }
    }

{
    package org::allbinary::image::FirstProcessor;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use Time::HiRes ();
    use parent -norequire,'org::allbinary::canvas::Processor';
    

    sub new {
        my ($class) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub process {
        my ($self) = @_;
        return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
            $self->{jouter}->firstProcess();
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::InputStream ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::animation::image::LazyImageRotationAnimation ();
# lazy: use org::allbinary::canvas::GameGlobalsFactory ();
use org::allbinary::canvas::Processor ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::data::resource::ResourceUtil ();
# lazy: use org::allbinary::game::canvas::ABToGBUtil ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
# lazy: use org::allbinary::game::gd::resource::GDLazyResources ();
# lazy: use org::allbinary::game::gd::resource::GDResources ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::system::Memory ();
# lazy: use org::allbinary::thread::BaseImageLoadingProcessor ();
# lazy: use org::allbinary::thread::ConcurrentImageLoadingProcessor ();
# lazy: use org::allbinary::thread::SynchObject ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::ABSystemWrapper ();
use org::allbinary::image::ImageCacheBase ();
use java::lang::Thread ();
# lazy: use org::allbinary::image::ImageFactory ();

1;

