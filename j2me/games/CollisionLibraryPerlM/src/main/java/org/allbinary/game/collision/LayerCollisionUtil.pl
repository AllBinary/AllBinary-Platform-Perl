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

package org::allbinary::game::collision::LayerCollisionUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::collision::LayerCollisionUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{collisionProcessor} = undef unless exists $self->{collisionProcessor};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::collision::LayerCollisionUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $gameFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))->getInstance();
        if (($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureUtil'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureUtil'))->getInstance()->isAnyThreed() && !($features->isFeature($gameFeatureFactory->{COLLISIONS_FORCED_TWO_DIMENSIONAL}))) {
            $self->{collisionProcessor} = ($java::lang::Object::jloaded{'org::allbinary::game::collision::CollisionThreedProcessor'} // java::lang::Object::jload('org::allbinary::game::collision::CollisionThreedProcessor'))->new();
        } else {
            $self->{collisionProcessor} = ($java::lang::Object::jloaded{'org::allbinary::game::collision::Collision2DProcessor'} // java::lang::Object::jload('org::allbinary::game::collision::Collision2DProcessor'))->new();
        }
    return $self;
}


sub isCollision {
    my ($self, $myLayer, $myLayer2) = @_;
        return $self->{collisionProcessor}->isCollision($myLayer, $myLayer2);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureUtil ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::game::collision::Collision2DProcessor ();
# lazy: use org::allbinary::game::collision::CollisionThreedProcessor ();

1;

