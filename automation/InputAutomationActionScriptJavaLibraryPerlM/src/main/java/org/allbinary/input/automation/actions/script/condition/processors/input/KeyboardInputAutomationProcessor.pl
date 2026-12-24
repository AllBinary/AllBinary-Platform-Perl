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

package org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardInputAutomationProcessor;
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
    my ($class, $keyActionScriptInputInterface) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $logUtil->putF((($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START} // 'null') . (java::lang::Object::jstring($keyActionScriptInputInterface) // 'null'), "KeyInputAutomationProcessor", $commonStrings->{PROCESS});
        my $inputRobotInterface = $keyActionScriptInputInterface->getInputRobotInterface();
        my $integer = $keyActionScriptInputInterface->getKeyArray();
        if ($keyActionScriptInputInterface->getDelayBetweenKeys() == 0) {
            for (my $index = 0; $index < scalar(@{$keyActionScriptInputInterface->getKeyArray()}); $index++) {
                if ($keyActionScriptInputInterface->isPress()) {
                    $inputRobotInterface->keyPress($integer->[$index]);
                }
            }
            'java::lang::Thread'->sleep($keyActionScriptInputInterface->getTime());
            for (my $index = ((((scalar(@{$keyActionScriptInputInterface->getKeyArray()}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
                if ($keyActionScriptInputInterface->isRelease()) {
                    $inputRobotInterface->keyRelease($integer->[$index]);
                }
            }
        } else {
            for (my $index = 0; $index < scalar(@{$keyActionScriptInputInterface->getKeyArray()}); $index++) {
                if ($keyActionScriptInputInterface->isPress()) {
                    $inputRobotInterface->keyPress($integer->[$index]);
                }
                'java::lang::Thread'->sleep($keyActionScriptInputInterface->getTime());
                if ($keyActionScriptInputInterface->isRelease()) {
                    $inputRobotInterface->keyRelease($integer->[$index]);
                }
                my $timeHelper = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new($keyActionScriptInputInterface->getDelayBetweenKeys());
                my $toLong = 0;
                while (!($timeHelper->isTimeTNT()) || $toLong > 6000) {
                    (++$toLong > 2147483647 && ($toLong = -2147483648));
                    'java::lang::Thread'->sleep(50);
                }
            }
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::input::automation::robot::InputRobotInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
use java::lang::Thread ();

1;

