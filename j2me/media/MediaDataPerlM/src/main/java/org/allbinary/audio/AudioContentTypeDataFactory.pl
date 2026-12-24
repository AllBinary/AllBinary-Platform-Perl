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

package org::allbinary::audio::AudioContentTypeDataFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::audio::AudioContentTypeDataFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{MIME_AUDIO_TONE} = ($java::lang::Object::jloaded{'org::allbinary::audio::AudioContentTypeData'} // java::lang::Object::jload('org::allbinary::audio::AudioContentTypeData'))->new("audio/x-tone-seq");
    $self->{MIME_AUDIO_AMR} = ($java::lang::Object::jloaded{'org::allbinary::audio::AudioContentTypeData'} // java::lang::Object::jload('org::allbinary::audio::AudioContentTypeData'))->new("audio/amr");
    $self->{MIME_AUDIO_AMR_WB} = ($java::lang::Object::jloaded{'org::allbinary::audio::AudioContentTypeData'} // java::lang::Object::jload('org::allbinary::audio::AudioContentTypeData'))->new("audio/amr-wb");
    $self->{MIME_AUDIO_WAV} = ($java::lang::Object::jloaded{'org::allbinary::audio::AudioContentTypeData'} // java::lang::Object::jload('org::allbinary::audio::AudioContentTypeData'))->new("audio/x-wav");
    $self->{MIME_AUDIO_MIDI} = ($java::lang::Object::jloaded{'org::allbinary::audio::AudioContentTypeData'} // java::lang::Object::jload('org::allbinary::audio::AudioContentTypeData'))->new("audio/midi");
    $self->{MIME_AUDIO_SP_MIDI} = ($java::lang::Object::jloaded{'org::allbinary::audio::AudioContentTypeData'} // java::lang::Object::jload('org::allbinary::audio::AudioContentTypeData'))->new("audio/sp-midi");
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::audio::AudioContentTypeDataFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::audio::AudioContentTypeData ();

1;

