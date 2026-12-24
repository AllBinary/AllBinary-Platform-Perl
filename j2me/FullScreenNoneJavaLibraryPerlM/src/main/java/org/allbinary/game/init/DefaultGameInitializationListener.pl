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

package org::allbinary::game::init::DefaultGameInitializationListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'java::lang::Object','org::allbinary::game::configuration::event::GameInitializedListenerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{swtJOGLProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::threed::SWTJOGLProcessor'} // java::lang::Object::jload('org::allbinary::graphics::threed::SWTJOGLProcessor'))->getInstance();
    $self->{firstTime} = 1;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $gameInitializedEventHandler = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::GameInitializedEventHandler'} // java::lang::Object::jload('org::allbinary::game::configuration::event::GameInitializedEventHandler'))->getInstance();
        $gameInitializedEventHandler->removeAllListeners();
        $gameInitializedEventHandler->addListenerInterface($self);
    return $self;
}


sub onEvent {
    my ($self, $eventObject) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


sub onGameInitialized {
    my ($self, $gameInitializedEvent) = @_;
        my $ON_GAME_INITIALIZED = "onGameInitialized";
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        try {
            $self->{logUtil}->putF($commonStrings->{START}, $self, $ON_GAME_INITIALIZED);
            while (!($self->{swtJOGLProcessor}->isHolderCreated())) {
                $self->{logUtil}->putF($commonStrings->{UPDATE}, $self, $ON_GAME_INITIALIZED);
                'java::lang::Thread'->sleep(20);
            }
            ($java::lang::Object::jloaded{'org::allbinary::game::resource::FeatureResourceInitializationUtil'} // java::lang::Object::jload('org::allbinary::game::resource::FeatureResourceInitializationUtil'))->getInstance()->init($gameInitializedEvent->getLevel());
            if ($self->{firstTime}) {
                $self->{firstTime} = 0;
            } else {
                $self->{swtJOGLProcessor}->onSurfaceChanged();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $ON_GAME_INITIALIZED, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::game::configuration::event::GameInitializedEvent ();
# lazy: use org::allbinary::game::configuration::event::GameInitializedEventHandler ();
use org::allbinary::game::configuration::event::GameInitializedListenerInterface ();
# lazy: use org::allbinary::game::resource::FeatureResourceInitializationUtil ();
# lazy: use org::allbinary::graphics::threed::SWTJOGLProcessor ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
# lazy: use org::allbinary::string::CommonStrings ();
use java::lang::Thread ();

1;

