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

package org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{hashtable} = undef unless exists $self->{hashtable};
    $self->{rectangleHashtable} = undef unless exists $self->{rectangleHashtable};
    $self->{rectangleArrayOfArraysHashtable} = undef unless exists $self->{rectangleArrayOfArraysHashtable};
    $self->{name} = undef unless exists $self->{name};
    $self->{initialized} = 0 unless exists $self->{initialized};
}


sub new {
    my ($class, $name, $hashtable, $rectangleHashtable, $rectangleArrayHashtable) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{hashtable} = $hashtable;
        $self->{rectangleHashtable} = $rectangleHashtable;
        $self->{rectangleArrayOfArraysHashtable} = $rectangleArrayHashtable;
        $self->{name} = $name;
    return $self;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


# throws Exception
sub init {
    my ($self, $level) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Available List of Animations: ")->append(java::lang::Object::jstring($self->{hashtable}))), $self, $commonStrings->{INIT});
        $self->setInitialized(1);
}


# throws Exception
sub initImageCache {
    my ($self, $imageCache, $level) = @_;
}


# throws Exception
sub add {
    my ($self, $resource, $animationInterfaceFactoryInterface) = @_;
        if ($self->{hashtable}->containsKey($resource)) {
            die java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Resource Already Created: ")->append($resource)));
        }
        $self->{hashtable}->put($resource, $animationInterfaceFactoryInterface);
}


# throws Exception
sub getBasicAnimationInterfaceFactoryInstance {
    my ($self, $resource) = @_;
        my $basicAnimationInterfaceFactoryInterfaceCanBeNull = $self->{hashtable}->get($resource);
        if (!defined($basicAnimationInterfaceFactoryInterfaceCanBeNull)) {
            return ($org::allbinary::animation::NullAnimationFactory::NULL_NOT_FOR_USE_ANIMATION_FACTORY // java::lang::Object::jstatic('org::allbinary::animation::NullAnimationFactory', 'NULL_NOT_FOR_USE_ANIMATION_FACTORY'));
        }
        return $basicAnimationInterfaceFactoryInterfaceCanBeNull;
}


# throws Exception
sub getRectangle {
    my ($self, $resource) = @_;
        my $rectangleCanBeNull = $self->{rectangleHashtable}->get($resource);
        if (!defined($rectangleCanBeNull)) {
            return ($org::allbinary::graphics::RectangleFactory::SINGLETON // java::lang::Object::jstatic('org::allbinary::graphics::RectangleFactory', 'SINGLETON'));
        }
        return $rectangleCanBeNull;
}


# throws Exception
sub addRectangle {
    my ($self, $resource, $rectangle) = @_;
        $self->{rectangleHashtable}->put($resource, $rectangle);
}


# throws Exception
sub getRectangleArrayOfArrays {
    my ($self, $resource) = @_;
        my $valueCanBeNull = $self->{rectangleArrayOfArraysHashtable}->get($resource);
        if (defined($valueCanBeNull)) {
            my $rectangleArrayOfArrays = $valueCanBeNull;
            return $rectangleArrayOfArrays;
        } else {
            return ($org::allbinary::graphics::RectangleFactory::ARRAY_OF_ARRAYS // java::lang::Object::jstatic('org::allbinary::graphics::RectangleFactory', 'ARRAY_OF_ARRAYS'));
        }
}


# throws Exception
sub addRectangleArrayOfArrays {
    my ($self, $resource, $rectangleArrayOfArrays) = @_;
        $self->{rectangleArrayOfArraysHashtable}->put($resource, $rectangleArrayOfArrays);
}


sub isFeature {
    my ($self) = @_;
        return 0;
}


sub isLoadingLevel {
    my ($self, $level) = @_;
        my $resourceLoadingLevelFactory = ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevelFactory'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevelFactory'))->getInstance();
        if ($level == $resourceLoadingLevelFactory->{LOAD_ALL}->getLevel()) {
            return 1;
        } else {
            return 0;
        }
}


sub toString {
    my ($self) = @_;
        return java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(ref($self))->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SEMICOLON})->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE})->append($self->{name}));
}


sub getHashtable {
    my ($self) = @_;
        return $self->{hashtable};
}


sub getRectangleHashtable {
    my ($self) = @_;
        return $self->{rectangleHashtable};
}


sub getRectangleArrayOfArraysHashtable {
    my ($self) = @_;
        return $self->{rectangleArrayOfArraysHashtable};
}


sub setInitialized {
    my ($self, $initialized) = @_;
        $self->{initialized} = $initialized;
}


sub isInitialized {
    my ($self) = @_;
        return $self->{initialized};
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::BasicAnimationInterfaceFactoryInterface ();
use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::game::resource::ResourceLoadingLevelFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
use org::allbinary::graphics::RectangleFactory ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::ABHashtable ();
use org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface ();

1;

