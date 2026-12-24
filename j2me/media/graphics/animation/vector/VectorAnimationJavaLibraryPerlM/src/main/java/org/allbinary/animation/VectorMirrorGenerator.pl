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

package org::allbinary::animation::VectorMirrorGenerator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::animation::VectorMirrorGenerator'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{vectorAnimationUtil} = ($java::lang::Object::jloaded{'org::allbinary::animation::VectorAnimationUtil'} // java::lang::Object::jload('org::allbinary::animation::VectorAnimationUtil'))->getInstance();
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::animation::VectorMirrorGenerator::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance_j2_1 {
    my ($self, $points, $width) = @_;
        try {
            my $pointFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance();
            my $pointBasicArrayList = undef;
            my $nextPoints = undef;
            my $size2 = 0;
            my $size = scalar(@{$points});
            my $pointsBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new($size);
            for (my $frame = 0; $frame < $size; $frame++) {
                $nextPoints = $points->[$frame];
                $size2 = scalar(@{$nextPoints});
                $pointBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new($size2);
                for (my $index = 0; $index < $size2; $index++) {
                    $pointBasicArrayList->add($pointFactory->createXY($nextPoints->[$index]->[0], $nextPoints->[$index]->[1]));
                }
                $pointsBasicArrayList->add($pointBasicArrayList);
            }
            for (my $index = 0; $index < scalar(@{$points}); $index++) {
                $pointsBasicArrayList->add($self->getInstance_jsig_BasicArrayList_INT($pointsBasicArrayList->{objectArray}->[$index], $width));
            }
            my $newPoints = $self->{vectorAnimationUtil}->toAnimationArrayFromListOfPointList($pointsBasicArrayList);
            return $newPoints;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{GET_INSTANCE}, $e);
            return ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_INT_ARRAY_ARRAY_ARRAY};
            } else { die $jexception; }}
}
BEGIN { *getInstance_jsig_INTArrayArrayArray_INT = \&getInstance_j2_1; }


# throws Exception
sub getInstance_j2_2 {
    my ($self, $pointBasicArrayList, $width) = @_;
        my $graphicsPipe = ($java::lang::Object::jloaded{'org::allbinary::graphics::pipeline::BasicGraphicsPipeline'} // java::lang::Object::jload('org::allbinary::graphics::pipeline::BasicGraphicsPipeline'))->new($pointBasicArrayList);
        $graphicsPipe->createMatrix();
        $graphicsPipe->mirror($width);
        return $graphicsPipe->getMatrix();
}
BEGIN { *getInstance_jsig_BasicArrayList_INT = \&getInstance_j2_2; }

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

sub getInstance_j2 {
    my ($invocant, @arguments) = @_;
    return getInstance_j2_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || ref($arguments[0]) eq 'ARRAY') && !ref($arguments[1]);
    return getInstance_j2_2($invocant, @arguments);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::pipeline::BasicGraphicsPipeline ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListS ();
# lazy: use org::allbinary::animation::VectorAnimationUtil ();

1;

