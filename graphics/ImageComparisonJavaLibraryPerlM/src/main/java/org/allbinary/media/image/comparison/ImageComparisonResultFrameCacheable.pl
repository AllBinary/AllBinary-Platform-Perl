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

package org::allbinary::media::image::comparison::ImageComparisonResultFrameCacheable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::util::cache::CacheableInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{frame} = undef unless exists $self->{frame};
    $self->{imageComparisonResult} = undef unless exists $self->{imageComparisonResult};
}


sub new {
    my ($class, $imageComparisonResult, $frame) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setImageComparisonResult($imageComparisonResult);
        $self->{frame} = $frame;
    return $self;
}


sub getKey {
    my ($self) = @_;
        return $self->{frame};
}


sub getFrame {
    my ($self) = @_;
        return $self->{frame};
}


sub setFrame {
    my ($self, $frame) = @_;
        $self->{frame} = $frame;
}


sub getImageComparisonResult {
    my ($self) = @_;
        return $self->{imageComparisonResult};
}


sub setImageComparisonResult {
    my ($self, $imageComparisonResult) = @_;
        $self->{imageComparisonResult} = $imageComparisonResult;
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append(ref($self));
        $stringBuffer->append(" Frame: ");
        $stringBuffer->appendlong($self->getFrame());
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::util::cache::CacheableInterface ();

1;

