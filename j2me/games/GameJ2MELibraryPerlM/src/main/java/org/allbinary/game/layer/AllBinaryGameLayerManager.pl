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

package org::allbinary::game::layer::AllBinaryGameLayerManager;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::layer::AllBinaryLayerManager';

tie our $NULL_ALLBINARY_LAYER_MANAGER, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };
tie our $ID, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(22) };

sub _init_fields {
    my ($self) = @_;
    $self->{backgroundBasicColor} = undef unless exists $self->{backgroundBasicColor};
    $self->{foregroundBasicColor} = undef unless exists $self->{foregroundBasicColor};
    $self->{gameInfo} = undef unless exists $self->{gameInfo};
    $self->{playerGameInputCompositeInterface} = ($org::allbinary::game::input::NullPlayerGameInputComposite::NULL_PLAYER_GAME_INPUT_COMPOSITE // java::lang::Object::jstatic('org::allbinary::game::input::NullPlayerGameInputComposite', 'NULL_PLAYER_GAME_INPUT_COMPOSITE'));
}


sub getNullInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame($org::allbinary::game::layer::AllBinaryGameLayerManager::NULL_ALLBINARY_LAYER_MANAGER, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::layer::AllBinaryGameLayerManager::NULL_ALLBINARY_LAYER_MANAGER = 'org::allbinary::game::layer::AllBinaryGameLayerManager'->new(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLACK}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE}, ($org::allbinary::game::GameInfo::NONE // java::lang::Object::jstatic('org::allbinary::game::GameInfo', 'NONE')));
        }
        return $org::allbinary::game::layer::AllBinaryGameLayerManager::NULL_ALLBINARY_LAYER_MANAGER;
}


sub new {
    my ($class, $backgroundBasicColor, $foregroundBasicColor, $gameInfo) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{backgroundBasicColor} = $backgroundBasicColor;
        $self->{foregroundBasicColor} = $foregroundBasicColor;
        my $itemColorFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::ItemColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::ItemColorFactory'))->getInstance();
        $itemColorFactory->{INVERT_PAINT} = int($self->{backgroundBasicColor} // java::lang::Object::jnpe());
        $itemColorFactory->{PAINT} = int($self->{foregroundBasicColor} // java::lang::Object::jnpe());
        $self->{gameInfo} = $gameInfo;
    return $self;
}


sub getLayerManager {
    my ($self) = @_;
    return $self->SUPER::getLayerManager(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLayerManager');
        return $self;
}


sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
}


sub getBackgroundBasicColor {
    my ($self) = @_;
    return $self->SUPER::getBackgroundBasicColor(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBackgroundBasicColor');
        return $self->{backgroundBasicColor};
}


sub setBackgroundBasicColor {
    my ($self, $backgroundBasicColor) = @_;
    return $self->SUPER::setBackgroundBasicColor(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBackgroundBasicColor');
        $self->{backgroundBasicColor} = $backgroundBasicColor;
        do { my $jo = ($java::lang::Object::jloaded{'org::allbinary::graphics::ItemColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::ItemColorFactory'))->getInstance(); $jo->{INVERT_PAINT} = int($self->{backgroundBasicColor} // java::lang::Object::jnpe()) };
}


sub getForegroundBasicColor {
    my ($self) = @_;
    return $self->SUPER::getForegroundBasicColor(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getForegroundBasicColor');
        return $self->{foregroundBasicColor};
}


sub setForegroundBasicColor {
    my ($self, $foregroundBasicColor) = @_;
    return $self->SUPER::setForegroundBasicColor(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setForegroundBasicColor');
        $self->{foregroundBasicColor} = $foregroundBasicColor;
        do { my $jo = ($java::lang::Object::jloaded{'org::allbinary::graphics::ItemColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::ItemColorFactory'))->getInstance(); $jo->{PAINT} = int($self->{foregroundBasicColor} // java::lang::Object::jnpe()) };
}


sub getGameInfo {
    my ($self) = @_;
    return $self->SUPER::getGameInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGameInfo');
        return $self->{gameInfo};
}


sub setGameInfo {
    my ($self, $gameInfo) = @_;
    return $self->SUPER::setGameInfo(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::GameInfo'))) && __PACKAGE__->can('SUPER::setGameInfo');
        $self->{gameInfo} = $gameInfo;
}


sub setLayerProcessorList {
    my ($self, $list) = @_;
    return $self->SUPER::setLayerProcessorList(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setLayerProcessorList');
        my $layerProcessorInterfaceArray = [(undef) x ($list->size())];
        my $size = scalar(@{$layerProcessorInterfaceArray});
        for (my $index = 0; $index < $size; $index++) {
            $layerProcessorInterfaceArray->[$index] = $list->{objectArray}->[$index];
        }
        $self->setLayerProcessorArray($layerProcessorInterfaceArray);
}


sub setPlayerGameInputCompositeInterface {
    my ($self, $playerGameInputCompositeInterface) = @_;
    return $self->SUPER::setPlayerGameInputCompositeInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::PlayerGameInputCompositeInterface'))) && __PACKAGE__->can('SUPER::setPlayerGameInputCompositeInterface');
        $self->{playerGameInputCompositeInterface} = $playerGameInputCompositeInterface;
}


sub getPlayerGameInputCompositeInterface {
    my ($self) = @_;
    return $self->SUPER::getPlayerGameInputCompositeInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPlayerGameInputCompositeInterface');
        return $self->{playerGameInputCompositeInterface};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::game::GameInfo ();
use org::allbinary::game::input::NullPlayerGameInputComposite ();
# lazy: use org::allbinary::game::input::PlayerGameInputCompositeInterface ();
# lazy: use org::allbinary::graphics::ItemColorFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::layer::LayerProcessor ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

