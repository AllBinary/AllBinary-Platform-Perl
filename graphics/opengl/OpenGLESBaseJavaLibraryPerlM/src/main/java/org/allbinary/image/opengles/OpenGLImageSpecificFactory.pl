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

package org::allbinary::image::opengles::OpenGLImageSpecificFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::image::opengles::OpenGLImageSpecificFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{imageFactory} = ($org::allbinary::image::opengles::OpenGLImageFactory::NULL_OPENGL_IMAGE_FACTORY // java::lang::Object::jstatic('org::allbinary::image::opengles::OpenGLImageFactory', 'NULL_OPENGL_IMAGE_FACTORY'));
    $self->{updating} = 0;
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::image::opengles::OpenGLImageSpecificFactory::instance;
}


sub setImageFactory {
    my ($self, $imageFactory) = @_;
        $self->{imageFactory} = $imageFactory;
        'org::allbinary::logic::communication::log::PreLogUtil'->put(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append("Selected Image Factory: ")->append('org::allbinary::logic::string::StringUtil'->getInstance()->toString($self->{imageFactory}))), $self, "setImageFactory");
}


sub getImageFactory {
    my ($self) = @_;
        return $self->{imageFactory};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::logic::communication::log::PreLogUtil ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::image::opengles::OpenGLImageFactory ();

1;

