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

package org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $uploadMedia = undef;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{readerFileTypesHashMap} = undef unless exists $self->{readerFileTypesHashMap};
    $self->{writerFileTypesHashMap} = undef unless exists $self->{writerFileTypesHashMap};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{readerFileTypesHashMap} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $self->{writerFileTypesHashMap} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->toHashMap();
        my $set = $hashMap->keySet();
        my $mediaDataNameArray = $set->toArray();
        my $size = scalar(@{$mediaDataNameArray});
        for (my $index = 0; $index < $size; $index++) {
            my $mediaDataName = $mediaDataNameArray->[$index];
            my $mediaData = $hashMap->get($mediaDataName);
            $self->{readerFileTypesHashMap}->put($mediaData->getName(), $mediaData->getType());
        }
        my $mediaIOUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaIOUtil'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaIOUtil'))->getInstance();
        my $RESIZABLE_MEDIA = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaTypeData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaTypeData'))->getInstance()->{RESIZABLE_MEDIA};
        my $readerFileTypes = $mediaIOUtil->getReaderFormatNames();
        for (my $index = 0; $index < scalar(@{$readerFileTypes}); $index++) {
            $self->{readerFileTypesHashMap}->put($readerFileTypes->[$index], $RESIZABLE_MEDIA);
        }
        my $writerFileTypes = $mediaIOUtil->getWriterFormatNames();
        for (my $index = 0; $index < scalar(@{$writerFileTypes}); $index++) {
            $self->{writerFileTypesHashMap}->put($writerFileTypes->[$index], $RESIZABLE_MEDIA);
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPREQUEST})) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Supported Media Readers: ");
            $stringBuffer->append(java::lang::Object::jstring($self->{readerFileTypesHashMap}));
            $stringBuffer->append(" Writers: ");
            $stringBuffer->append(java::lang::Object::jstring($self->{writerFileTypesHashMap}));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
    return $self;
}


sub getInstance {
    my ($class) = @_;
        if (!defined($org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton::uploadMedia)) {
            $org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton::uploadMedia = 'org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton'->new();
        }
        return $org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton::uploadMedia;
}


sub isReaderSupported {
    my ($self, $mediaFileType) = @_;
        return $self->{readerFileTypesHashMap}->containsKey($mediaFileType);
}


sub isWriterSupported {
    my ($self, $mediaFileType) = @_;
        return $self->{readerFileTypesHashMap}->containsKey($mediaFileType);
}


sub isSupported {
    my ($self, $mediaFileType) = @_;
        return $self->isReaderSupported($mediaFileType) && $self->isWriterSupported($mediaFileType);
}


sub isMedia_j2 {
    my ($self, $mediaFileType, $aMediaType) = @_;
        return $self->isReaderMedia($mediaFileType, $aMediaType) && $self->isWriterMedia($mediaFileType, $aMediaType);
}


sub isReaderMedia {
    my ($self, $mediaFileType, $aMediaType) = @_;
        return $self->isMedia($mediaFileType, $aMediaType, $self->{readerFileTypesHashMap});
}


sub isWriterMedia {
    my ($self, $mediaFileType, $aMediaType) = @_;
        return $self->isMedia($mediaFileType, $aMediaType, $self->{writerFileTypesHashMap});
}


sub isMedia_j3 {
    my ($self, $mediaFileType, $aMediaType, $hashMap) = @_;
        if ($hashMap->containsKey($mediaFileType)) {
            my $mediaType = $hashMap->get($mediaFileType);
            if (($mediaType cmp $aMediaType) == 0) {
                return 1;
            } else {
                return 0;
            }
        } else {
            return 0;
        }
}

sub isMedia {
    my ($invocant, @arguments) = @_;
    return isMedia_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return isMedia_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method isMedia takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::util::HashMap ();
use java::util::Set ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::visual::media::MediaData ();
# lazy: use org::allbinary::logic::visual::media::MediaIOUtil ();
# lazy: use org::allbinary::logic::visual::media::MediaTypeData ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

