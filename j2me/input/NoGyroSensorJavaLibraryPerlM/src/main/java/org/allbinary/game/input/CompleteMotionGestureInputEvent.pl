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

package org::allbinary::game::input::CompleteMotionGestureInputEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::AllBinaryEventObject','org::allbinary::game::input::CompleteMotionGestureInputInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{name} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{motionGestureInput} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance()->{NO_MOTION};
}


sub new {
    my ($class, $name, $motionGestureInput) = @_;
    my $self = $class->SUPER::new($motionGestureInput);
    _init_fields($self);
        # super(...) made $self above
        $self->setName($name);
        try {
            $self->setMotionGestureInput($motionGestureInput);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "InputToGameKeyEventAction", $e);
            } else { die $jexception; }}
    return $self;
}


sub setName {
    my ($self, $name) = @_;
    return $self->SUPER::setName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setName');
        $self->{name} = $name;
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
        return $self->{name};
}


sub setMotionGestureInput {
    my ($self, $motionGestureInput) = @_;
    return $self->SUPER::setMotionGestureInput(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::MotionGestureInput'))) && __PACKAGE__->can('SUPER::setMotionGestureInput');
        $self->{motionGestureInput} = $motionGestureInput;
}


sub getMotionGestureInput {
    my ($self) = @_;
    return $self->SUPER::getMotionGestureInput(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMotionGestureInput');
        return $self->{motionGestureInput};
}

use java::lang::Object ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::game::input::CompleteMotionGestureInputInterface ();

1;

