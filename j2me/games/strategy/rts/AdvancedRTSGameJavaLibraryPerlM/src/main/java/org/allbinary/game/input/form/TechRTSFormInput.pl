# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::input::form::TechRTSFormInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::form::RTSFormInput';


sub _init_fields {
    my ($self) = @_;
    $self->{EVENT} = ($java::lang::Object::jloaded{'org::allbinary::logic::util::event::AllBinaryEventObject'} // java::lang::Object::jload('org::allbinary::logic::util::event::AllBinaryEventObject'))->new($self);
    $self->{noMoneyGameNotificationEvent} = undef unless exists $self->{noMoneyGameNotificationEvent};
}


sub new {
    my ($class, $groupInterface) = @_;
    my $self = $class->SUPER::new($groupInterface);
    _init_fields($self);
        # super(...) made $self above
        my $basicColorFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
        $self->{noMoneyGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{NO_MONEY}, ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(2), $basicColorFactory->{WHITE}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
    return $self;
}


# throws Exception
sub setAllBinaryGameLayerManager {
    my ($self, $allBinaryGameLayerManager) = @_;
    return $self->SUPER::setAllBinaryGameLayerManager(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager'))) && __PACKAGE__->can('SUPER::setAllBinaryGameLayerManager');
        $self->SUPER::setAllBinaryGameLayerManager($allBinaryGameLayerManager);
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        $self->{noMoneyGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
}


# throws Exception
sub processGameSpecific {
    my ($self, $associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $itemIndex) = @_;
    return $self->SUPER::processGameSpecific(@_[1..$#_]) if (@_ != 6 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::RTSPlayerLayerInterface')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::graphics::form::item::ABCustomItem'))) && __PACKAGE__->can('SUPER::processGameSpecific');
        $self->SUPER::process($layerManager);
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $technologyRTSInterfaceImageItem = $item;
        my $rtsInterface = $technologyRTSInterfaceImageItem->getRtsInterface();
        $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append("isUpgradeable: ")->appendboolean($rtsInterface->isUpgradeable())), $self, $commonStrings->{PROCESS});
        if ($rtsInterface->isUpgradeable()) {
            my $cost = $rtsInterface->getUpgradeCost();
            my $capital = $rtsPlayerLayerInterface->getCapital();
            $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->appendint($cost)->append("<=")->appendint($capital->getTotalMoney())), $self, $commonStrings->{PROCESS});
            if ($cost <= $capital->getTotalMoney()) {
                $rtsPlayerLayerInterface->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::BuildingSound'} // java::lang::Object::jload('org::allbinary::media::audio::BuildingSound'))->getInstance());
                $capital->removeMoney($cost);
                $rtsInterface->upgrade();
                $technologyRTSInterfaceImageItem->update();
                ($java::lang::Object::jloaded{'org::allbinary::game::rts::technology::event::TechEventHandler'} // java::lang::Object::jload('org::allbinary::game::rts::technology::event::TechEventHandler'))->getInstance()->fireEvent($self->{EVENT});
            } else {
                $rtsPlayerLayerInterface->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::ErrorSound'} // java::lang::Object::jload('org::allbinary::media::audio::ErrorSound'))->getInstance());
                if (!($rtsPlayerLayerInterface->implmentsArtificialIntelligenceCompositeInterface())) {
                    ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{noMoneyGameNotificationEvent});
                }
            }
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::RTSGameStrings ();
# lazy: use org::allbinary::game::layer::RTSInterface ();
# lazy: use org::allbinary::game::layer::RTSPlayerLayerInterface ();
# lazy: use org::allbinary::game::layer::TechnologyRTSInterfaceImageItem ();
# lazy: use org::allbinary::game::layer::capital::Capital ();
# lazy: use org::allbinary::game::rts::technology::event::TechEventHandler ();
# lazy: use org::allbinary::graphics::form::item::ABCustomItem ();
# lazy: use org::allbinary::media::audio::BuildingSound ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEvent ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEventHandler ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::media::audio::ErrorSound ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
use org::allbinary::game::input::form::RTSFormInput ();

1;

