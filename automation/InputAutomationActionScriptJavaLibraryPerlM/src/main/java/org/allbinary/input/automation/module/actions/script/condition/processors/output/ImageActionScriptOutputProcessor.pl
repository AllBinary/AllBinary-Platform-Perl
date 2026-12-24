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

package org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub process {
    my ($class, $imageActionScriptOutputInterface, $frame) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $logUtil->putF("Start - Processing at: " . (java::lang::Object::jstring($imageActionScriptOutputInterface) // 'null'), "ImageActionScriptOutputProcessor", $commonStrings->{PROCESS});
        my $imageTypes = $imageActionScriptOutputInterface->getImageTypes();
        my $vector = $imageTypes->getVector();
        my $size = $vector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $imageType = $vector->get($index);
            my $imageIOInterface = ($java::lang::Object::jloaded{'org::allbinary::input::media::image::InputImageIOInterfaceFactory'} // java::lang::Object::jload('org::allbinary::input::media::image::InputImageIOInterfaceFactory'))->getInstance($imageType);
            $imageIOInterface->save($frame);
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::input::media::image::InputImageIOInterfaceFactory ();
# lazy: use org::allbinary::input::media::image::InputImageType ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::media::image::io::ImageIOInterface ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

