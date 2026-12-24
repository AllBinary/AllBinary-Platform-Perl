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

package org::allbinary::input::media::image::InputImageType;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $hashMap, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap() };
tie our $TYPE_VECTOR, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new() };
tie our $CAPTURE, 'java::lang::LazyStatic', sub { 'org::allbinary::input::media::image::InputImageType'->new("Capture", 0) };
tie our $COMPARISON, 'java::lang::LazyStatic', sub { 'org::allbinary::input::media::image::InputImageType'->new("Comparison", 1) };
tie our $MOTION, 'java::lang::LazyStatic', sub { 'org::allbinary::input::media::image::InputImageType'->new("Motion", 2) };

sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{index} = 0 unless exists $self->{index};
}


sub new {
    my ($class, $name, $index) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{name} = $name;
        $self->{index} = $index;
        $org::allbinary::input::media::image::InputImageType::TYPE_VECTOR->add($self);
        $org::allbinary::input::media::image::InputImageType::hashMap->put($self->getName(), $self);
    return $self;
}


sub toString {
    my ($self) = @_;
        return "ImageType: " . ($self->getName() // 'null');
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub getInstance {
    my ($class, $imageTypeString) = @_;
        return $org::allbinary::input::media::image::InputImageType::hashMap->get($imageTypeString);
}


sub getAllAsVector {
    my ($class) = @_;
        return $org::allbinary::input::media::image::InputImageType::TYPE_VECTOR;
}


sub getIndex {
    my ($self) = @_;
        return $self->{index};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::StdUtil ();

1;

