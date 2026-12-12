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

package org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory';



sub createFactory {
    my ($class) = @_;
        return 'org::allbinary::input::motion::button::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory'->new("TouchButton Animations");
}


sub new {
    my ($class, $name) = @_;
    my $self = $class->SUPER::new($name, ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable(), ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable(), ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable());
        # super(...) made $self above
    return $self;
}


# throws Exception
sub init {
    my ($self, $level) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::init');
        $self->initImageCache(($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))->getInstance(), $level);
}


# throws Exception
sub initImageCache {
    my ($self, $imageCache, $level) = @_;
    return $self->SUPER::initImageCache(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::image::ImageCache'))) && __PACKAGE__->can('SUPER::initImageCache');
        if ($self->isInitialized()) {
            return;
        }
        $self->SUPER::init($level);
}


sub isLoadingLevel {
    my ($self, $level) = @_;
    return $self->SUPER::isLoadingLevel(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isLoadingLevel');
        my $resourceLoadingLevelFactory = ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevelFactory'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevelFactory'))->getInstance();
        if ($level == $resourceLoadingLevelFactory->{LOAD_TOUCH}->getLevel()) {
            return 1;
        } else {
            return $self->SUPER::isLoadingLevel($level);
        }
}


sub isFeature {
    my ($self) = @_;
    return $self->SUPER::isFeature(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isFeature');
        if (!(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL}))) {
            return 1;
        } else {
            return 0;
        }
}

use java::lang::Object ();
use org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::resource::ResourceLoadingLevelFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::logic::StdUtil ();

1;

