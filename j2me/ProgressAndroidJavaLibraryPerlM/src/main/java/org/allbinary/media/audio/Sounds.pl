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

package org::allbinary::media::audio::Sounds;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{soundStrings} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::SoundStrings'} // java::lang::Object::jload('org::allbinary::media::audio::SoundStrings'))->getInstance();
    $self->{soundsFactoryInterface} = undef unless exists $self->{soundsFactoryInterface};
}


sub new {
    my ($class, $soundsFactoryInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{soundsFactoryInterface} = $soundsFactoryInterface;
    return $self;
}


# throws Exception
sub init {
    my ($self) = @_;
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{INIT});
        my $commonLabels = ($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance();
        my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
        $self->{soundsFactoryInterface}->init();
        my $soundInterfaceArray = $self->{soundsFactoryInterface}->getSoundInterfaceArray();
        my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
        my $indexInteger = undef;
        my $indexString = undef;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        for (my $i = 0; $i < scalar(@{$soundInterfaceArray}); $i++) {
            my $soundInterfaceCanBeNull = $soundInterfaceArray->[$i];
            if (defined($soundInterfaceCanBeNull)) {
                $indexInteger = $smallIntegerSingletonFactory->getAt($i);
                $indexString = ("" . ($indexInteger));
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append($commonLabels->{INDEX_LABEL});
                $stringBuffer->append($indexString);
                $stringBuffer->append($self->{soundStrings}->{SOUND});
                $stringBuffer->append(ref($soundInterfaceCanBeNull));
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{INIT});
                $soundInterfaceCanBeNull->init();
                $progressCanvas->addNormalPortion(100, java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{soundStrings}->{INIT_SOUND})->append($indexString)));
            }
        }
        $self->{soundsFactoryInterface}->setInitialized(1);
        $self->{logUtil}->putF($self->{commonStrings}->{END}, $self, $self->{commonStrings}->{INIT});
}


# throws Exception
sub stopAll {
    my ($self) = @_;
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{soundStrings}->{STOP_ALL});
        my $soundInterfaceArray = $self->{soundsFactoryInterface}->getSoundInterfaceArray();
        my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
        my $player = undef;
        for (my $index = 0; $index < scalar(@{$soundInterfaceArray}); $index++) {
            if (defined($soundInterfaceArray->[$index])) {
                $player = $soundInterfaceArray->[$index]->getPlayerP();
                if (defined($player)) {
                    $player->stop();
                    $progressCanvas->addPortion(100, $self->{soundStrings}->{STOPPING_SOUND}, $index);
                }
            }
        }
}


# throws Exception
sub closeAll {
    my ($self) = @_;
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{soundStrings}->{CLOSE_ALL});
        my $soundInterfaceArray = $self->{soundsFactoryInterface}->getSoundInterfaceArray();
        my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
        my $player = undef;
        for (my $index = 0; $index < scalar(@{$soundInterfaceArray}); $index++) {
            if (defined($soundInterfaceArray->[$index])) {
                $player = $soundInterfaceArray->[$index]->getPlayerP();
                if (defined($player)) {
                    $player->close();
                    $progressCanvas->addPortion(100, $self->{soundStrings}->{CLOSING_SOUND}, $index);
                }
            }
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::media::Player ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::media::audio::SoundStrings ();

1;

