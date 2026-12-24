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

package org::allbinary::animation::VectorRotationGenerator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::animation::VectorRotationGenerator'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{vectorAnimationUtil} = ($java::lang::Object::jloaded{'org::allbinary::animation::VectorAnimationUtil'} // java::lang::Object::jload('org::allbinary::animation::VectorAnimationUtil'))->getInstance();
    $self->{angleFactory} = ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance();
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::animation::VectorRotationGenerator::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance_j1 {
    my ($self, $vectorRotationInfo) = @_;
        return $self->getInstanceFrames($vectorRotationInfo->getWidth(), $vectorRotationInfo->getHeight(), $vectorRotationInfo->getPoints(), $vectorRotationInfo->getTotalFrames());
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}


sub getInstanceFrames {
    my ($self, $width, $height, $points, $frames) = @_;
        try {
            my $totalAngle = $self->{angleFactory}->{TOTAL_ANGLE};
            my $angleIncrement = ((((int($totalAngle / $frames)) & 4294967295) ^ 2147483648) - 2147483648);
            my $pointsBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(((((int($totalAngle / $angleIncrement)) & 4294967295) ^ 2147483648) - 2147483648));
            my $pointBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(scalar(@{$points}));
            my $pointFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance();
            my $size = scalar(@{$points});
            for (my $index = 0; $index < $size; $index++) {
                $pointBasicArrayList->add($pointFactory->createXY($points->[$index]->[0], $points->[$index]->[1]));
            }
            my $index = 0;
            while ($index < $totalAngle) {
                $pointsBasicArrayList->add($self->getListAtAngle($width, $height, $pointBasicArrayList, $self->{angleFactory}->getAt($index)));
                $index = (((($index + ($angleIncrement)) & 4294967295) ^ 2147483648) - 2147483648);
            }
            my $newPoints = $self->{vectorAnimationUtil}->toAnimationArrayFromListOfPointListWithPointsPerFrame($pointsBasicArrayList, $pointBasicArrayList->size());
            return $newPoints;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{GET_INSTANCE}, $e);
            return ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_INT_ARRAY_ARRAY_ARRAY};
            } else { die $jexception; }}
}


# throws Exception
sub getListAtAngle {
    my ($self, $width, $height, $pointBasicArrayList, $angle) = @_;
        my $graphicsPipe = ($java::lang::Object::jloaded{'org::allbinary::graphics::pipeline::BasicGraphicsPipeline'} // java::lang::Object::jload('org::allbinary::graphics::pipeline::BasicGraphicsPipeline'))->new($pointBasicArrayList);
        $graphicsPipe->createMatrix();
        $graphicsPipe->translate(((((-((do { use integer; $width >> 1 }))) & 4294967295) ^ 2147483648) - 2147483648), ((((-((do { use integer; $height >> 1 }))) & 4294967295) ^ 2147483648) - 2147483648));
        $graphicsPipe->rotateToAngle($angle);
        $graphicsPipe->translate((do { use integer; $width >> 1 }), (do { use integer; $height >> 1 }));
        return $graphicsPipe->getMatrix();
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::pipeline::BasicGraphicsPipeline ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::math::Angle ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListS ();
# lazy: use org::allbinary::vector::VectorInfo ();
# lazy: use org::allbinary::animation::VectorAnimationUtil ();

1;

