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

package org::allbinary::game::collision::CollidableBaseBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::collision::CollidableInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{layerCollisionUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::collision::LayerCollisionUtil'} // java::lang::Object::jload('org::allbinary::game::collision::LayerCollisionUtil'))->getInstance();
    $self->{collidable} = 1;
}


sub new {
    my ($class, $collidable) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{collidable} = $collidable;
    return $self;
}


sub update {
    my ($self) = @_;
}


sub getName {
    my ($self) = @_;
        return ref($self);
}


sub setCollidable {
    my ($self, $collidable) = @_;
        $self->{collidable} = $collidable;
}


sub isCollidable {
    my ($self, $ownerLayer) = @_;
        return $self->{collidable};
}


# throws Exception
sub collide {
    my ($self, $ownerLayer, $allbinaryCollidableLayer) = @_;
        die java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{commonStrings}->{NOT_IMPLEMENTED})->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{COLON_SEP})->append(ref($self))));
}


sub isCollision {
    my ($self, $ownerLayer, $collisionLayer) = @_;
        return $self->{layerCollisionUtil}->isCollision($ownerLayer, $collisionLayer);
}


sub isCollisionInterface {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
        return $self->{layerCollisionUtil}->isCollision($ownerLayer, $collidableInterfaceCompositeInterface);
}


# throws Exception
sub collideInterface {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


sub paint {
    my ($self, $ownerLayer, $graphics) = @_;
}


sub getCollisionTypeWith {
    my ($self, $layerInterface) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::collision::CollisionTypeFactory'} // java::lang::Object::jload('org::allbinary::game::collision::CollisionTypeFactory'))->getInstance()->{NONE};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::game::collision::CollidableInterface ();
# lazy: use org::allbinary::game::collision::LayerCollisionUtil ();
# lazy: use org::allbinary::game::collision::CollisionTypeFactory ();

1;

