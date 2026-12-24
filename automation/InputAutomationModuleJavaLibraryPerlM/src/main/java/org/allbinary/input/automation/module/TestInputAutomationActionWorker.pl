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

package org::allbinary::input::automation::module::TestInputAutomationActionWorker;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'org::allbinary::input::automation::module::AbstractInputAutomationWorker';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{sleep} = 0 unless exists $self->{sleep};
}


sub new {
    my ($class, $sleep, $inputAutomationActionInterface, $imageComparatorConstraintsInterface, $motionRectangleConstraintsInterface) = @_;
    @{$java::lang::Object::jpre{$class}}{'sleep'} = (0); my $self = $class->SUPER::new($inputAutomationActionInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{logUtil}->putF("BasicTestAttackWorder", $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->{sleep} = $sleep;
    return $self;
}


# throws Exception
sub processBetweenWorkers {
    my ($self) = @_;
    return $self->SUPER::processBetweenWorkers(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processBetweenWorkers');
        'java::lang::Thread'->sleep(2000);
}


# throws Exception
sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{PROCESS});
        my $hashtable = ($java::lang::Object::jloaded{'org::allbinary::input::automation::robot::InputRobotFactory'} // java::lang::Object::jload('org::allbinary::input::automation::robot::InputRobotFactory'))->getInstance()->get();
        my $set = $hashtable->keySet();
        my $inputTypeNameArray = $set->toArray();
        my $size = scalar(@{$inputTypeNameArray});
        for (my $index = 0; $index < $size; $index++) {
            my $inputTypeNameString = $inputTypeNameArray->[$index];
            my $robot = $hashtable->get($inputTypeNameString);
            if ($self->{sleep} > 0) {
                'java::lang::Thread'->sleep($self->{sleep});
            }
        }
}

use java::lang::Object ();
use java::util::Set ();
# lazy: use org::allbinary::input::automation::robot::InputRobotFactory ();
# lazy: use org::allbinary::input::automation::robot::InputRobotInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::media::image::comparison::ImageComparatorConstraintsInterface ();
# lazy: use org::allbinary::media::image::comparison::motion::MotionRectangleConstraintsInterface ();
# lazy: use org::allbinary::util::ABHashtable ();
use org::allbinary::input::automation::module::AbstractInputAutomationWorker ();
use java::lang::Thread ();

1;

