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

package org::allbinary::game::configuration::feature::GameFeatureItemStateListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'java::lang::Object','javax::microedition::lcdui::ItemStateListener';

tie our $toggleList, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{gameOptionsForm} = undef unless exists $self->{gameOptionsForm};
}


sub new {
    my ($class, $gameOptionsForm) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{gameOptionsForm} = $gameOptionsForm;
        my $gameFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))->getInstance();
        'org::allbinary::game::configuration::feature::GameFeatureItemStateListener'->add($gameFeatureFactory->{ARTIFICIAL_INTELLEGENCE_PROCESSOR});
        'org::allbinary::game::configuration::feature::GameFeatureItemStateListener'->add($gameFeatureFactory->{COLLIDABLE_INTERFACE_LAYER_PROCESSOR});
        'org::allbinary::game::configuration::feature::GameFeatureItemStateListener'->add($gameFeatureFactory->{DAMAGE_FLOATERS});
        'org::allbinary::game::configuration::feature::GameFeatureItemStateListener'->add($gameFeatureFactory->{DROPPED_ITEMS});
        'org::allbinary::game::configuration::feature::GameFeatureItemStateListener'->add($gameFeatureFactory->{GAME_INPUT_LAYER_PROCESSOR});
        'org::allbinary::game::configuration::feature::GameFeatureItemStateListener'->add($gameFeatureFactory->{HEALTH_BARS});
        'org::allbinary::game::configuration::feature::GameFeatureItemStateListener'->add($gameFeatureFactory->{SOUND});
        'org::allbinary::game::configuration::feature::GameFeatureItemStateListener'->add($gameFeatureFactory->{TICKABLE_LAYER_PROCESSOR});
    return $self;
}


sub add {
    my ($class, $gameFeature) = @_;
        if (!($org::allbinary::game::configuration::feature::GameFeatureItemStateListener::toggleList->contains($gameFeature))) {
            $org::allbinary::game::configuration::feature::GameFeatureItemStateListener::toggleList->add($gameFeature);
        }
}


sub itemStateChanged {
    my ($self, $item) = @_;
        try {
            my $itemLabel = $item->getLabel();
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{ITEM_LABEL})->append($itemLabel)), $self, "itemStateChanged");
            if ((Scalar::Util::blessed($item) && $item->isa('org::allbinary::game::configuration::GameConfigurationGauge'))) {
                ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationUtil'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationUtil'))->getInstance()->change($self->{gameOptionsForm}, $item);
            } elsif ((Scalar::Util::blessed($item) && $item->isa('javax::microedition::lcdui::ChoiceGroup'))) {
                my $gameFeatureUtil = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureUtil'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureUtil'))->getInstance();
                if ($gameFeatureUtil->isExclusive($itemLabel)) {
                    $gameFeatureUtil->updateExclusiveForChoiceGroup($item);
                } else {
                    $gameFeatureUtil->updateMultiple($item);
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "itemStateChanged", $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::ChoiceGroup ();
# lazy: use javax::microedition::lcdui::Item ();
use javax::microedition::lcdui::ItemStateListener ();
# lazy: use org::allbinary::game::configuration::GameConfigurationGauge ();
# lazy: use org::allbinary::game::configuration::GameConfigurationUtil ();
# lazy: use org::allbinary::game::configuration::GameOptionsForm ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureUtil ();

1;

