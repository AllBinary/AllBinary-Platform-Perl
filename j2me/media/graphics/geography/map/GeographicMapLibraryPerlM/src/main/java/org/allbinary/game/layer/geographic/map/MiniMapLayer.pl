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

package org::allbinary::game::layer::geographic::map::MiniMapLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::layer::AllBinaryLayer','org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventListenerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{allBinaryTiledLayer} = undef unless exists $self->{allBinaryTiledLayer};
    $self->{geographicMapCellPositionFactory} = undef unless exists $self->{geographicMapCellPositionFactory};
    $self->{list} = undef unless exists $self->{list};
    $self->{basicColorList} = undef unless exists $self->{basicColorList};
    $self->{positionList} = undef unless exists $self->{positionList};
    $self->{animationInterface} = undef unless exists $self->{animationInterface};
}


sub new {
    my ($class, $geographicMapInterface, $viewPosition) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY(0, $viewPosition->getY()), $geographicMapInterface->getAllBinaryTiledLayer()->getWidth(), $geographicMapInterface->getAllBinaryTiledLayer()->getHeight()), $viewPosition);
    _init_fields($self);
        # super(...) made $self above
        $self->{allBinaryTiledLayer} = $geographicMapInterface->getAllBinaryTiledLayer();
        $self->{geographicMapCellPositionFactory} = $geographicMapInterface->getGeographicMapCellPositionFactory();
        $self->{animationInterface} = ($java::lang::Object::jloaded{'org::allbinary::animation::vector::CircleFilledAnimation'} // java::lang::Object::jload('org::allbinary::animation::vector::CircleFilledAnimation'))->new($self->{allBinaryTiledLayer}->getCellWidth(), $self->{allBinaryTiledLayer}->getCellHeight(), ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE});
        $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->{basicColorList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->{positionList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler'))->getInstance()->addListener($self);
        $self->init();
    return $self;
}


# throws Exception
sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        $self->{allBinaryTiledLayer}->setPosition($self->{x}, $self->{y}, $self->{z});
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


# throws Exception
sub onRemoveGeographicMapCellPositionEvent {
    my ($self, $geographicMapCellPositionEvent) = @_;
    return $self->SUPER::onRemoveGeographicMapCellPositionEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEvent'))) && __PACKAGE__->can('SUPER::onRemoveGeographicMapCellPositionEvent');
        my $colorCompositeInterface = $geographicMapCellPositionEvent->getSource();
        my $index = $self->{list}->indexOf($colorCompositeInterface);
        if ($index >= 0) {
            $self->{list}->removeAt($index);
            $self->{basicColorList}->removeAt($index);
            $self->{positionList}->removeAt($index);
        }
}


# throws Exception
sub onGeographicMapCellPositionEvent {
    my ($self, $geographicMapCellPositionEvent) = @_;
    return $self->SUPER::onGeographicMapCellPositionEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEvent'))) && __PACKAGE__->can('SUPER::onGeographicMapCellPositionEvent');
        my $colorCompositeInterface = $geographicMapCellPositionEvent->getSource();
        my $layerIndex = -1;
        my $size = $self->{list}->size();
        my $nextColorCompositeInterface = undef;
        for (my $index = 0; $index < $size; $index++) {
            $nextColorCompositeInterface = $self->{list}->get($index);
            if (java::lang::Object::jsame($nextColorCompositeInterface, $colorCompositeInterface)
            ) {
                $layerIndex = $index;
                last;
            }
        }
        my $geographicMapCellPosition = $self->{geographicMapCellPositionFactory}->getInstance($geographicMapCellPositionEvent->getGeographicMapCellPosition());
        my $point = $geographicMapCellPosition->getPoint();
        if ($layerIndex == -1) {
            $self->{list}->add($colorCompositeInterface);
            my $basicColor = $colorCompositeInterface->getBasicColorP();
            $self->{basicColorList}->add($basicColor);
            $self->{positionList}->add($point);
            $layerIndex = (((($self->{basicColorList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648);
        } else {
            $self->{positionList}->set($layerIndex, $point);
        }
}


sub paintDots {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintDots(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintDots');
        my $localPositionList = $self->{positionList};
        my $localBasicColorList = $self->{basicColorList};
        my $length = $localPositionList->size();
        my $point = undef;
        my $basicColor = undef;
        for (my $index = $length; (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $point = $localPositionList->get($index);
            $basicColor = $localBasicColorList->get($index);
            $graphics->setColor(int($basicColor // java::lang::Object::jnpe()));
            $self->{animationInterface}->setBasicColorP($basicColor);
            $self->{animationInterface}->paintXY($graphics, (((($point->getX() + $self->{x}) & 4294967295) ^ 2147483648) - 2147483648), (((($point->getY() + $self->{y}) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{allBinaryTiledLayer}->paint($graphics);
        $self->paintDots($graphics);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::animation::vector::CircleFilledAnimation ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::color::ColorCompositeInterface ();
use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEvent ();
# lazy: use org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler ();
use org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventListenerInterface ();
# lazy: use org::allbinary::view::ViewPositionBase ();

1;

