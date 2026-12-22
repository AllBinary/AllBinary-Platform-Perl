# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::android::activity::MidletActivityBase;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'android::app::Activity','org::allbinary::game::configuration::event::GameFeatureListenerInterface','org::allbinary::game::configuration::event::GameInitializedListenerInterface','org::allbinary::android::activity::SimpleProgressActivityInterface','org::allbinary::android::activity::KeyInputViewCompositeInterface','org::allbinary::android::GenericMotionEventVerifyInterface';


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub onGameFeatureChange {
    my ($self, $gameFeatureEvent) = @_;
    return $self->SUPER::onGameFeatureChange(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::configuration::event::GameFeatureEvent'))) && __PACKAGE__->can('SUPER::onGameFeatureChange');
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
}


sub onGameInitialized {
    my ($self, $gameInitializedEvent) = @_;
    return $self->SUPER::onGameInitialized(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::configuration::event::GameInitializedEvent'))) && __PACKAGE__->can('SUPER::onGameInitialized');
}


# throws Exception
sub onSetProgress {
    my ($self, $value, $text) = @_;
    return $self->SUPER::onSetProgress(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::onSetProgress');
}


# throws Exception
sub onDismissProgress {
    my ($self, $animationSequence) = @_;
    return $self->SUPER::onDismissProgress(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onDismissProgress');
}


# throws Exception
sub onShowProgress {
    my ($self, $indeterminate, $animationSequence) = @_;
    return $self->SUPER::onShowProgress(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::onShowProgress');
}


sub getRootView {
    my ($self) = @_;
    return $self->SUPER::getRootView(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRootView');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getView {
    my ($self) = @_;
    return $self->SUPER::getView(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getView');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub setKeyInputView {
    my ($self, $keyInputView) = @_;
    return $self->SUPER::setKeyInputView(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setKeyInputView');
}


sub onGenericMotionEvent {
    my ($self, $event) = @_;
    return $self->SUPER::onGenericMotionEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onGenericMotionEvent');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
# use android::app::Activity ();
# use android::view::MotionEvent ();
# use android::view::View ();
use org::allbinary::android::GenericMotionEventVerifyInterface ();
# lazy: use org::allbinary::game::configuration::event::GameFeatureEvent ();
use org::allbinary::game::configuration::event::GameFeatureListenerInterface ();
# lazy: use org::allbinary::game::configuration::event::GameInitializedEvent ();
use org::allbinary::game::configuration::event::GameInitializedListenerInterface ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::android::activity::SimpleProgressActivityInterface ();
use org::allbinary::android::activity::KeyInputViewCompositeInterface ();

1;

