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

package org::allbinary::input::media::image::InputImageIOInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getInstance {
    my ($class, $imageType) = @_;
        if (java::lang::Object::jsame($imageType, ($org::allbinary::input::media::image::InputImageType::CAPTURE // java::lang::Object::jstatic('org::allbinary::input::media::image::InputImageType', 'CAPTURE')))
            ) {
            return ($java::lang::Object::jloaded{'org::allbinary::input::media::image::capture::CapturedImageInputOutput'} // java::lang::Object::jload('org::allbinary::input::media::image::capture::CapturedImageInputOutput'))->new();
        } elsif (java::lang::Object::jsame($imageType, ($org::allbinary::input::media::image::InputImageType::COMPARISON // java::lang::Object::jstatic('org::allbinary::input::media::image::InputImageType', 'COMPARISON')))
            ) {
            return ($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::ComparisonImageInputOutput'} // java::lang::Object::jload('org::allbinary::media::image::comparison::ComparisonImageInputOutput'))->new();
        } elsif (java::lang::Object::jsame($imageType, ($org::allbinary::input::media::image::InputImageType::MOTION // java::lang::Object::jstatic('org::allbinary::input::media::image::InputImageType', 'MOTION')))
            ) {
            return ($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::motion::MotionRectanglesImageInputOutput'} // java::lang::Object::jload('org::allbinary::media::image::comparison::motion::MotionRectanglesImageInputOutput'))->new();
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "No ImageIOInterface for: " . (java::lang::Object::jstring($imageType) // 'null'));
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::input::media::image::capture::CapturedImageInputOutput ();
# lazy: use org::allbinary::media::image::comparison::ComparisonImageInputOutput ();
# lazy: use org::allbinary::media::image::comparison::motion::MotionRectanglesImageInputOutput ();
# lazy: use org::allbinary::media::image::io::ImageIOInterface ();
use org::allbinary::input::media::image::InputImageType ();

1;

