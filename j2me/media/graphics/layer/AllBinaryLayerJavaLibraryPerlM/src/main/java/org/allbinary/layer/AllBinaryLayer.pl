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

package org::allbinary::layer::AllBinaryLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::layer::Layer','org::allbinary::layer::LayerInterface';

tie our $NULL_ALLBINARY_LAYER, 'java::lang::LazyStatic', sub { 'org::allbinary::layer::AllBinaryLayer'->new('org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING}, ($org::allbinary::graphics::RectangleFactory::SINGLETON // java::lang::Object::jstatic('org::allbinary::graphics::RectangleFactory', 'SINGLETON')), ($org::allbinary::view::ViewPositionBase::NULL_VIEW_POSITION // java::lang::Object::jstatic('org::allbinary::view::ViewPositionBase', 'NULL_VIEW_POSITION'))) };
our $TYPE = "Type: ";

sub _init_fields {
    my ($self) = @_;
    $self->{viewPositionEvent} = 'org::allbinary::view::event::ViewPositionEvent'->new($self);
    $self->{halfWidth} = 0 unless exists $self->{halfWidth};
    $self->{halfHeight} = 0 unless exists $self->{halfHeight};
    $self->{name} = undef unless exists $self->{name};
    $self->{viewPosition} = ($org::allbinary::view::ViewPositionBase::NULL_VIEW_POSITION // java::lang::Object::jstatic('org::allbinary::view::ViewPositionBase', 'NULL_VIEW_POSITION'));
}


sub new {
    my ($class, $name, $rectangle, $viewPosition) = @_;
    my $self = $class->SUPER::new($rectangle->getWidth(), $rectangle->getHeight());
    _init_fields($self);
        # super(...) made $self above
        my $localName = undef;
        $localName = java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append($name)->append('org::allbinary::string::CommonSeps'->getInstance()->{COLON})->append(sprintf("%x", 'org::allbinary::TsUtil'->getInstance()->hashCode($self))));
        $self->{name} = $localName;
        my $point = $rectangle->getPoint();
        $self->setPosition($point->getX(), $point->getY(), $point->getZ());
        $self->setHalfWidth((POSIX::floor(($self->getWidth()) / (2 ** (1)))));
        $self->setHalfHeight((POSIX::floor(($self->getHeight()) / (2 ** (1)))));
        $self->{viewPosition} = $viewPosition;
        $self->{viewPosition}->setAllbinaryLayer($self);
    return $self;
}


sub setPosition {
    my ($self, $x, $y, $z) = @_;
    return $self->SUPER::setPosition(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::setPosition');
        $self->SUPER::setPosition($x, $y, $z);
}


sub moveDXYZ {
    my ($self, $dx, $dy, $dz) = @_;
    return $self->SUPER::moveDXYZ(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::moveDXYZ');
        $self->SUPER::moveDXYZ($dx, $dy, $dz);
}


sub getXP {
    my ($self) = @_;
    return $self->SUPER::getXP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getXP');
        return unpack('l', pack('L', ($self->SUPER::getXP()) & 0xffffffff));
}


sub getYP {
    my ($self) = @_;
    return $self->SUPER::getYP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getYP');
        return unpack('l', pack('L', ($self->SUPER::getYP()) & 0xffffffff));
}


sub getZP {
    my ($self) = @_;
    return $self->SUPER::getZP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getZP');
        return unpack('l', pack('L', ($self->SUPER::getZP()) & 0xffffffff));
}


sub getWidth {
    my ($self) = @_;
    return $self->SUPER::getWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWidth');
        return unpack('l', pack('L', ($self->SUPER::getWidth()) & 0xffffffff));
}


sub getHeight {
    my ($self) = @_;
    return $self->SUPER::getHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHeight');
        return unpack('l', pack('L', ($self->SUPER::getHeight()) & 0xffffffff));
}


sub setVisible {
    my ($self, $visible) = @_;
    return $self->SUPER::setVisible(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setVisible');
        $self->SUPER::setVisible($visible);
}


sub isVisible {
    my ($self) = @_;
    return $self->SUPER::isVisible(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isVisible');
        return $self->SUPER::isVisible();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->SUPER::paint($graphics);
}


# throws Exception
sub onChangeEvent {
    my ($self, $layerManagerEvent) = @_;
    return $self->SUPER::onChangeEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::view::event::ViewPositionEvent'))) && __PACKAGE__->can('SUPER::onChangeEvent');
}


sub paintThreed {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintThreed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintThreed');
}


sub getX2 {
    my ($self) = @_;
    return $self->SUPER::getX2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getX2');
        return unpack('l', pack('L', ($self->getXP() + $self->getWidth()) & 0xffffffff));
}


sub getY2 {
    my ($self) = @_;
    return $self->SUPER::getY2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getY2');
        return unpack('l', pack('L', ($self->getYP() + $self->getHeight()) & 0xffffffff));
}


sub getZ2 {
    my ($self) = @_;
    return $self->SUPER::getZ2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getZ2');
        return unpack('l', pack('L', (int(($self->getZP() + $self->getDepth()))) & 0xffffffff));
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
        return $self->{name};
}


sub setHalfWidth {
    my ($self, $halfWidth) = @_;
    return $self->SUPER::setHalfWidth(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setHalfWidth');
        $self->{halfWidth} = $halfWidth;
}


sub getHalfWidth {
    my ($self) = @_;
    return $self->SUPER::getHalfWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHalfWidth');
        return unpack('l', pack('L', ($self->{halfWidth}) & 0xffffffff));
}


sub setHalfHeight {
    my ($self, $halfHeight) = @_;
    return $self->SUPER::setHalfHeight(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setHalfHeight');
        $self->{halfHeight} = $halfHeight;
}


sub getHalfHeight {
    my ($self) = @_;
    return $self->SUPER::getHalfHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHalfHeight');
        return unpack('l', pack('L', ($self->{halfHeight}) & 0xffffffff));
}


sub getHalfDepth {
    my ($self) = @_;
    return $self->SUPER::getHalfDepth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHalfDepth');
        return unpack('l', pack('L', (int(int($self->getDepth()) / 2)) & 0xffffffff));
}


sub getViewPosition {
    my ($self) = @_;
    return $self->SUPER::getViewPosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getViewPosition');
        return $self->{viewPosition};
}


sub setViewPosition {
    my ($self, $viewPosition) = @_;
    return $self->SUPER::setViewPosition(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::view::ViewPositionBase'))) && __PACKAGE__->can('SUPER::setViewPosition');
        $self->{viewPosition} = $viewPosition;
}


sub getGroupInterface {
    my ($self) = @_;
    return $self->SUPER::getGroupInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGroupInterface');
        return 'org::allbinary::game::identification::BasicGroupFactory'->getInstance()->{NONE_ARRAY};
}


sub implmentsTickableInterface {
    my ($self) = @_;
    return $self->SUPER::implmentsTickableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::implmentsTickableInterface');
        return 0;
}


sub implmentsGameInputInterface {
    my ($self) = @_;
    return $self->SUPER::implmentsGameInputInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::implmentsGameInputInterface');
        return 0;
}


sub implmentsArtificialIntelligenceCompositeInterface {
    my ($self) = @_;
    return $self->SUPER::implmentsArtificialIntelligenceCompositeInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::implmentsArtificialIntelligenceCompositeInterface');
        return 0;
}


sub implmentsCollidableInterface {
    my ($self) = @_;
    return $self->SUPER::implmentsCollidableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::implmentsCollidableInterface');
        return 0;
}


sub implementsThreedInterface {
    my ($self) = @_;
    return $self->SUPER::implementsThreedInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::implementsThreedInterface');
        return 'org::allbinary::graphics::opengles::OpenGLFeatureUtil'->getInstance()->isAnyThreed();
}


sub getType {
    my ($self) = @_;
    return $self->SUPER::getType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getType');
        return unpack('l', pack('L', (-1) & 0xffffffff));
}


sub getMultiPlayerType {
    my ($self) = @_;
    return $self->SUPER::getMultiPlayerType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMultiPlayerType');
        return unpack('l', pack('L', (-1) & 0xffffffff));
}


sub toStringAppend {
    my ($self, $stringBuffer) = @_;
    return $self->SUPER::toStringAppend(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::string::StringMaker'))) && __PACKAGE__->can('SUPER::toStringAppend');
        my $commonSeps = 'org::allbinary::string::CommonSeps'->getInstance();
        my $positionStrings = 'org::allbinary::math::PositionStrings'->getInstance();
        my $commonLabels = 'org::allbinary::string::CommonLabels'->getInstance();
        $stringBuffer->append($self->getName());
        $stringBuffer->append($commonSeps->{COLON});
        $stringBuffer->append($org::allbinary::layer::AllBinaryLayer::TYPE);
        $stringBuffer->appendint($self->getType());
        $stringBuffer->append($commonSeps->{SPACE});
        $stringBuffer->append($positionStrings->{X_LABEL});
        $stringBuffer->appendint($self->getXP());
        $stringBuffer->append($commonSeps->{SPACE});
        $stringBuffer->append($positionStrings->{Y_LABEL});
        $stringBuffer->appendint($self->getYP());
        $stringBuffer->append($commonSeps->{SPACE});
        $stringBuffer->append($positionStrings->{Z_LABEL});
        $stringBuffer->appendint($self->getZP());
        $stringBuffer->append($commonSeps->{SPACE});
        $stringBuffer->append($commonLabels->{WIDTH_LABEL});
        $stringBuffer->appendint($self->getWidth());
        $stringBuffer->append($commonSeps->{SPACE});
        $stringBuffer->append($commonLabels->{HEIGHT_LABEL});
        $stringBuffer->appendint($self->getHeight());
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
        $self->toStringAppend($stringBuffer);
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Graphics ();
use org::allbinary::game::identification::BasicGroupFactory ();
use org::allbinary::game::identification::Group ();
use org::allbinary::graphics::GPoint ();
use org::allbinary::graphics::Rectangle ();
use org::allbinary::graphics::RectangleFactory ();
use org::allbinary::graphics::opengles::OpenGLFeatureUtil ();
use org::allbinary::TsUtil ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::math::PositionStrings ();
use org::allbinary::string::CommonLabels ();
use org::allbinary::string::CommonSeps ();
use org::allbinary::view::ViewPositionBase ();
use org::allbinary::view::event::ViewPositionEvent ();
use org::allbinary::layer::Layer ();
use org::allbinary::layer::LayerInterface ();

1;

