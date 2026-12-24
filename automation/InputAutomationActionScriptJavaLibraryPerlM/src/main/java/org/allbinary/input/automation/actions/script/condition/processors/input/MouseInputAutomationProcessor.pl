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

package org::allbinary::input::automation::actions::script::condition::processors::input::MouseInputAutomationProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'java::lang::Object';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub process {
    my ($class, $mouseActionScriptInputInterface) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $logUtil->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Start - Processing Mouse Input at: ")->append(java::lang::Object::jstring($mouseActionScriptInputInterface->getPoint()))->append(" clicks: ")->appendint($mouseActionScriptInputInterface->getButtonClicks())), "MouseInputAutomationProcessor", $commonStrings->{PROCESS});
        my $inputRobotInterface = $mouseActionScriptInputInterface->getInputRobotInterface();
        if ($mouseActionScriptInputInterface->getPoint()->{x} != -1 && $mouseActionScriptInputInterface->getPoint()->{y} != -1) {
            $inputRobotInterface->mouseMove($mouseActionScriptInputInterface->getPoint());
        }
        'java::lang::Thread'->sleep($mouseActionScriptInputInterface->getTime());
        if ($mouseActionScriptInputInterface->getButtonClicks() != 0) {
            $inputRobotInterface->mousePress($mouseActionScriptInputInterface->getButtonClicks());
            'java::lang::Thread'->sleep($mouseActionScriptInputInterface->getTime());
            $inputRobotInterface->mouseRelease($mouseActionScriptInputInterface->getButtonClicks());
        }
        'java::lang::Thread'->sleep($mouseActionScriptInputInterface->getTime());
}

use java::lang::Object ();
# lazy: use org::allbinary::input::automation::robot::InputRobotInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();
use java::lang::Thread ();

1;

