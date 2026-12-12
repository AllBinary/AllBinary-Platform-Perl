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

package org::allbinary::ag::weapon::media::audio::ExplosionBasicSound;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::audio::CompositeSound';

tie our $soundInterface, 'java::lang::LazyStatic', sub { 'org::allbinary::ag::weapon::media::audio::ExplosionBasicSound'->new() };


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new("resource:/wav/explosion.wav");
        # super(...) made $self above
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::ag::weapon::media::audio::ExplosionBasicSound::soundInterface;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::media::audio::CompositeSound ();
# lazy: use org::allbinary::media::audio::Sound ();

1;

