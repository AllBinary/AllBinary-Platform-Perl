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

package org::allbinary::media::image::analysis::ImageColorRangeResults;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{colorRangeInterface} = undef unless exists $self->{colorRangeInterface};
    $self->{matchingPixelsChecked} = 0 unless exists $self->{matchingPixelsChecked};
    $self->{totalPixelsChecked} = 0 unless exists $self->{totalPixelsChecked};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setColorRangeInterface(($java::lang::Object::jloaded{'org::allbinary::media::image::analysis::ColorRange'} // java::lang::Object::jload('org::allbinary::media::image::analysis::ColorRange'))->new());
    return $self;
}


sub getColorRangeInterface {
    my ($self) = @_;
        return $self->{colorRangeInterface};
}


sub setColorRangeInterface {
    my ($self, $colorRangeInterface) = @_;
        $self->{colorRangeInterface} = $colorRangeInterface;
}


sub getMatchingPixelsChecked {
    my ($self) = @_;
        return $self->{matchingPixelsChecked};
}


sub setMatchingPixelsChecked {
    my ($self, $matchingPixelsChecked) = @_;
        $self->{matchingPixelsChecked} = $matchingPixelsChecked;
}


sub addMatchingPixelsChecked {
    my ($self) = @_;
        $self->{matchingPixelsChecked} = do { use integer; $self->{matchingPixelsChecked} + 1 };
}


sub getTotalPixelsChecked {
    my ($self) = @_;
        return $self->{totalPixelsChecked};
}


sub addTotalPixelsChecked {
    my ($self) = @_;
        $self->{totalPixelsChecked} = do { use integer; $self->{totalPixelsChecked} + 1 };
}


sub setTotalPixelsChecked {
    my ($self, $totalPixelsChecked) = @_;
        $self->{totalPixelsChecked} = $totalPixelsChecked;
}


sub getPercent {
    my ($self) = @_;
        return (do { my $jl = $self->getMatchingPixelsChecked(); my $jr = $self->getTotalPixelsChecked(); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
}

use java::lang::Object ();
# lazy: use org::allbinary::media::image::analysis::ColorRange ();

1;

