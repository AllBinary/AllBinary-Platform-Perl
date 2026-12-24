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

package org::allbinary::input::media::image::capture::CapturedImageInputOutput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::media::image::io::ImageIOInterface';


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
        my $capturedBufferedImageCacheable = ((($java::lang::Object::jloaded{'org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton'} // java::lang::Object::jload('org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton'))->getInstance())->get($frame));
        $self->{logUtil}->putF(("Saving: " . (java::lang::Object::jstring($capturedBufferedImageCacheable) // 'null')), $self, $commonStrings->{SAVE});
        $self->save($capturedBufferedImageCacheable->getBufferedImage(), $frame);
}


sub save_j2 {
    my ($self, $bufferedImage, $frame) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        my $imageUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageUtil'))->getInstance();
        my $filePathStringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $filePathStringBuffer->append(($org::allbinary::input::automation::ImageOutputData::SAVE_PATH // java::lang::Object::jstatic('org::allbinary::input::automation::ImageOutputData', 'SAVE_PATH')));
        $filePathStringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::java::number::LongUtil'} // java::lang::Object::jload('org::allbinary::logic::java::number::LongUtil'))->fillIn(("" . ($frame))));
        $filePathStringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaDataFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaDataFactory'))->getInstance()->{JPG}->getExtension());
        my $filePath = java::lang::Object::jstring($filePathStringBuffer);
        $self->{logUtil}->putF(("Image File Path: " . ($filePath // 'null') . ($imageUtil->toString($bufferedImage) // 'null')), $self, $commonStrings->{SAVE});
        my $imagePersistanceUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImagePersistanceUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImagePersistanceUtil'))->getInstance();
        $imagePersistanceUtil->saveWithImageIO($filePath, $bufferedImage);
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
# lazy: use org::allbinary::media::image::ImageUtil ();
# lazy: use org::allbinary::media::image::cache::BufferedImageFrameCacheable ();
use org::allbinary::media::image::io::ImageIOInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton ();

1;

