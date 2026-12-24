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

package org::allbinary::media::image::ImageProcessorInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{bufferedImageArray} = undef unless exists $self->{bufferedImageArray};
    $self->{files} = undef unless exists $self->{files};
}


sub new {
    my ($class, $files, $bufferedImageArray) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        # super(...) made $self above
        $self->{bufferedImageArray} = $bufferedImageArray;
        $self->{files} = $files;
    return $self;
}


sub getBufferedImageArray {
    my ($self) = @_;
        return $self->{bufferedImageArray};
}


sub getFiles {
    my ($self) = @_;
        return $self->{files};
}

use java::lang::Object ();
# use java::awt::image::BufferedImage ();
use java::io::File ();

1;

