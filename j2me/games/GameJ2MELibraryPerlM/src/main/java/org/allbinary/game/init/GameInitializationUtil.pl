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

package org::allbinary::game::init::GameInitializationUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::init::GameInitializationUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{EVENT} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::GameInitializedEvent'} // java::lang::Object::jload('org::allbinary::game::configuration::event::GameInitializedEvent'))->new($self);
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub initDemo {
    my ($self, $abeClientInformation, $canvas, $gameInitializationInterfaceFactoryInterface) = @_;
        my $mainFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::MainFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::MainFeatureFactory'))->getInstance();
        if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::ChangedGameFeatureListener'} // java::lang::Object::jload('org::allbinary::game::configuration::event::ChangedGameFeatureListener'))->getInstance()->isChangedFeature($mainFeatureFactory->{STATIC})) {
            my $gameInitializationInterface = $gameInitializationInterfaceFactoryInterface->getInstance();
            my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
            if ($features->isFeature($mainFeatureFactory->{LOAD_ALL})) {
                $self->initGame($abeClientInformation, $canvas, $gameInitializationInterfaceFactoryInterface);
            } elsif ($features->isFeature($mainFeatureFactory->{LOAD_ONDEMAND})) {
                my $resourceLoadingLevelFactory = ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevelFactory'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevelFactory'))->getInstance();
                $gameInitializationInterface->init($abeClientInformation, $canvas->getCustomCommandListener(), $resourceLoadingLevelFactory->{LOAD_EARLY}->getLevel());
                $self->{EVENT}->setResourceLoadingLevel($resourceLoadingLevelFactory->{LOAD_EARLY});
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', "No Loading Feature Available");
            }
            ($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::GameInitializedEventHandler'} // java::lang::Object::jload('org::allbinary::game::configuration::event::GameInitializedEventHandler'))->getInstance()->fireEvent($self->{EVENT});
        }
}


# throws Exception
sub initGame {
    my ($self, $abeClientInformation, $canvas, $gameInitializationInterfaceFactoryInterface) = @_;
        if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::ChangedGameFeatureListener'} // java::lang::Object::jload('org::allbinary::game::configuration::event::ChangedGameFeatureListener'))->getInstance()->isChangedFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::MainFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::MainFeatureFactory'))->getInstance()->{STATIC})) {
            my $gameInitializationInterface = $gameInitializationInterfaceFactoryInterface->getInstance();
            my $resourceLoadingLevelFactory = ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevelFactory'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevelFactory'))->getInstance();
            $gameInitializationInterface->init($abeClientInformation, $canvas->getCustomCommandListener(), $resourceLoadingLevelFactory->{LOAD_ALL}->getLevel());
            $self->{EVENT}->setResourceLoadingLevel($resourceLoadingLevelFactory->{LOAD_ALL});
            ($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::GameInitializedEventHandler'} // java::lang::Object::jload('org::allbinary::game::configuration::event::GameInitializedEventHandler'))->getInstance()->fireEvent($self->{EVENT});
            ($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::ChangedGameFeatureListener'} // java::lang::Object::jload('org::allbinary::game::configuration::event::ChangedGameFeatureListener'))->getInstance()->remove(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::MainFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::MainFeatureFactory'))->getInstance()->{STATIC});
        }
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::init::GameInitializationUtil::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::configuration::event::ChangedGameFeatureListener ();
# lazy: use org::allbinary::game::configuration::event::GameInitializedEvent ();
# lazy: use org::allbinary::game::configuration::event::GameInitializedEventHandler ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::MainFeatureFactory ();
# lazy: use org::allbinary::game::resource::ResourceLoadingLevelFactory ();
# lazy: use org::allbinary::graphics::displayable::MyCanvas ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();

1;

