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

package org::allbinary::media::image::comparison::ComparisonImageInputOutput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::media::image::io::ImageIOInterface';

our $ROOT_NAME = "_Changed_";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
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
        if ($frame > 0) {
            my $imageComparisonResultFrameCacheable = (($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::ImageComparisonResultCacheSingleton'} // java::lang::Object::jload('org::allbinary::media::image::comparison::ImageComparisonResultCacheSingleton'))->getInstance())->get($frame);
            if (defined($imageComparisonResultFrameCacheable)) {
                my $imageComparisonResult = $imageComparisonResultFrameCacheable->getImageComparisonResult();
                $self->save($imageComparisonResult, $imageComparisonResultFrameCacheable->getFrame());
            } else {
                $self->{logUtil}->putF("Comparison Results Not Available for Output: " . ($frame // 'null'), $self, $commonStrings->{SAVE});
            }
        } else {
            $self->{logUtil}->putF("No Comparison Results: for first frame: " . ($frame // 'null'), $self, $commonStrings->{SAVE});
        }
}


# throws Exception
sub save_j2 {
    my ($self, $imageComparisonResult, $frame) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        my $filePathStringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $filePathStringBuffer->append(($org::allbinary::input::automation::ImageOutputData::SAVE_PATH // java::lang::Object::jstatic('org::allbinary::input::automation::ImageOutputData', 'SAVE_PATH')));
        $filePathStringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::java::number::LongUtil'} // java::lang::Object::jload('org::allbinary::logic::java::number::LongUtil'))->fillIn(("" . ($frame))));
        $filePathStringBuffer->append($org::allbinary::media::image::comparison::ComparisonImageInputOutput::ROOT_NAME);
        my $filePathStringBuffer1 = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $filePathStringBuffer1->append(java::lang::Object::jstring($filePathStringBuffer));
        $filePathStringBuffer1->append("_1");
        $filePathStringBuffer1->append(($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaDataFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaDataFactory'))->getInstance()->{JPG}->getExtension());
        my $filePath1 = java::lang::Object::jstring($filePathStringBuffer1);
        my $filePathStringBuffer2 = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $filePathStringBuffer2->append(java::lang::Object::jstring($filePathStringBuffer));
        $filePathStringBuffer2->append("_2");
        $filePathStringBuffer2->append(($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaDataFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaDataFactory'))->getInstance()->{JPG}->getExtension());
        my $filePath2 = java::lang::Object::jstring($filePathStringBuffer2);
        my $bufferedImageCacheables = ($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::ChangedPixelsUtil'} // java::lang::Object::jload('org::allbinary::media::image::comparison::ChangedPixelsUtil'))->generateBufferedImageChacheables($imageComparisonResult);
        $self->{logUtil}->putF("Comparison Image File Path 1: " . ($filePath1 // 'null'), $self, $commonStrings->{SAVE});
        $self->{logUtil}->putF("Comparison Image File Path 2: " . ($filePath2 // 'null'), $self, $commonStrings->{SAVE});
        my $bufferedImageArray = [(undef) x (2)];
        $bufferedImageArray->[0] = $bufferedImageCacheables->[0]->getBufferedImage();
        $bufferedImageArray->[1] = $bufferedImageCacheables->[1]->getBufferedImage();
        my $imagePersistanceUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImagePersistanceUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImagePersistanceUtil'))->getInstance();
        $imagePersistanceUtil->saveWithImageIO($filePath1, $bufferedImageArray->[0]);
        $imagePersistanceUtil->saveWithImageIO($filePath2, $bufferedImageArray->[1]);
}

sub save {
    my ($invocant, @arguments) = @_;
    return save_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return save_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method save takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
# use java::awt::image::BufferedImage ();
use org::allbinary::input::automation::ImageOutputData ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::java::number::LongUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::util::cache::AutomaticCacheInterface ();
# lazy: use org::allbinary::logic::visual::media::MediaDataFactory ();
# lazy: use org::allbinary::media::image::ImagePersistanceUtil ();
# lazy: use org::allbinary::media::image::cache::BufferedImageCacheable ();
use org::allbinary::media::image::io::ImageIOInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::media::image::comparison::ImageComparisonResultCacheSingleton ();
# lazy: use org::allbinary::media::image::comparison::ChangedPixelsUtil ();

1;

