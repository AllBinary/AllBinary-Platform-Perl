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

package org::allbinary::game::configuration::feature::GameFeatureItemCommandListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'java::lang::Object','javax::microedition::lcdui::ItemCommandListener';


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
    return $self;
}


sub commandAction {
    my ($self, $command, $item) = @_;
        try {
            my $itemLabel = $item->getLabel();
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{ITEM_LABEL})->append($itemLabel)), $self, ($java::lang::Object::jloaded{'org::allbinary::midlet::MidletStrings'} // java::lang::Object::jload('org::allbinary::midlet::MidletStrings'))->getInstance()->{COMMAND_ACTION});
            if ((Scalar::Util::blessed($item) && $item->isa('org::allbinary::game::configuration::GameConfigurationGauge'))) {
                ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationUtil'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationUtil'))->getInstance()->change($self->{gameOptionsForm}, $item);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, ($java::lang::Object::jloaded{'org::allbinary::midlet::MidletStrings'} // java::lang::Object::jload('org::allbinary::midlet::MidletStrings'))->getInstance()->{COMMAND_ACTION}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Command ();
# lazy: use javax::microedition::lcdui::Item ();
use javax::microedition::lcdui::ItemCommandListener ();
# lazy: use org::allbinary::game::configuration::GameConfigurationGauge ();
# lazy: use org::allbinary::game::configuration::GameConfigurationUtil ();
# lazy: use org::allbinary::game::configuration::GameOptionsForm ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::midlet::MidletStrings ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

