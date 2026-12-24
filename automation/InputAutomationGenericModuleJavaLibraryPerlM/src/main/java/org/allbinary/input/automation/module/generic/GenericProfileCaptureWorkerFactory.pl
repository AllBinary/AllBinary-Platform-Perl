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

package org::allbinary::input::automation::module::generic::GenericProfileCaptureWorkerFactory;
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
    my ($class, $genericProfile) = @_;
        my $vector = $genericProfile->getGenericProfileDataWorkerTypeVector();
        my $size = $vector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $genericProfileDataWorkerType = $vector->get($index);
            if (java::lang::Object::jsame($genericProfileDataWorkerType, ($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::SCREEN_CAPTURE // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'SCREEN_CAPTURE')))
            ) {
                return ($java::lang::Object::jloaded{'org::allbinary::input::media::image::capture::ScreenCaptureImagesWorker'} // java::lang::Object::jload('org::allbinary::input::media::image::capture::ScreenCaptureImagesWorker'))->new();
            } elsif (java::lang::Object::jsame($genericProfileDataWorkerType, ($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::SAVED_CAPTURE // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'SAVED_CAPTURE')))
            ) {
                return ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::SavedCaptureImagesWorker'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::SavedCaptureImagesWorker'))->new($genericProfileDataWorkerType);
            }
        }
        die java::lang::Throwable::jnew('java::lang::Exception', "No CaptureWorkerInterface specified in GenericProfile");
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile ();
use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::SavedCaptureGenericProfileDataWorkerType ();
# lazy: use org::allbinary::input::media::image::capture::CaptureWorkerInterface ();
# lazy: use org::allbinary::input::media::image::capture::ScreenCaptureImagesWorker ();
# lazy: use org::allbinary::input::automation::module::generic::SavedCaptureImagesWorker ();

1;

