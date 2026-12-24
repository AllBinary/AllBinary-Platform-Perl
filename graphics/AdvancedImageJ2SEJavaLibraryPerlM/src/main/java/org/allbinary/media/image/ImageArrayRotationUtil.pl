# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::media::image::ImageArrayRotationUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImageArrayRotationUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{TOTAL_ANGLE} = "totalAngle: ";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImageArrayRotationUtil::instance;
}


# throws IOException
sub process {
    my ($self, $imageProcessorInput, $input, $visitor) = @_;
        my $totalAngle = undef;
        if (($input // "\x{110000}") eq ($self->{commonStrings}->{UP} // "\x{110000}")) {
            $totalAngle = ("" . (-90));
        } elsif (($input // "\x{110000}") eq ($self->{commonStrings}->{DOWN} // "\x{110000}")) {
            $totalAngle = ("" . (90));
        } else {
            $totalAngle = ("" . ($input));
        }
        my $generatedBufferedImage = undef;
        my $bufferedImageArray = $imageProcessorInput->getBufferedImageArray();
        for (my $index = 0; $index < scalar(@{$bufferedImageArray}); $index++) {
            $self->{logUtil}->putF(($self->{TOTAL_ANGLE} // 'null') . ($totalAngle // 'null'), $self, $self->{commonStrings}->{RUN});
            $generatedBufferedImage = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageJ2SERotationUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageJ2SERotationUtil'))->getInstance()->getRotatedImage(do { my $jc = $bufferedImageArray->[$index]; $jc }, int($totalAngle // java::lang::Object::jnpe()));
            $visitor->visit($generatedBufferedImage, $input, $index);
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::awt::image::BufferedImage ();
# use java::io::IOException ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::media::image::ImageJ2SERotationUtil ();

1;

