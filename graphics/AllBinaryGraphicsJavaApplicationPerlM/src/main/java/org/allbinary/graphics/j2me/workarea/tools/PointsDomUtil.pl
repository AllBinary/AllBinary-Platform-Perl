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

package org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{LINES} = "lines";
    $self->{POINTONE} = "pointOne";
    $self->{POINTTWO} = "pointTwo";
    $self->{ROTATEDPOINTONE} = "rotatedPointOne";
    $self->{ROTATEDPOINTTWO} = "rotatedPointTwo";
    $self->{LINE} = "line";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil::instance;
}


# throws Exception
sub toDom {
    my ($self, $canvasDom, $pointVector) = @_;
        my $tempPointVector = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::PointsUtil'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::PointsUtil'))->getInstance()->doTransforms($pointVector, $canvasDom->getAngle(), ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY($canvasDom->getDimension()->getWidth(), $canvasDom->getDimension()->getHeight()));
        my $document = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::WorkAreaJPanel'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::WorkAreaJPanel'))->getDocument();
        my $linesNode = $document->createElement($self->{LINES});
        my $size2 = $tempPointVector->size();
        my $size = $pointVector->size();
        my $firstPoint = undef;
        my $rotatedFirstPoint = undef;
        my $index = 0;
        if ($index < $size && $index < $size2) {
            $rotatedFirstPoint = $tempPointVector->get($index);
            $firstPoint = $pointVector->get($index);
            (++$index > 2147483647 && ($index = -2147483648));
        }
        while ($index < $size && $index < $size2) {
            my $lineNode = $document->createElement($self->{LINE});
            my $rotatedSecondPoint = $tempPointVector->get($index);
            my $secondPoint = $pointVector->get($index);
            my $pointOneNode = $self->getPointNode($firstPoint, $self->{POINTONE});
            my $pointTwoNode = $self->getPointNode($secondPoint, $self->{POINTTWO});
            my $rotatedPointOneNode = $self->getPointNode($rotatedFirstPoint, $self->{ROTATEDPOINTONE});
            my $rotatedPointTwoNode = $self->getPointNode($rotatedSecondPoint, $self->{ROTATEDPOINTTWO});
            $lineNode->appendChild($pointOneNode);
            $lineNode->appendChild($pointTwoNode);
            $lineNode->appendChild($rotatedPointOneNode);
            $lineNode->appendChild($rotatedPointTwoNode);
            $firstPoint = $secondPoint;
            $rotatedFirstPoint = $rotatedSecondPoint;
            $linesNode->appendChild($lineNode);
            (++$index > 2147483647 && ($index = -2147483648));
        }
        return $linesNode;
}


sub getPointNode {
    my ($self, $point, $pointName) = @_;
        my $document = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::WorkAreaJPanel'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::WorkAreaJPanel'))->getDocument();
        my $pointNode = $document->createElement($pointName);
        my $xNode = $document->createElement(($java::lang::Object::jloaded{'org::allbinary::math::PositionStrings'} // java::lang::Object::jload('org::allbinary::math::PositionStrings'))->getInstance()->{X});
        my $xTextNode = $document->createTextNode(("" . ($point->getX())));
        $xNode->appendChild($xTextNode);
        my $yNode = $document->createElement(($java::lang::Object::jloaded{'org::allbinary::math::PositionStrings'} // java::lang::Object::jload('org::allbinary::math::PositionStrings'))->getInstance()->{Y});
        my $yTextNode = $document->createTextNode(("" . ($point->getY())));
        $yNode->appendChild($yTextNode);
        $pointNode->appendChild($xNode);
        $pointNode->appendChild($yNode);
        return $pointNode;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::j2me::workarea::WorkAreaJPanel ();
# lazy: use org::allbinary::graphics::j2me::workarea::canvas::CanvasDom ();
# lazy: use org::allbinary::math::PositionStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::PointsUtil ();

1;

