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

package org::allbinary::input::automation::module::game::MeteredGameObject;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::input::automation::module::game::MeteredGameObjectInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{ratios} = undef unless exists $self->{ratios};
    $self->{good} = 0;
    $self->{dropping} = 0;
    $self->{minX} = undef unless exists $self->{minX};
    $self->{maxX} = undef unless exists $self->{maxX};
    $self->{y} = undef unless exists $self->{y};
    $self->{size} = undef unless exists $self->{size};
    $self->{RATIOS_LABEL} = "Ratios: ";
    $self->{IS_GOOD_LABEL} = "isGood: ";
    $self->{IS_DROPPPING_LABEL} = "isDropping: ";
}


sub new {
    my ($class, $bufferedImage, $minX, $maxX, $y) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setRatios([(undef) x (scalar(@{$bufferedImage}))]);
        $self->setMinX($minX);
        $self->setMaxX($maxX);
        $self->setY($y);
        $self->setSize((((($maxX - $minX) & 4294967295) ^ 2147483648) - 2147483648));
        for (my $index = 0; $index < scalar(@{$bufferedImage}); $index++) {
            my $nominator = ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::game::GraphicsAnalysisUtil'} // java::lang::Object::jload('org::allbinary::input::automation::module::game::GraphicsAnalysisUtil'))->getNominator($bufferedImage->[$index], $self->getMinX(), $self->getMaxX(), $self->getY());
            do { my $ja = $self->getRatios(); my $ji = $index; $ja->[$ji] = do { my $jl = $nominator; my $jr = $self->getSize(); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } };
        }
        if (($self->getRatios()->[scalar(@{$bufferedImage}) - 1] // java::lang::Object::jnpe()) > unpack('f', pack('f', 0.93))) {
            $self->setGood(1);
        } else {
            $self->setGood(0);
        }
        if (($self->getRatios()->[scalar(@{$bufferedImage}) - 1] // java::lang::Object::jnpe()) < ($self->getRatios()->[0] // java::lang::Object::jnpe())) {
            $self->setDropping(1);
        } else {
            $self->setDropping(0);
        }
    return $self;
}


sub isGood {
    my ($self) = @_;
        return $self->{good};
}


sub setGood {
    my ($self, $good) = @_;
        $self->{good} = $good;
}


sub isDropping {
    my ($self) = @_;
        return $self->{dropping};
}


sub setDropping {
    my ($self, $dropping) = @_;
        $self->{dropping} = $dropping;
}


sub getRatios {
    my ($self) = @_;
        return $self->{ratios};
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        $stringBuffer->append($commonSeps->{NEW_LINE});
        $stringBuffer->append($self->{RATIOS_LABEL});
        for (my $index = 0; $index < scalar(@{$self->getRatios()}); $index++) {
            $stringBuffer->append(java::lang::Object::jstring($self->getRatios()->[$index]));
            if ($index < ((((scalar(@{$self->getRatios()}) - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                $stringBuffer->append($commonSeps->{COMMA_SEP});
            }
        }
        $stringBuffer->append($commonSeps->{NEW_LINE});
        $stringBuffer->append($self->{IS_GOOD_LABEL});
        $stringBuffer->appendboolean($self->isGood());
        $stringBuffer->append($commonSeps->{NEW_LINE});
        $stringBuffer->append($self->{IS_DROPPPING_LABEL});
        $stringBuffer->appendboolean($self->isDropping());
        return java::lang::Object::jstring($stringBuffer);
}


sub setRatios {
    my ($self, $ratios) = @_;
        $self->{ratios} = $ratios;
}


sub getMinX {
    my ($self) = @_;
        return $self->{minX};
}


sub setMinX {
    my ($self, $minX) = @_;
        $self->{minX} = $minX;
}


sub getMaxX {
    my ($self) = @_;
        return $self->{maxX};
}


sub setMaxX {
    my ($self, $maxX) = @_;
        $self->{maxX} = $maxX;
}


sub getY {
    my ($self) = @_;
        return $self->{y};
}


sub setY {
    my ($self, $y) = @_;
        $self->{y} = $y;
}


sub getSize {
    my ($self) = @_;
        return $self->{size};
}


sub setSize {
    my ($self, $size) = @_;
        $self->{size} = $size;
}

use java::lang::Object ();
# use java::awt::image::BufferedImage ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
use org::allbinary::input::automation::module::game::MeteredGameObjectInterface ();
# lazy: use org::allbinary::input::automation::module::game::GraphicsAnalysisUtil ();

1;

