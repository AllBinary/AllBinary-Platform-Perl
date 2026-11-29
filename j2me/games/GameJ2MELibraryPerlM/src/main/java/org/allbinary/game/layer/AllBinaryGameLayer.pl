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

package org::allbinary::game::layer::AllBinaryGameLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::layer::AllBinaryLayer','org::allbinary::view::event::ViewPositionEventListenerInterface','org::allbinary::image::opengles::OpenGLSurfaceChangedInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = 'org::allbinary::string::CommonStrings'->getInstance();
    $self->{basicSetColorUtil} = 'org::allbinary::graphics::color::BasicColorSetUtil'->getInstance();
    $self->{RED} = 'org::allbinary::graphics::color::BasicColorFactory'->getInstance()->{RED};
    $self->{paintable} = __PACKAGE__->createPaintable();
    $self->{gameKeyEventList} = 'org::allbinary::util::BasicArrayListD'->new();
}


sub createPaintable {
    my ($class) = @_;
        if (($org::allbinary::game::layer::SWTUtil::isSWT // java::lang::Object::jstatic('org::allbinary::game::layer::SWTUtil', 'isSWT'))) {
            return 'org::allbinary::game::layer::SWTBlackPaintable'->new();
        }
        return 'org::allbinary::graphics::paint::NullPaintable'->getInstance();
}


sub new {
    my ($class, $name, $layerInfo, $viewPosition) = @_;
    my $self = $class->SUPER::new($name, $layerInfo, $viewPosition);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub set {
    my ($self, $gl) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::set');
        die ($self->{commonStrings}->{NOT_IMPLEMENTED});
}


sub move {
    my ($self) = @_;
    return $self->SUPER::move(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::move');
}


sub getGameKeyEventList {
    my ($self) = @_;
    return $self->SUPER::getGameKeyEventList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGameKeyEventList');
        return $self->{gameKeyEventList};
}


# throws Exception
sub processInput {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processInput(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processInput');
        die ($self->{commonStrings}->{NOT_IMPLEMENTED});
}


# throws Exception
sub processTick {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processTick(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processTick');
        die ($self->{commonStrings}->{NOT_IMPLEMENTED});
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        'org::allbinary::logic::communication::log::ForcedLogUtil'->log('org::allbinary::logic::util::event::EventStrings'->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


# throws Exception
sub onViewPositionChangeEvent {
    my ($self) = @_;
    return $self->SUPER::onViewPositionChangeEvent(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::onViewPositionChangeEvent');
        $self->onChangeEvent($self->{viewPositionEvent});
}


# throws Exception
sub onChangeEvent {
    my ($self, $layerManagerEvent) = @_;
    return $self->SUPER::onChangeEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::view::event::ViewPositionEvent'))) && __PACKAGE__->can('SUPER::onChangeEvent');
        if ('org::allbinary::game::layer::GameLayerUtil'->isOnScreen($self)) {
            $self->setVisible(1);
        } else {
            $self->setVisible(0);
        }
}


sub paintFirst {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintFirst(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintFirst');
        $self->{paintable}->paint($graphics);
}


sub paintDebug {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintDebug(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintDebug');
        my $viewPosition = $self->getViewPosition();
        my $viewX = $viewPosition->getX();
        my $viewY = $viewPosition->getY();
        $self->{basicSetColorUtil}->setBasicColorP($graphics, $self->{RED});
        $graphics->drawRect($viewX, $viewY, $self->getWidth(), $self->getHeight());
}


sub setWidth {
    my ($self, $width) = @_;
    return $self->SUPER::setWidth(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setWidth');
        $self->SUPER::setLayerWidth($width);
        $self->setHalfWidth(POSIX::floor(($width) / (2 ** (1))));
}


sub setHeight {
    my ($self, $height) = @_;
    return $self->SUPER::setHeight(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setHeight');
        $self->SUPER::setLayerHeight($height);
        $self->setHalfHeight(POSIX::floor(($height) / (2 ** (1))));
}

use java::lang::Object ();
use javax::microedition::khronos::opengles::GL ();
use javax::microedition::lcdui::Graphics ();
use org::allbinary::graphics::Rectangle ();
use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::graphics::color::BasicColorSetUtil ();
use org::allbinary::graphics::paint::NullPaintable ();
use org::allbinary::graphics::paint::Paintable ();
use org::allbinary::image::opengles::OpenGLSurfaceChangedInterface ();
use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::layer::AllBinaryLayerManager ();
use org::allbinary::logic::communication::log::ForcedLogUtil ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::logic::util::event::EventStrings ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::view::ViewPositionBase ();
use org::allbinary::view::event::ViewPositionEvent ();
use org::allbinary::view::event::ViewPositionEventListenerInterface ();
use org::allbinary::game::layer::SWTUtil ();
use org::allbinary::game::layer::SWTBlackPaintable ();
use org::allbinary::game::layer::GameLayerUtil ();

1;

