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

package org::allbinary::image::ImageTypeUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::image::ImageTypeUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{PNG} = "png";
    $self->{JPG} = "jpg";
    $self->{GIF} = "gif";
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{list}->add($self->{JPG});
        $self->{list}->add($self->{GIF});
        $self->{list}->add($self->{PNG});
    return $self;
}


sub isSupported {
    my ($self, $mediaFileType) = @_;
        $mediaFileType = lc($mediaFileType);
        for (my $index = (((($self->{list}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $name = $self->{list}->get($index);
            if (($mediaFileType cmp $name) == 0) {
                return 1;
            }
        }
        return 0;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::image::ImageTypeUtil::SINGLETON;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

