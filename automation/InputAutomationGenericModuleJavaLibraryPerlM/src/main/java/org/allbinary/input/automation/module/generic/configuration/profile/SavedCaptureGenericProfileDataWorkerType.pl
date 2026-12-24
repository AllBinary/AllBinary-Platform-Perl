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

package org::allbinary::input::automation::module::generic::configuration::profile::SavedCaptureGenericProfileDataWorkerType;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType';

tie our $SAVED_CAPTURE, 'java::lang::LazyStatic', sub { 'org::allbinary::input::automation::module::generic::configuration::profile::SavedCaptureGenericProfileDataWorkerType'->new("Saved " . (($org::allbinary::input::media::image::InputImageType::CAPTURE // java::lang::Object::jstatic('org::allbinary::input::media::image::InputImageType', 'CAPTURE'))->getName() // 'null'), "c:\\share\\captures\\2\\", 100) };

sub _init_fields {
    my ($self) = @_;
    $self->{path} = undef unless exists $self->{path};
    $self->{lastFrame} = 0 unless exists $self->{lastFrame};
}


sub new {
    my ($class, $name, $path, $lastFrame) = @_;
    @{$java::lang::Object::jpre{$class}}{'lastFrame'} = (0); my $self = $class->SUPER::new($name);
    _init_fields($self);
        # super(...) made $self above
        $self->setPath($path);
        $self->setLastFrame($lastFrame);
    return $self;
}


sub getPath {
    my ($self) = @_;
    return $self->SUPER::getPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPath');
        return $self->{path};
}


sub setPath {
    my ($self, $path) = @_;
    return $self->SUPER::setPath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPath');
        $self->{path} = $path;
}


sub getLastFrame {
    my ($self) = @_;
    return $self->SUPER::getLastFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLastFrame');
        return $self->{lastFrame};
}


sub setLastFrame {
    my ($self, $lastFrame) = @_;
    return $self->SUPER::setLastFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setLastFrame');
        $self->{lastFrame} = $lastFrame;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::input::media::image::InputImageType ();
use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType ();

1;

