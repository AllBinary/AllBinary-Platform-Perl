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

package org::allbinary::media::image::comparison::pixel::PixelDelta;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::util::cache::CacheableInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{point} = undef unless exists $self->{point};
    $self->{colorDelta} = undef unless exists $self->{colorDelta};
    $self->{key} = undef unless exists $self->{key};
}


sub new {
    my ($class, $point, $colorDelta) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setPoint($point);
        $self->setColorDelta($colorDelta);
        $self->{key} = 'org::allbinary::media::image::comparison::pixel::PixelDelta'->getKey($self->getPoint(), $self->getColorDelta());
    return $self;
}


sub getKey_j0 {
    my ($self) = @_;
        return $self->{key};
}


sub getKey_j2 {
    my ($class, $point, $colorDelta) = @_;
        return java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->appendint(($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->hashCode($point))->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{UNDERSCORE})->append(java::lang::Object::jstring($colorDelta->getKey())));
}

sub getKey {
    my ($invocant, @arguments) = @_;
    return getKey_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getKey_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method getKey takes " . scalar(@arguments) . " arguments";
}


sub getPoint {
    my ($self) = @_;
        return $self->{point};
}


sub setPoint {
    my ($self, $point) = @_;
        $self->{point} = $point;
}


sub getColorDelta {
    my ($self) = @_;
        return $self->{colorDelta};
}


sub setColorDelta {
    my ($self, $colorDelta) = @_;
        $self->{colorDelta} = $colorDelta;
}


sub toString {
    my ($self) = @_;
        return java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("PixelDelta: Point: ")->append(java::lang::Object::jstring($self->{point}))->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE})->append(java::lang::Object::jstring($self->{colorDelta})));
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::util::cache::CacheableInterface ();
# lazy: use org::allbinary::media::image::comparison::color::ColorDelta ();
# lazy: use org::allbinary::string::CommonSeps ();

1;

