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

package org::allbinary::logic::visual::media::MediaDataFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::visual::media::MediaDataFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{AVI} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("avi");
    $self->{BMP} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("bmp");
    $self->{CEL} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("cel");
    $self->{FITS} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("fits");
    $self->{FLI} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("fli");
    $self->{GBR} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("gbr");
    $self->{GIF} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("gif");
    $self->{GIH} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("gih");
    $self->{JPG} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("jpg");
    $self->{PIX} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("pix");
    $self->{PNG} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("png");
    $self->{PNM} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("pnm");
    $self->{PSD} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("psd");
    $self->{PSP} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("psp");
    $self->{PS} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("ps");
    $self->{SGI} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("SGI");
    $self->{SWF} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("swf");
    $self->{TGA} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("tga");
    $self->{TIFF} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("tiff");
    $self->{WMF} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaData'))->new("wmf");
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::visual::media::MediaDataFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::visual::media::MediaData ();

1;

