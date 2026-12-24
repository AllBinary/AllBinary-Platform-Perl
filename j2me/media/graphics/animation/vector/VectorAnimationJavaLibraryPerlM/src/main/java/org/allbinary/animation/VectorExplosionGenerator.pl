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

package org::allbinary::animation::VectorExplosionGenerator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::animation::VectorExplosionGenerator'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{RANDOM} = ($java::lang::Object::jloaded{'org::allbinary::animation::VectorExplosionType'} // java::lang::Object::jload('org::allbinary::animation::VectorExplosionType'))->new();
    $self->{ROTATION} = ($java::lang::Object::jloaded{'org::allbinary::animation::VectorExplosionType'} // java::lang::Object::jload('org::allbinary::animation::VectorExplosionType'))->new();
    $self->{vectorAnimationUtil} = ($java::lang::Object::jloaded{'org::allbinary::animation::VectorAnimationUtil'} // java::lang::Object::jload('org::allbinary::animation::VectorAnimationUtil'))->getInstance();
    $self->{randomRotationFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::pipeline::RandomRotationFactory'} // java::lang::Object::jload('org::allbinary::graphics::pipeline::RandomRotationFactory'))->getInstance();
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::animation::VectorExplosionGenerator::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub createList {
    my ($self, $list, $howMuch, $type) = @_;
        my $point = undef;
        my $size = $list->size();
        my $points = [map { [(0) x (2)] } 1 .. ($size)];
        for (my $index = 0; $index < $size; $index++) {
            $point = $list->{objectArray}->[$index];
            do { my $ja = $points->[$index]; my $ji = 0; $ja->[$ji] = $point->getX() };
            do { my $ja = $points->[$index]; my $ji = 1; $ja->[$ji] = $point->getY() };
        }
        return $self->createListFromPoints($list, $points, $howMuch, $type);
}


# throws Exception
sub getInstance_j3 {
    my ($self, $points, $howMuch, $type) = @_;
        my $pointsBasicArrayList = $self->getInstanceStartFrame($points, $howMuch, $type, 1);
        my $tempBasicArrayList = $pointsBasicArrayList->{objectArray}->[0];
        my $newPoints = $self->{vectorAnimationUtil}->toAnimationArrayFromListOfPointListWithPointsPerFrame($pointsBasicArrayList, $tempBasicArrayList->size());
        return $newPoints;
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub getInstanceStartFrame {
    my ($self, $points, $howMuch, $type, $startFrame) = @_;
        try {
            my $pointsBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new($howMuch);
            $pointsBasicArrayList->add($self->createPointsBasicArrayList($points));
            my $frameIndex = 0;
            my $tempBasicArrayList = undef;
            my $pointBasicArrayList = undef;
            while ($frameIndex < $howMuch) {
                $tempBasicArrayList = $pointsBasicArrayList->{objectArray}->[$frameIndex];
                $pointBasicArrayList = $self->createListFromPoints($tempBasicArrayList, $points, $howMuch, $type);
                $pointsBasicArrayList->add($pointBasicArrayList);
                (++$frameIndex > 2147483647 && ($frameIndex = -2147483648));
            }
            if (!($startFrame)) {
                $pointsBasicArrayList->removeAt(0);
            }
            return $pointsBasicArrayList;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub createListFromPoints {
    my ($self, $tempBasicArrayList, $points, $howMuch, $type) = @_;
        my $index = 0;
        my $pointBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $sectionBasicArrayList = undef;
        while ($index < scalar(@{$points})) {
            $sectionBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            while ($points->[$index]->[0] != 1000) {
                $sectionBasicArrayList->add($tempBasicArrayList->{objectArray}->[$index]);
                (++$index > 2147483647 && ($index = -2147483648));
                if ($index >= scalar(@{$points})) {
                    last;
                }
            }
            $sectionBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::graphics::pipeline::RandomTranslation'} // java::lang::Object::jload('org::allbinary::graphics::pipeline::RandomTranslation'))->getInstance($sectionBasicArrayList, $howMuch);
            if (java::lang::Object::jsame($type, $self->{ROTATION})
            ) {
                $sectionBasicArrayList = $self->{randomRotationFactory}->getInstanceList($sectionBasicArrayList, $howMuch);
            }
            my $size = $sectionBasicArrayList->size();
            for (my $index2 = 0; $index2 < $size; $index2++) {
                $pointBasicArrayList->add($sectionBasicArrayList->{objectArray}->[$index2]);
            }
            if ($index >= scalar(@{$points})) {
                last;
            } elsif ($points->[$index]->[0] == 1000) {
                $pointBasicArrayList->add($tempBasicArrayList->{objectArray}->[$index]);
                (++$index > 2147483647 && ($index = -2147483648));
            }
        }
        return $pointBasicArrayList;
}


# throws Exception
sub createPointsBasicArrayList {
    my ($self, $points) = @_;
        if (scalar(@{$points}) == 0) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Not Points Provided");
        }
        my $firstPointBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(scalar(@{$points}));
        my $pointFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance();
        for (my $index = 0; $index < scalar(@{$points}); $index++) {
            $firstPointBasicArrayList->add($pointFactory->createXY($points->[$index]->[0], $points->[$index]->[1]));
        }
        return $firstPointBasicArrayList;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::pipeline::RandomRotationFactory ();
# lazy: use org::allbinary::graphics::pipeline::RandomTranslation ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::BasicArrayListS ();
# lazy: use org::allbinary::animation::VectorExplosionType ();
# lazy: use org::allbinary::animation::VectorAnimationUtil ();

1;

