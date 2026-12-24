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

package org::allbinary::android::input::api3::VirtualKeyboardAPI3;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::android::input::VirtualKeyboard','org::allbinary::input::event::VirtualKeyboardEventListenerInterface';

tie our $MAX_API, 'java::lang::LazyStatic', sub { 2147483647 };
our $MIN_API = 3;

sub _init_fields {
    my ($self) = @_;
    $self->{virtualKeyboard} = 0 unless exists $self->{virtualKeyboard};
    $self->{activity} = undef unless exists $self->{activity};
    $self->{showVirtualKeyboardRunnable} = undef unless exists $self->{showVirtualKeyboardRunnable};
    $self->{hideVirtualKeyboardRunnable} = undef unless exists $self->{hideVirtualKeyboardRunnable};
}


sub new {
    my ($class, $activity) = @_;
    @{$java::lang::Object::jpre{$class}}{'virtualKeyboard'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
        $self->{activity} = $activity;
        $self->{showVirtualKeyboardRunnable} = ($java::lang::Object::jloaded{'org::allbinary::android::input::api3::ShowVirtualKeyboardRunnable'} // java::lang::Object::jload('org::allbinary::android::input::api3::ShowVirtualKeyboardRunnable'))->new($self->{activity});
        $self->{hideVirtualKeyboardRunnable} = ($java::lang::Object::jloaded{'org::allbinary::android::input::api3::HideVirtualKeyboardRunnable'} // java::lang::Object::jload('org::allbinary::android::input::api3::HideVirtualKeyboardRunnable'))->new($self->{activity});
        my $virtualKeyboardEventHandler = ($java::lang::Object::jloaded{'org::allbinary::input::event::VirtualKeyboardEventHandler'} // java::lang::Object::jload('org::allbinary::input::event::VirtualKeyboardEventHandler'))->getInstance();
        $virtualKeyboardEventHandler->removeAllListeners();
        $virtualKeyboardEventHandler->addListenerInterface($self);
    return $self;
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


sub onVirtualKeyboardEvent {
    my ($self, $virtualKeyboardEvent) = @_;
    return $self->SUPER::onVirtualKeyboardEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::event::VirtualKeyboardEvent'))) && __PACKAGE__->can('SUPER::onVirtualKeyboardEvent');
        my $isShow = $virtualKeyboardEvent->getSource();
        if (($isShow // java::lang::Object::jnpe())) {
            $self->showVirtualKeyboard();
        } else {
            $self->hideVirtualKeyboard();
        }
}


sub forceHide {
    my ($self) = @_;
    return $self->SUPER::forceHide(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::forceHide');
        $self->hideVirtualKeyboard();
}


sub hide {
    my ($self) = @_;
    return $self->SUPER::hide(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::hide');
        if ($self->{virtualKeyboard}) {
            $self->forceHide();
        }
}


sub showVirtualKeyboard {
    my ($self) = @_;
    return $self->SUPER::showVirtualKeyboard(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::showVirtualKeyboard');
        $self->{activity}->runOnUiThread($self->{showVirtualKeyboardRunnable});
        $self->{virtualKeyboard} = 1;
}


sub hideVirtualKeyboard {
    my ($self) = @_;
    return $self->SUPER::hideVirtualKeyboard(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::hideVirtualKeyboard');
        $self->{activity}->runOnUiThread($self->{hideVirtualKeyboardRunnable});
        $self->{virtualKeyboard} = 0;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use android::app::Activity ();
use org::allbinary::android::input::VirtualKeyboard ();
# lazy: use org::allbinary::input::event::VirtualKeyboardEvent ();
# lazy: use org::allbinary::input::event::VirtualKeyboardEventHandler ();
use org::allbinary::input::event::VirtualKeyboardEventListenerInterface ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
# lazy: use org::allbinary::android::input::api3::ShowVirtualKeyboardRunnable ();
# lazy: use org::allbinary::android::input::api3::HideVirtualKeyboardRunnable ();

1;

