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

package org::allbinary::input::automation::module::TestInputAutomationWorker;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{captureWorker} = undef unless exists $self->{captureWorker};
    $self->{imageComparisonWorker} = undef unless exists $self->{imageComparisonWorker};
    $self->{motionRectanglesWorker} = undef unless exists $self->{motionRectanglesWorker};
    $self->{changedPixelsImageComparisonResultsWorker} = undef unless exists $self->{changedPixelsImageComparisonResultsWorker};
    $self->{saveMotionRectanglesAsImagesWorker} = undef unless exists $self->{saveMotionRectanglesAsImagesWorker};
    $self->{moveMouseToFirstMotionRectanglesResultsWorker} = undef unless exists $self->{moveMouseToFirstMotionRectanglesResultsWorker};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{captureWorker} = ($java::lang::Object::jloaded{'org::allbinary::input::media::image::capture::ScreenCaptureImagesWorker'} // java::lang::Object::jload('org::allbinary::input::media::image::capture::ScreenCaptureImagesWorker'))->new();
        $self->{changedPixelsImageComparisonResultsWorker} = ($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::SaveImageComparisonWorker'} // java::lang::Object::jload('org::allbinary::media::image::comparison::SaveImageComparisonWorker'))->new();
        $self->{saveMotionRectanglesAsImagesWorker} = ($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::motion::SaveMotionRectanglesResultsWorker'} // java::lang::Object::jload('org::allbinary::media::image::comparison::motion::SaveMotionRectanglesResultsWorker'))->new();
        $self->{moveMouseToFirstMotionRectanglesResultsWorker} = ($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::motion::TestInputForMotionRectanglesResultsWorker'} // java::lang::Object::jload('org::allbinary::media::image::comparison::motion::TestInputForMotionRectanglesResultsWorker'))->new();
        $self->{motionRectanglesWorker}->addListenerInterface($self->{saveMotionRectanglesAsImagesWorker});
        $self->{motionRectanglesWorker}->addListenerInterface($self->{moveMouseToFirstMotionRectanglesResultsWorker});
        $self->{imageComparisonWorker}->addListenerInterface($self->{changedPixelsImageComparisonResultsWorker});
        $self->{imageComparisonWorker}->addListenerInterface($self->{motionRectanglesWorker});
        $self->{captureWorker}->addListenerInterface($self->{imageComparisonWorker});
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::input::media::image::capture::ScreenCaptureImagesWorker ();
# lazy: use org::allbinary::media::image::comparison::ImageComparisonWorker ();
# lazy: use org::allbinary::media::image::comparison::SaveImageComparisonWorker ();
# lazy: use org::allbinary::media::image::comparison::motion::MotionRectanglesWorker ();
# lazy: use org::allbinary::media::image::comparison::motion::SaveMotionRectanglesResultsWorker ();
# lazy: use org::allbinary::media::image::comparison::motion::TestInputForMotionRectanglesResultsWorker ();

1;

