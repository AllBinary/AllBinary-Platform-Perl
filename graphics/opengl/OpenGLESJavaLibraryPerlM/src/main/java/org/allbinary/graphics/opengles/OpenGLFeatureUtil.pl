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

package org::allbinary::graphics::opengles::OpenGLFeatureUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::opengles::OpenGLFeatureUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{anyThreed} = 0 unless exists $self->{anyThreed};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::opengles::OpenGLFeatureUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $openGLConfiguration = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLConfiguration'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLConfiguration'))->getInstance();
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $openGLFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance();
        $self->{anyThreed} = $openGLConfiguration->isOpenGL() && ($features->isFeature($openGLFeatureFactory->{OPENGL_2D_AND_3D}) || $features->isFeature($openGLFeatureFactory->{OPENGL_3D}));
    return $self;
}


sub isAnyThreed {
    my ($self) = @_;
        return $self->{anyThreed};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::graphics::opengles::OpenGLConfiguration ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();

1;

