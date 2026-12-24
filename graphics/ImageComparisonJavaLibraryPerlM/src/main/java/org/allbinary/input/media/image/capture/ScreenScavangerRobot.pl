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

package org::allbinary::input::media::image::capture::ScreenScavangerRobot;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getScreenAsBufferedImages {
    my ($self) = @_;
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "getScreenAsBufferedImages");
        my $dimScreenSize = 'java::awt::Toolkit'->getDefaultToolkit()->getScreenSize();
        my $rectScreenSize = 'java::awt::Rectangle'->new($dimScreenSize);
        my $robotHashtable = ($java::lang::Object::jloaded{'org::allbinary::input::automation::robot::InputRobotFactory'} // java::lang::Object::jload('org::allbinary::input::automation::robot::InputRobotFactory'))->getInstance()->get();
        my $bufferedImageArray = [(undef) x (1)];
        my $index = 0;
        my $inputRobotInterface = $robotHashtable->get("Java Robot");
        $bufferedImageArray->[$index] = $inputRobotInterface->createScreenCapture($rectScreenSize);
        $self->{logUtil}->putF("Finish", $self, "getScreenAsBufferedImages");
        return $bufferedImageArray;
}

use java::lang::Object ();
# use java::awt::Dimension ();
# use java::awt::Rectangle ();
# use java::awt::Toolkit ();
# use java::awt::image::BufferedImage ();
# lazy: use org::allbinary::input::automation::robot::InputRobotFactory ();
# lazy: use org::allbinary::input::automation::robot::InputRobotInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::ABHashtable ();

1;

