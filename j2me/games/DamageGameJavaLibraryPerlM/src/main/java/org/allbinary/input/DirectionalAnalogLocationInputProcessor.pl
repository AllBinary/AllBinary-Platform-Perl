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

package org::allbinary::input::DirectionalAnalogLocationInputProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::android::input::motion::AnalogLocationInputProcessor','org::allbinary::game::input::GameKeyEventSourceInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{inputProcessorArray} = undef unless exists $self->{inputProcessorArray};
    $self->{gameKeyFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::GameKeyFactory'))->getInstance();
    $self->{leftGameKeyEvent} = ($org::allbinary::game::input::event::GameKeyEvent::NONE // java::lang::Object::jstatic('org::allbinary::game::input::event::GameKeyEvent', 'NONE'));
    $self->{rightGameKeyEvent} = ($org::allbinary::game::input::event::GameKeyEvent::NONE // java::lang::Object::jstatic('org::allbinary::game::input::event::GameKeyEvent', 'NONE'));
    $self->{upGameKeyEvent} = ($org::allbinary::game::input::event::GameKeyEvent::NONE // java::lang::Object::jstatic('org::allbinary::game::input::event::GameKeyEvent', 'NONE'));
    $self->{downGameKeyEvent} = ($org::allbinary::game::input::event::GameKeyEvent::NONE // java::lang::Object::jstatic('org::allbinary::game::input::event::GameKeyEvent', 'NONE'));
    $self->{leftTriggerGameKeyEvent} = ($org::allbinary::game::input::event::GameKeyEvent::NONE // java::lang::Object::jstatic('org::allbinary::game::input::event::GameKeyEvent', 'NONE'));
    $self->{rightTriggerGameKeyEvent} = ($org::allbinary::game::input::event::GameKeyEvent::NONE // java::lang::Object::jstatic('org::allbinary::game::input::event::GameKeyEvent', 'NONE'));
}


sub new {
    my ($class, $inputProcessorArray) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{inputProcessorArray} = $inputProcessorArray;
        try {
            $self->{leftGameKeyEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance()->getInstanceForInput($self, $self->{gameKeyFactory}->{LEFT});
            $self->{rightGameKeyEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance()->getInstanceForInput($self, $self->{gameKeyFactory}->{RIGHT});
            $self->{upGameKeyEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance()->getInstanceForInput($self, $self->{gameKeyFactory}->{UP});
            $self->{downGameKeyEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance()->getInstanceForInput($self, $self->{gameKeyFactory}->{DOWN});
            $self->{leftTriggerGameKeyEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance()->getInstanceForInput($self, $self->{gameKeyFactory}->{KEY_NUM0});
            $self->{rightTriggerGameKeyEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance()->getInstanceForInput($self, $self->{gameKeyFactory}->{KEY_NUM5});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
    return $self;
}


sub process {
    my ($self, $allbinaryLayerManager, $analogLocationInput) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::analog::AnalogLocationInput'))) && __PACKAGE__->can('SUPER::process');
        try {
            my $customGPoint = undef;
            $customGPoint = $analogLocationInput->getCustomGPoint();
            my $x = $customGPoint->getX();
            my $y = $customGPoint->getY();
            my $leftTrigger = $analogLocationInput->getLeftTrigger();
            my $rightTrigger = $analogLocationInput->getRightTrigger();
            if ($x < 0) {
                $self->{inputProcessorArray}->[$self->{leftGameKeyEvent}->getKey()]->processAnalog($allbinaryLayerManager, $self->{leftGameKeyEvent}, $x);
            } elsif ($x > 0) {
                $self->{inputProcessorArray}->[$self->{rightGameKeyEvent}->getKey()]->processAnalog($allbinaryLayerManager, $self->{rightGameKeyEvent}, $x);
            }
            if ($y < 0) {
                $self->{inputProcessorArray}->[$self->{downGameKeyEvent}->getKey()]->processAnalog($allbinaryLayerManager, $self->{downGameKeyEvent}, $y);
            } elsif ($y > 0) {
                $self->{inputProcessorArray}->[$self->{upGameKeyEvent}->getKey()]->processAnalog($allbinaryLayerManager, $self->{upGameKeyEvent}, $y);
            }
            if ($leftTrigger > 0) {
                $self->{inputProcessorArray}->[$self->{leftTriggerGameKeyEvent}->getKey()]->processAnalog($allbinaryLayerManager, $self->{leftTriggerGameKeyEvent}, $leftTrigger);
            }
            if ($rightTrigger > 0) {
                $self->{inputProcessorArray}->[$self->{rightTriggerGameKeyEvent}->getKey()]->processAnalog($allbinaryLayerManager, $self->{rightTriggerGameKeyEvent}, $rightTrigger);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put("Unable to process analog input", $self, $commonStrings->{PROCESS}, $e);
            } else { die $jexception; }}
}


sub getSourceId {
    my ($self) = @_;
    return $self->SUPER::getSourceId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSourceId');
        return 0;
}

use java::lang::Object ();
use org::allbinary::android::input::motion::AnalogLocationInputProcessor ();
# lazy: use org::allbinary::game::input::GameInputProcessor ();
use org::allbinary::game::input::GameKeyEventSourceInterface ();
# lazy: use org::allbinary::game::input::GameKeyFactory ();
# lazy: use org::allbinary::game::input::analog::AnalogLocationInput ();
use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::input::event::GameKeyEventFactory ();
# lazy: use org::allbinary::graphics::CustomGPoint ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

