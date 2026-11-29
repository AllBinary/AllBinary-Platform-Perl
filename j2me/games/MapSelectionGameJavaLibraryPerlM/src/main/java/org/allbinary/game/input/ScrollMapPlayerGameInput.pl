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

package org::allbinary::game::input::ScrollMapPlayerGameInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::game::input::PlayerGameInput';


sub _init_fields {
    my ($self) = @_;
    $self->{inputProcessorArray} = [(undef) x ('org::allbinary::game::input::InputFactory'->getInstance()->{MAX})];
    $self->{border} = 150;
    $self->{inputList} = undef unless exists $self->{inputList};
    $self->{isSingleKeyProcessing} = 'org::allbinary::game::configuration::feature::Features'->getInstance()->isFeature('org::allbinary::game::configuration::feature::InputFeatureFactory'->getInstance()->{SINGLE_KEY_REPEAT_PRESS}) || 'org::allbinary::game::configuration::feature::Features'->getInstance()->isFeature('org::allbinary::game::configuration::feature::InputFeatureFactory'->getInstance()->{SINGLE_KEY_PRESS});
    $self->{geographicMapInterface} = undef unless exists $self->{geographicMapInterface};
    $self->{maxBottom} = 0 unless exists $self->{maxBottom};
    $self->{maxRight} = 0 unless exists $self->{maxRight};
    $self->{scrollMapEvent} = 'org::allbinary::layer::event::ScrollMapEvent'->new($self);
}


sub new {
    my ($class, $geographicMapInterface, $list, $playerInputId) = @_;
    my $self = $class->SUPER::new($list, 'org::allbinary::util::BasicArrayListD'->new(), $playerInputId);
    _init_fields($self);
        # super(...) made $self above
        $self->initInputProcessors();
        $self->{geographicMapInterface} = $geographicMapInterface;
        $self->{inputList} = $list;
        $self->init();
    return $self;
}


# throws Exception
sub move {
    my ($self, $dx, $dy) = @_;
    return $self->SUPER::move(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::move');
        my $terrainTiledLayer = $self->{geographicMapInterface}->getAllBinaryTiledLayer();
        $terrainTiledLayer->moveDXY(-$dx, -$dy);
        $self->{scrollMapEvent}->setDxDy(-$dx, -$dy);
        'org::allbinary::layer::event::ScrollMapEventHandler'->getInstance()->fireEvent($self->{scrollMapEvent});
}


sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        $self->{maxBottom} = $self->getSpecialHeight();
        $self->{maxRight} = $self->getSpecialWidth();
}


# throws Exception
sub scrollMiddleX {
    my ($self) = @_;
    return $self->SUPER::scrollMiddleX(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::scrollMiddleX');
        my $terrainTiledLayer = $self->{geographicMapInterface}->getAllBinaryTiledLayer();
        my $displayInfo = 'org::allbinary::graphics::displayable::DisplayInfoSingleton'->getInstance();
        $self->move(-$terrainTiledLayer->getXP(), 0);
        if ($terrainTiledLayer->getWidth() < $displayInfo->getLastWidth()) {
            my $diffX = (POSIX::floor((($displayInfo->getLastWidth() - $terrainTiledLayer->getWidth())) / (2 ** (1))));
            $self->move(-$diffX, 0);
        } else {
            my $diffX = (POSIX::floor((($terrainTiledLayer->getWidth() - $displayInfo->getLastWidth())) / (2 ** (1))));
            $self->move($diffX, 0);
        }
}


# throws Exception
sub scrollY {
    my ($self, $anchor) = @_;
    return $self->SUPER::scrollY(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::scrollY');
        my $terrainTiledLayer = $self->{geographicMapInterface}->getAllBinaryTiledLayer();
        my $displayInfo = 'org::allbinary::graphics::displayable::DisplayInfoSingleton'->getInstance();
        if ($anchor == ($javax::microedition::lcdui::Graphics::TOP // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'TOP'))) {
            $self->{logUtil}->putF("Top", $self, "scrollY");
        } elsif ($anchor == ($javax::microedition::lcdui::Graphics::BOTTOM // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'BOTTOM'))) {
            $self->{logUtil}->putF("Bottom", $self, "scrollY");
            my $diffY = ($terrainTiledLayer->getHeight() - $displayInfo->getLastHeight());
            $self->move(0, $diffY);
        } elsif ($anchor == ($javax::microedition::lcdui::Graphics::VCENTER // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'VCENTER'))) {
            $self->{logUtil}->putF("Center", $self, "scrollY");
            my $diffY = ($terrainTiledLayer->getHeight() - $displayInfo->getLastHeight()) / 2;
            $self->move(0, $diffY);
        } else {
            die ("No Such Anchor Supported");
        }
}


# throws Exception
sub up {
    my ($self) = @_;
    return $self->SUPER::up(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::up');
        my $y = $self->{geographicMapInterface}->getAllBinaryTiledLayer()->getYP() - 10;
        if ($self->keepOnMapMinY($y)) {
            $self->move(0, -10);
        }
}


# throws Exception
sub down {
    my ($self) = @_;
    return $self->SUPER::down(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::down');
        my $y = -$self->{geographicMapInterface}->getAllBinaryTiledLayer()->getYP() + 10;
        if ($self->keepOnMapMaxY($y)) {
            $self->move(0, 10);
        }
}


# throws Exception
sub right {
    my ($self) = @_;
    return $self->SUPER::right(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::right');
        my $x = $self->{geographicMapInterface}->getAllBinaryTiledLayer()->getYP() + 10;
        if ($self->keepOnMapMinX($x)) {
            $self->move(10, 0);
        }
}


# throws Exception
sub left {
    my ($self) = @_;
    return $self->SUPER::left(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::left');
        my $x = -$self->{geographicMapInterface}->getAllBinaryTiledLayer()->getYP() - 10;
        if ($self->keepOnMapMaxX($x)) {
            $self->move(-10, 0);
        }
}


sub initInputProcessors {
    my ($self) = @_;
    return $self->SUPER::initInputProcessors(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initInputProcessors');
        $self->{inputProcessorArray}->[($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP'))] = 'org::allbinary::game::input::ScrollMapUpGameInputProcessor'->new($self);
        $self->{inputProcessorArray}->[($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN'))] = 'org::allbinary::game::input::ScrollMapDownGameInputProcessor'->new($self);
        $self->{inputProcessorArray}->[($javax::microedition::lcdui::Canvas::KEY_NUM9 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM9'))] = 'org::allbinary::game::input::ScrollMapRightGameInputProcessor'->new($self);
        $self->{inputProcessorArray}->[($javax::microedition::lcdui::Canvas::KEY_NUM7 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM7'))] = 'org::allbinary::game::input::ScrollMapLeftGameInputProcessor'->new($self);
        'org::allbinary::game::input::GameInputProcessorUtil'->init($self->{inputProcessorArray});
}


# throws Exception
sub processInputKey {
    my ($self, $key) = @_;
    return $self->SUPER::processInputKey(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::processInputKey');
        $self->{inputProcessorArray}->[$key]->processEvent('org::allbinary::game::layer::AllBinaryGameLayerManager'->getNullInstance(), ($org::allbinary::game::input::event::GameKeyEvent::NONE // java::lang::Object::jstatic('org::allbinary::game::input::event::GameKeyEvent', 'NONE')));
}


# throws Exception
sub processInput {
    my ($self, $layerManager) = @_;
    return $self->SUPER::processInput(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processInput');
        try {
            my $size = $self->{inputList}->size();
            my $key = 0;
            for (my $index = 0; $index < $size; $index++) {
                my $gameKeyEvent = $self->{inputList}->get($index);
                $key = $gameKeyEvent->getKey();
                $self->processInputKey($key);
            }
            if ($self->{isSingleKeyProcessing}) {
                $self->clear();
            } else {
                $self->update();
            }
        } catch ($e) {
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{gameInputStrings}->{PROCESS_INPUT}, $e);
        }
}


sub getSpecialHeight {
    my ($self) = @_;
    return $self->SUPER::getSpecialHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpecialHeight');
        my $terrainTiledLayer = $self->{geographicMapInterface}->getAllBinaryTiledLayer();
        my $displayInfo = 'org::allbinary::graphics::displayable::DisplayInfoSingleton'->getInstance();
        if ($terrainTiledLayer->getHeight() > $displayInfo->getLastHeight()) {
            return unpack('l', pack('L', ($terrainTiledLayer->getHeight() - $displayInfo->getLastHeight()) & 0xffffffff));
        } else {
            return unpack('l', pack('L', ($displayInfo->getLastHeight() - $terrainTiledLayer->getHeight() + $terrainTiledLayer->getCellHeight()) & 0xffffffff));
        }
}


sub getSpecialWidth {
    my ($self) = @_;
    return $self->SUPER::getSpecialWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpecialWidth');
        my $terrainTiledLayer = $self->{geographicMapInterface}->getAllBinaryTiledLayer();
        my $displayInfo = 'org::allbinary::graphics::displayable::DisplayInfoSingleton'->getInstance();
        if ($terrainTiledLayer->getWidth() > $displayInfo->getLastWidth()) {
            return unpack('l', pack('L', ($terrainTiledLayer->getWidth() - $displayInfo->getLastWidth()) & 0xffffffff));
        } else {
            return unpack('l', pack('L', ($displayInfo->getLastWidth() - $terrainTiledLayer->getWidth() + $terrainTiledLayer->getCellWidth()) & 0xffffffff));
        }
}


sub keepOnMapMaxY {
    my ($self, $newY) = @_;
    return $self->SUPER::keepOnMapMaxY(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keepOnMapMaxY');
        my $y = $self->{geographicMapInterface}->getAllBinaryTiledLayer()->getYP();
        if ($y > $self->{maxBottom} + $self->{border}) {
            return 0;
        } else {
            return 1;
        }
}


sub keepOnMapMinY {
    my ($self, $newY) = @_;
    return $self->SUPER::keepOnMapMinY(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keepOnMapMinY');
        my $y = $self->{geographicMapInterface}->getAllBinaryTiledLayer()->getYP();
        if ($y < -$self->{border}) {
            return 0;
        } else {
            return 1;
        }
}


sub keepOnMapMaxX {
    my ($self, $newX) = @_;
    return $self->SUPER::keepOnMapMaxX(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keepOnMapMaxX');
        my $x = $self->{geographicMapInterface}->getAllBinaryTiledLayer()->getXP();
        if ($x < -$self->{maxRight} - $self->{border}) {
            return 0;
        } else {
            return 1;
        }
}


sub keepOnMapMinX {
    my ($self, $newX) = @_;
    return $self->SUPER::keepOnMapMinX(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keepOnMapMinX');
        my $x = $self->{geographicMapInterface}->getAllBinaryTiledLayer()->getXP();
        if ($x > $self->{border}) {
            return 0;
        } else {
            return 1;
        }
}

use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
use javax::microedition::lcdui::Graphics ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::configuration::feature::Features ();
use org::allbinary::game::configuration::feature::InputFeatureFactory ();
use org::allbinary::game::input::event::GameKeyEvent ();
use org::allbinary::game::layer::AllBinaryGameLayerManager ();
use org::allbinary::game::layer::AllBinaryTiledLayer ();
use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
use org::allbinary::layer::AllBinaryLayerManager ();
use org::allbinary::layer::event::ScrollMapEvent ();
use org::allbinary::layer::event::ScrollMapEventHandler ();
use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::game::input::PlayerGameInput ();
use org::allbinary::game::input::InputFactory ();
use org::allbinary::game::input::ScrollMapUpGameInputProcessor ();
use org::allbinary::game::input::ScrollMapDownGameInputProcessor ();
use org::allbinary::game::input::ScrollMapRightGameInputProcessor ();
use org::allbinary::game::input::ScrollMapLeftGameInputProcessor ();
use org::allbinary::game::input::GameInputProcessorUtil ();

1;

