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

package org::allbinary::media::image::comparison::motion::AllMotionRectangles;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::image::comparison::motion::MotionRectangles';

our $NAME = "allMotionRectangles_";


sub new {
    my ($class, $imageComparisonResult) = @_;
    my $self = $class->SUPER::new($NAME, $imageComparisonResult);
        # super(...) made $self above
        $self->createMotionRectangles($imageComparisonResult);
    return $self;
}


# throws Exception
sub createMotionRectangles {
    my ($self, $imageComparisonInfo) = @_;
    return $self->SUPER::createMotionRectangles(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::image::comparison::ImageComparisonResult'))) && __PACKAGE__->can('SUPER::createMotionRectangles');
        my $vector = $imageComparisonInfo->getNonMatchingPixelVector();
        my $size = $vector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $pixelDelta = $vector->get($index);
            $self->addPixelDeltaToAMotionRectangle($pixelDelta);
        }
}


# throws Exception
sub addPixelDeltaToExistingMotionRectangle {
    my ($self, $pixelDelta) = @_;
    return $self->SUPER::addPixelDeltaToExistingMotionRectangle(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::image::comparison::pixel::PixelDelta'))) && __PACKAGE__->can('SUPER::addPixelDeltaToExistingMotionRectangle');
        my $vector = $self->getVector();
        my $size = $vector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $motionRectangle = $vector->get($index);
            if ($self->shouldPixelDeltaPartOfMotionRectangle($motionRectangle, $pixelDelta)) {
                my $newWidth = $pixelDelta->getPoint()->getX() - $motionRectangle->getRectangle()->{x};
                my $newHeight = $pixelDelta->getPoint()->getY() - $motionRectangle->getRectangle()->{y};
                if ($newWidth < $motionRectangle->getRectangle()->{width}) {
                    $newWidth = $motionRectangle->getRectangle()->{width};
                }
                if ($newHeight < $motionRectangle->getRectangle()->{height}) {
                    $newHeight = $motionRectangle->getRectangle()->{height};
                }
                $motionRectangle->getRectangle()->setSize($newWidth, $newHeight);
                return 1;
            }
        }
        return 0;
}


# throws Exception
sub addPixelDeltaToAMotionRectangle {
    my ($self, $pixelDelta) = @_;
    return $self->SUPER::addPixelDeltaToAMotionRectangle(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::image::comparison::pixel::PixelDelta'))) && __PACKAGE__->can('SUPER::addPixelDeltaToAMotionRectangle');
        if (!($self->addPixelDeltaToExistingMotionRectangle($pixelDelta))) {
            my $newRectangle = 'java::awt::Rectangle'->new($pixelDelta->getPoint()->getX(), $pixelDelta->getPoint()->getY(), 1, 1);
            my $motionRectangle = ($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::motion::MotionRectangle'} // java::lang::Object::jload('org::allbinary::media::image::comparison::motion::MotionRectangle'))->new($newRectangle);
            $motionRectangle->getPixelDeltaVector()->add($pixelDelta);
            $self->getVector()->add($motionRectangle);
        }
}


# throws Exception
sub shouldPixelDeltaPartOfMotionRectangle {
    my ($self, $motionRectangle, $pixelDelta) = @_;
    return $self->SUPER::shouldPixelDeltaPartOfMotionRectangle(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::image::comparison::pixel::PixelDelta'))) && __PACKAGE__->can('SUPER::shouldPixelDeltaPartOfMotionRectangle');
        my $isPixelLeftOfTheRectangle = 0;
        if (do { my $jc = $motionRectangle->getRectangle()->{y}; $jc } > $pixelDelta->getPoint()->getY()) {
            die java::lang::Throwable::jnew('java::lang::Exception', "PixelAboveTheRectangle");
        }
        if (do { my $jc = $motionRectangle->getRectangle()->{x}; $jc } > $pixelDelta->getPoint()->getX()) {
            $isPixelLeftOfTheRectangle = 1;
        }
        if (!($isPixelLeftOfTheRectangle)) {
            return $self->isPixelDeltaLikelyPartOfMotionRectangle($motionRectangle, $pixelDelta);
        }
        return 0;
}


# throws Exception
sub isPixelDeltaLikelyPartOfMotionRectangle {
    my ($self, $motionRectangle, $pixelDelta) = @_;
    return $self->SUPER::isPixelDeltaLikelyPartOfMotionRectangle(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::image::comparison::pixel::PixelDelta'))) && __PACKAGE__->can('SUPER::isPixelDeltaLikelyPartOfMotionRectangle');
        my $maxX = do { my $jc = $motionRectangle->getRectangle()->{x}; $jc } + $motionRectangle->getRectangle()->{width};
        my $maxY = do { my $jc = $motionRectangle->getRectangle()->{y}; $jc } + $motionRectangle->getRectangle()->{height};
        my $horizontalDistance = (((($pixelDelta->getPoint()->getX() - $maxX) & 4294967295) ^ 2147483648) - 2147483648);
        my $verticalDistance = (((($pixelDelta->getPoint()->getY() - $maxY) & 4294967295) ^ 2147483648) - 2147483648);
        if ($horizontalDistance < $self->{MAX_PIXEL_DISTANCE_THRESHOLD} && $verticalDistance < $self->{MAX_PIXEL_DISTANCE_THRESHOLD}) {
            return 1;
        }
        return 0;
}

use java::lang::Object ();
# use java::awt::Rectangle ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::media::image::comparison::ImageComparisonResult ();
# lazy: use org::allbinary::media::image::comparison::pixel::PixelDelta ();
use org::allbinary::media::image::comparison::motion::MotionRectangles ();
# lazy: use org::allbinary::media::image::comparison::motion::MotionRectangle ();

1;

