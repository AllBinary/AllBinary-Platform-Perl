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

package org::allbinary::input::automation::module::ImageComparatorConstraints;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::media::image::comparison::ImageComparatorConstraintsInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{avoidVector} = undef unless exists $self->{avoidVector};
    $self->{maxNonMatchingPixelDeltas} = 0 unless exists $self->{maxNonMatchingPixelDeltas};
    $self->{doImageComparisonEveryNthFrame} = 0 unless exists $self->{doImageComparisonEveryNthFrame};
}


sub new {
    my ($class, $doImageComparisonEveryNthFrame) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{doImageComparisonEveryNthFrame} = $doImageComparisonEveryNthFrame;
        $self->setAvoidVector(($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new());
    return $self;
}


sub getAvoidVector {
    my ($self) = @_;
        return $self->{avoidVector};
}


sub isColorAllowed {
    my ($self, $frame, $point, $color) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub isCollisionWithAvoidRectangles_j1_1 {
    my ($self, $rectangle) = @_;
        my $isCollsionWithAvoidRectangles = 0;
        my $avoidVector = $self->getAvoidVector();
        my $size = $avoidVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $avoidRectangle = $avoidVector->get($index);
            if (($java::lang::Object::jloaded{'org::allbinary::collision::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::collision::RectangleCollisionUtil'))->isCollision($avoidRectangle, $rectangle)) {
                $isCollsionWithAvoidRectangles = 1;
            }
        }
        return $isCollsionWithAvoidRectangles;
}
BEGIN { *isCollisionWithAvoidRectangles_jsig_Rectangle = \&isCollisionWithAvoidRectangles_j1_1; }


sub isCollisionWithAvoidRectangles_j1_2 {
    my ($self, $point) = @_;
        my $isCollsionWithAvoidRectangles = 0;
        my $avoidVector = $self->getAvoidVector();
        my $size = $avoidVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $avoidRectangle = $avoidVector->get($index);
            if (($java::lang::Object::jloaded{'org::allbinary::collision::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::collision::RectangleCollisionUtil'))->isCollision($avoidRectangle, $point)) {
                $isCollsionWithAvoidRectangles = 1;
                last;
            }
        }
        return $isCollsionWithAvoidRectangles;
}
BEGIN { *isCollisionWithAvoidRectangles_jsig_GPoint = \&isCollisionWithAvoidRectangles_j1_2; }

sub isCollisionWithAvoidRectangles {
    my ($invocant, @arguments) = @_;
    return isCollisionWithAvoidRectangles_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method isCollisionWithAvoidRectangles takes " . scalar(@arguments) . " arguments";
}

sub isCollisionWithAvoidRectangles_j1 {
    my ($invocant, @arguments) = @_;
    return isCollisionWithAvoidRectangles_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return isCollisionWithAvoidRectangles_j1_2($invocant, @arguments);
}


sub setAvoidVector {
    my ($self, $avoidVector) = @_;
        $self->{avoidVector} = $avoidVector;
}


sub getMaxNonMatchingPixelDeltas {
    my ($self) = @_;
        return $self->{maxNonMatchingPixelDeltas};
}


sub setMaxNonMatchingPixelDeltas {
    my ($self, $maxNonMatchingPixelDeltas) = @_;
        $self->{maxNonMatchingPixelDeltas} = $maxNonMatchingPixelDeltas;
}


sub isFrameAllowed {
    my ($self, $frame) = @_;
        my $remainder = (do { use integer; ((((($frame + 1) & 4294967295) ^ 2147483648) - 2147483648)) % $self->{doImageComparisonEveryNthFrame} });
        $self->{logUtil}->putF(" Frame: " . $frame . " remainder: " . $remainder . " this.doImageComparisonEveryNthFrame: " . $self->{doImageComparisonEveryNthFrame}, $self, "isCollisionWithAvoidRectangles");
        if ($remainder == 0) {
            return 1;
        } else {
            return 0;
        }
}


# throws Exception
sub isImageValid {
    my ($self, $bufferedImage) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub log {
    my ($self) = @_;
        my $avoidVector = $self->getAvoidVector();
        my $size = $avoidVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $avoidRectangle = $avoidVector->get($index);
            $self->{logUtil}->putF("Avoid Rectangle: " . ($avoidRectangle // 'null'), $self, "log");
        }
}

use java::lang::Object ();
# use java::awt::Color ();
# use java::awt::Rectangle ();
# use java::awt::image::BufferedImage ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::collision::RectangleCollisionUtil ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::media::image::comparison::ImageComparatorConstraintsInterface ();

1;

