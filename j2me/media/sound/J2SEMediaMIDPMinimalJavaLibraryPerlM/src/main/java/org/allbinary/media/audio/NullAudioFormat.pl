# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::media::audio::NullAudioFormat;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $NULL_AUDIO_FORMAT, 'java::lang::LazyStatic', sub { 'javax::sound::sampled::AudioFormat'->new(($javax::sound::sampled::AudioFormat::Encoding // java::lang::Object::jstatic('javax::sound::sampled::AudioFormat', 'Encoding'))->{PCM_UNSIGNED}, 0.0, 0, 0, 0, 0.0, 0) };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::sound::sampled::AudioFormat ();

1;

