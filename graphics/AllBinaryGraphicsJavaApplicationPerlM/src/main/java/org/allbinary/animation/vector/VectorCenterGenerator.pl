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

package org::allbinary::animation::vector::VectorCenterGenerator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{minX} = 2147483647;
    $self->{minY} = 2147483647;
    $self->{maxX} = (-2147483648);
    $self->{maxY} = (-2147483648);
    $self->{dx} = 0;
    $self->{dy} = 0;
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub calculate {
    my ($self, $hashMap) = @_;
        my $graphicItemArray = $hashMap->keySet()->toArray();
        my $size = scalar(@{$graphicItemArray});
        for (my $index = 0; $index < $size; $index++) {
            my $item = $hashMap->get($graphicItemArray->[$index]);
            if (($item->getName() // "\x{110000}") eq (($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem'))->getStaticName() // "\x{110000}")) {
                $self->getInstance($item->getPointsInterface()->getPoints());
            }
        }
        $self->{logUtil}->putF("minX: " . $self->{minX} . " minY: " . $self->{minY} . " maxX: " . $self->{maxX} . " maxY: " . $self->{maxY}, $self, $self->{commonStrings}->{GET_INSTANCE});
        $self->setWidth((((($self->{maxX} - $self->{minX}) & 4294967295) ^ 2147483648) - 2147483648));
        $self->setHeight((((($self->{maxY} - $self->{minY}) & 4294967295) ^ 2147483648) - 2147483648));
        my $max = $self->getWidth();
        if ($self->getHeight() > $max) {
            $max = $self->getHeight();
        }
        my $middle = int($max / 2);
        my $commonLabels = ($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance();
        my $s = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($commonLabels->{WIDTH_LABEL})->appendint($self->getWidth())->append($commonLabels->{HEIGHT_LABEL})->appendint($self->getHeight())->append(" max: ")->appendint($max)->append(" middle: ")->appendint($middle));
        $self->{logUtil}->putF($s, $self, $self->{commonStrings}->{GET_INSTANCE});
        my $currentMiddleX = (((((0 + $self->{minX}) + int($self->getWidth() / 2)) & 4294967295) ^ 2147483648) - 2147483648);
        my $currentMiddleY = (((((0 + $self->{minY}) + int($self->getHeight() / 2)) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{dx} = (((($middle - $currentMiddleX) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{dy} = (((($middle - $currentMiddleY) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws Exception
sub transform {
    my ($self, $hashMap) = @_;
        $self->calculate($hashMap);
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(" dx: ")->appendint($self->{dx})->append(" dy: ")->appendint($self->{dy})), $self, $self->{commonStrings}->{GET_INSTANCE});
        my $graphicItemArray = $hashMap->keySet()->toArray();
        my $size = scalar(@{$graphicItemArray});
        for (my $index = 0; $index < $size; $index++) {
            my $item = $hashMap->get($graphicItemArray->[$index]);
            my $list = 'org::allbinary::animation::vector::VectorCenterGenerator'->translate($item->getPointsInterface()->getPoints(), $self->{dx}, $self->{dy});
            my $newPoints = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::Points'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::Points'))->new();
            $newPoints->addPoints($list);
            $item->setPointsInterface($newPoints);
        }
}


# throws Exception
sub getInstance {
    my ($self, $pointVector) = @_;
        try {
            my $size = $pointVector->size();
            for (my $index = 0; $index < $size; $index++) {
                my $point = $pointVector->get($index);
                if ($point->getX() < $self->{minX}) {
                    $self->{minX} = $point->getX();
                }
                if ($point->getX() > $self->{maxX}) {
                    $self->{maxX} = $point->getX();
                }
                if ($point->getY() < $self->{minY}) {
                    $self->{minY} = $point->getY();
                }
                if ($point->getY() > $self->{maxY}) {
                    $self->{maxY} = $point->getY();
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{GET_INSTANCE}, $e);
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub translate {
    my ($class, $list, $x, $y) = @_;
        my $graphicsPipe = ($java::lang::Object::jloaded{'org::allbinary::graphics::pipeline::BasicGraphicsPipeline'} // java::lang::Object::jload('org::allbinary::graphics::pipeline::BasicGraphicsPipeline'))->new($list);
        $graphicsPipe->createMatrix();
        $graphicsPipe->translate($x, $y);
        return $graphicsPipe->getMatrix();
}


sub getWidth {
    my ($self) = @_;
        return $self->{width};
}


sub setWidth {
    my ($self, $width) = @_;
        $self->{width} = $width;
}


sub getHeight {
    my ($self) = @_;
        return $self->{height};
}


sub setHeight {
    my ($self, $height) = @_;
        $self->{height} = $height;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::GraphicItemInterface ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::Points ();
# lazy: use org::allbinary::graphics::pipeline::BasicGraphicsPipeline ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

