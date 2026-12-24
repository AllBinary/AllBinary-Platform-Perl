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

package org::allbinary::media::image::comparison::motion::MotionRectanglesImageInputOutput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::media::image::io::ImageIOInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{NUMBER_OF_IMAGES} = 1;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub save_j1 {
    my ($self, $frame) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        my $motionRectanglesResultsFrameCacheable = (($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::motion::AllMotionRectanglesResultsCacheSingleton'} // java::lang::Object::jload('org::allbinary::media::image::comparison::motion::AllMotionRectanglesResultsCacheSingleton'))->getInstance())->get($frame);
        if (defined($motionRectanglesResultsFrameCacheable)) {
            my $motionRectangles = $motionRectanglesResultsFrameCacheable->getMotionRectangles();
            $self->save($motionRectangles, $frame);
            $motionRectanglesResultsFrameCacheable = (($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::motion::ConsolidatedMotionRectanglesResultsCacheSingleton'} // java::lang::Object::jload('org::allbinary::media::image::comparison::motion::ConsolidatedMotionRectanglesResultsCacheSingleton'))->getInstance())->get($frame);
            $motionRectangles = $motionRectanglesResultsFrameCacheable->getMotionRectangles();
            $self->save($motionRectangles, $frame);
            $motionRectanglesResultsFrameCacheable = (($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::motion::ConstrainedMotionRectanglesResultsCacheSingleton'} // java::lang::Object::jload('org::allbinary::media::image::comparison::motion::ConstrainedMotionRectanglesResultsCacheSingleton'))->getInstance())->get($frame);
            $motionRectangles = $motionRectanglesResultsFrameCacheable->getMotionRectangles();
            $self->save($motionRectangles, $frame);
        } else {
            $self->{logUtil}->putF("No Motion Rectangle Results for Frame: " . ($frame // 'null'), $self, $commonStrings->{SAVE});
        }
}


# throws Exception
sub save_j2 {
    my ($self, $motionRectangles, $frame) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        my $filePathStringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $filePathStringBuffer->append(($org::allbinary::input::automation::ImageOutputData::SAVE_PATH // java::lang::Object::jstatic('org::allbinary::input::automation::ImageOutputData', 'SAVE_PATH')));
        $filePathStringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::java::number::LongUtil'} // java::lang::Object::jload('org::allbinary::logic::java::number::LongUtil'))->fillIn(("" . ($frame))));
        $filePathStringBuffer->append("_");
        $filePathStringBuffer->append($motionRectangles->getName());
        my $filePathStringBuffer1 = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $filePathStringBuffer1->append(java::lang::Object::jstring($filePathStringBuffer));
        $filePathStringBuffer1->append("_1");
        $filePathStringBuffer1->append(($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaDataFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaDataFactory'))->getInstance()->{JPG}->getExtension());
        my $filePathStringBuffer2 = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $filePathStringBuffer2->append(java::lang::Object::jstring($filePathStringBuffer));
        $filePathStringBuffer2->append("_2");
        $filePathStringBuffer2->append(($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaDataFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaDataFactory'))->getInstance()->{JPG}->getExtension());
        my $filePathStringBuffer3 = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $filePathStringBuffer3->append(java::lang::Object::jstring($filePathStringBuffer));
        $filePathStringBuffer3->append(($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaDataFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaDataFactory'))->getInstance()->{JPG}->getExtension());
        $self->{logUtil}->putF("Motion Image File Path 1: " . (java::lang::Object::jstring($filePathStringBuffer1) // 'null'), $self, $commonStrings->{SAVE});
        $self->{logUtil}->putF("Motion Image File Path 2: " . (java::lang::Object::jstring($filePathStringBuffer2) // 'null'), $self, $commonStrings->{SAVE});
        $self->{logUtil}->putF("Motion Image File Path 2: " . (java::lang::Object::jstring($filePathStringBuffer3) // 'null'), $self, $commonStrings->{SAVE});
        my $bufferedImageCacheables = [(undef) x ($self->{NUMBER_OF_IMAGES})];
        my $imageComparisonInfo = $motionRectangles->getImageComparisonResult();
        my $originalBufferedImage = $imageComparisonInfo->getBufferedImages()->[0];
        my $bufferedImageInfo = ($java::lang::Object::jloaded{'org::allbinary::media::image::cache::BufferedImageInfoFactory'} // java::lang::Object::jload('org::allbinary::media::image::cache::BufferedImageInfoFactory'))->getInstance($imageComparisonInfo->{imageWidth}, $imageComparisonInfo->{imageHeight}, $originalBufferedImage->getType());
        my $poolInterface = ($java::lang::Object::jloaded{'org::allbinary::media::image::cache::BufferedImagePoolSingleton'} // java::lang::Object::jload('org::allbinary::media::image::cache::BufferedImagePoolSingleton'))->getInstance();
        for (my $index = 0; $index < $self->{NUMBER_OF_IMAGES}; $index++) {
            $bufferedImageCacheables->[$index] = $poolInterface->remove($bufferedImageInfo);
        }
        $bufferedImageCacheables->[0]->getBufferedImage()->setData($imageComparisonInfo->getBufferedImages()->[1]->getData());
        if ($self->{NUMBER_OF_IMAGES} > 1) {
            $bufferedImageCacheables->[1]->getBufferedImage()->setData($imageComparisonInfo->getBufferedImages()->[1]->getData());
        }
        my $bufferedImageGraphicsArray = undef;
        $bufferedImageGraphicsArray = [(undef) x ($self->{NUMBER_OF_IMAGES})];
        for (my $index = 0; $index < $self->{NUMBER_OF_IMAGES}; $index++) {
            $bufferedImageGraphicsArray->[$index] = $bufferedImageCacheables->[$index]->getBufferedImage()->getGraphics();
        }
        my $rectangelList = $motionRectangles->getVector();
        my $size = $rectangelList->size();
        for (my $index2 = 0; $index2 < $size; $index2++) {
            my $motionRectangle = $rectangelList->get($index2);
            my $rectangle = $motionRectangle->getRectangle();
            for (my $index = 0; $index < $self->{NUMBER_OF_IMAGES}; $index++) {
                $bufferedImageGraphicsArray->[$index]->setColor(($java::awt::Color::ORANGE // java::lang::Object::jstatic('java::awt::Color', 'ORANGE')));
                $bufferedImageGraphicsArray->[$index]->drawRect($rectangle->{x}, $rectangle->{y}, $rectangle->{width}, $rectangle->{height});
            }
        }
        my $imagePersistanceUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImagePersistanceUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImagePersistanceUtil'))->getInstance();
        if ($self->{NUMBER_OF_IMAGES} > 1) {
            $imagePersistanceUtil->saveWithImageIO(java::lang::Object::jstring($filePathStringBuffer1), $bufferedImageCacheables->[1]->getBufferedImage());
        }
        $imagePersistanceUtil->saveWithImageIO(java::lang::Object::jstring($filePathStringBuffer2), $bufferedImageCacheables->[0]->getBufferedImage());
        if ($self->{NUMBER_OF_IMAGES} > 2) {
            $imagePersistanceUtil->saveWithImageIO(java::lang::Object::jstring($filePathStringBuffer3), $bufferedImageCacheables->[2]->getBufferedImage());
        }
}

sub save {
    my ($invocant, @arguments) = @_;
    return save_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return save_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method save takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
# use java::awt::Graphics ();
# use java::awt::Rectangle ();
# use java::awt::Color ();
# use java::awt::image::BufferedImage ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::input::automation::ImageOutputData ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::java::number::LongUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::util::cache::AutomaticCacheInterface ();
# lazy: use org::allbinary::logic::util::cache::PoolInterface ();
# lazy: use org::allbinary::logic::visual::media::MediaDataFactory ();
# lazy: use org::allbinary::media::image::ImagePersistanceUtil ();
# lazy: use org::allbinary::media::image::cache::BufferedImageCacheable ();
# lazy: use org::allbinary::media::image::cache::BufferedImageInfo ();
# lazy: use org::allbinary::media::image::cache::BufferedImageInfoFactory ();
# lazy: use org::allbinary::media::image::cache::BufferedImagePoolSingleton ();
# lazy: use org::allbinary::media::image::comparison::ImageComparisonResult ();
use org::allbinary::media::image::io::ImageIOInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::media::image::comparison::motion::AllMotionRectanglesResultsCacheSingleton ();
# lazy: use org::allbinary::media::image::comparison::motion::ConsolidatedMotionRectanglesResultsCacheSingleton ();
# lazy: use org::allbinary::media::image::comparison::motion::ConstrainedMotionRectanglesResultsCacheSingleton ();

1;

