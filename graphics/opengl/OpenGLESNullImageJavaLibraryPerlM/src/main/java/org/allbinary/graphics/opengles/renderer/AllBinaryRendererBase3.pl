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

package org::allbinary::graphics::opengles::renderer::AllBinaryRendererBase3;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub update {
    my ($self, $gl) = @_;
        while ($self->{list}->size() > 0) {
            my $openGLESImage = $self->{list}->removeAt(0);
            if (defined($openGLESImage)) {
                $openGLESImage->set($gl);
            }
        }
}


sub add {
    my ($self, $image) = @_;
        $self->{list}->add($image);
}

use java::lang::Object ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::image::opengles::OpenGLESImage ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

