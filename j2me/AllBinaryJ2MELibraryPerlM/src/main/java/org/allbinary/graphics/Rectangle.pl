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

package org::allbinary::graphics::Rectangle;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{point} = undef unless exists $self->{point};
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
}


sub new {
    my ($class, $point, $width, $height) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{point} = $point;
        $self->{width} = $width;
        $self->{height} = $height;
    return $self;
}


sub getPoint {
    my ($self) = @_;
        return $self->{point};
}


sub setPoint {
    my ($self, $point) = @_;
        $self->{point} = $point;
}


sub getMaxX {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{point}->getX() + $self->{width}) & 0xffffffff));
}


sub getMaxY {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{point}->getY() + $self->{height}) & 0xffffffff));
}


sub getWidth {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{width}) & 0xffffffff));
}


sub setWidth {
    my ($self, $width) = @_;
        $self->{width} = $width;
}


sub getHeight {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{height}) & 0xffffffff));
}


sub setHeight {
    my ($self, $height) = @_;
        $self->{height} = $height;
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append(java::lang::Object::jstring($self->getPoint()));
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{WIDTH_LABEL});
        $stringBuffer->appendint($self->getWidth());
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{HEIGHT_LABEL});
        $stringBuffer->appendint($self->getHeight());
        $stringBuffer->append(" MaxX: ");
        $stringBuffer->appendint($self->getMaxX());
        $stringBuffer->append(" MaxY: ");
        $stringBuffer->appendint($self->getMaxY());
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonSeps ();

1;

