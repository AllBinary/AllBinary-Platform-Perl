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

package org::allbinary::game::configuration::feature::Features;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{list} = undef unless exists $self->{list};
    $self->{defaultList} = undef unless exists $self->{defaultList};
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame($org::allbinary::game::configuration::feature::Features::SINGLETON, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::configuration::feature::Features::SINGLETON = 'org::allbinary::game::configuration::feature::Features'->new();
        }
        return $org::allbinary::game::configuration::feature::Features::SINGLETON;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->{defaultList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->init();
    return $self;
}


# throws Exception
sub addDefault {
    my ($self, $gameFeature) = @_;
        $self->add($gameFeature);
        if (!($self->{defaultList}->contains($gameFeature))) {
            $self->{defaultList}->add($gameFeature);
        }
}


# throws Exception
sub add {
    my ($self, $gameFeature) = @_;
        if (!($self->{list}->contains($gameFeature))) {
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START_LABEL})->append(java::lang::Object::jstring($gameFeature))), $self, $self->{commonStrings}->{ADD});
            $self->{list}->add($gameFeature);
            ($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::GameFeatureEventHandler'} // java::lang::Object::jload('org::allbinary::game::configuration::event::GameFeatureEventHandler'))->getInstance()->fireEvent(($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::GameFeatureEvent'} // java::lang::Object::jload('org::allbinary::game::configuration::event::GameFeatureEvent'))->new($gameFeature, java::lang::Object::jstring($gameFeature)));
        }
}


# throws Exception
sub removeDefault {
    my ($self, $gameFeature) = @_;
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START_LABEL})->append(java::lang::Object::jstring($gameFeature))), $self, "removeDefault");
        $self->remove($gameFeature);
        $self->{defaultList}->remove($gameFeature);
}


# throws Exception
sub remove {
    my ($self, $gameFeature) = @_;
        if ($self->{list}->contains($gameFeature)) {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{REMOVE});
            $self->{list}->remove($gameFeature);
            ($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::GameFeatureEventHandler'} // java::lang::Object::jload('org::allbinary::game::configuration::event::GameFeatureEventHandler'))->getInstance()->fireEvent(($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::GameFeatureEvent'} // java::lang::Object::jload('org::allbinary::game::configuration::event::GameFeatureEvent'))->new($gameFeature, java::lang::Object::jstring($gameFeature)));
        }
}


sub init {
    my ($self) = @_;
        try {
            my $gameFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))->getInstance();
            my $inputFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::InputFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::InputFeatureFactory'))->getInstance();
            my $sensorFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::SensorFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::SensorFeatureFactory'))->getInstance();
            my $touchFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::TouchFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::TouchFeatureFactory'))->getInstance();
            $self->addDefault($gameFeatureFactory->{ARTIFICIAL_INTELLEGENCE_PROCESSOR});
            $self->addDefault($gameFeatureFactory->{COLLIDABLE_INTERFACE_LAYER_PROCESSOR});
            $self->addDefault($gameFeatureFactory->{GAME_INPUT_LAYER_PROCESSOR});
            $self->addDefault($gameFeatureFactory->{TICKABLE_LAYER_PROCESSOR});
            $self->addDefault($inputFeatureFactory->{MULTI_KEY_PRESS});
            $self->addDefault($inputFeatureFactory->{REMOVE_DUPLICATE_KEY_PRESSES});
            $self->addDefault($gameFeatureFactory->{SCREEN_SHAKE});
            $self->addDefault($gameFeatureFactory->{POST_IMAGE_LOADING_MODIFICATION});
            my $operatingSystemInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystemFactory'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystemFactory'))->getInstance()->getOperatingSystemInstance();
            if ($operatingSystemInterface->isOverScan()) {
                $self->addDefault($sensorFeatureFactory->{NO_ORIENTATION});
                $self->addDefault($touchFeatureFactory->{HIDE_SCREEN_BUTTONS});
            } else {
                $self->addDefault($sensorFeatureFactory->{ORIENTATION_SENSORS});
                $self->addDefault($touchFeatureFactory->{AUTO_HIDE_SHOW_SCREEN_BUTTONS});
            }
            $self->addDefault($touchFeatureFactory->{TOUCH_ENABLED});
            $self->addDefault(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::MainFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::MainFeatureFactory'))->getInstance()->{FULL_SCREEN});
            $self->addDefault(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::MainFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::MainFeatureFactory'))->getInstance()->{LOAD_ONDEMAND});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{INIT}, $e);
            } else { die $jexception; }}
}


sub isDefault {
    my ($self, $gameFeature) = @_;
        return $self->{defaultList}->contains($gameFeature);
}


sub isFeature {
    my ($self, $gameFeature) = @_;
        return $self->{list}->contains($gameFeature);
}


# throws Exception
sub toggle {
    my ($self, $gameFeature) = @_;
        if ($self->isFeature($gameFeature)) {
            $self->remove($gameFeature);
        } else {
            $self->add($gameFeature);
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::configuration::event::GameFeatureEvent ();
# lazy: use org::allbinary::game::configuration::event::GameFeatureEventHandler ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::os::GenericOperatingSystem ();
# lazy: use org::allbinary::logic::system::os::OperatingSystemFactory ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::InputFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::SensorFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::TouchFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::MainFeatureFactory ();

1;

