# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::layer::unit::UnitItemArrayFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::graphics::form::item::ItemArraySingletonFactoryInterface';

tie our $ITEMS, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::graphics::form::item::CustomItemUtil'} // java::lang::Object::jload('org::allbinary::graphics::form::item::CustomItemUtil'))->getInstance()->{CUSTOM_ITEM_ARRAY} };

sub _init_fields {
    my ($self) = @_;
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{basicColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE};
    $self->{resources} = undef unless exists $self->{resources};
}


sub new {
    my ($class, $resources) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{resources} = $resources;
    return $self;
}


# throws Exception
sub createFlagItem {
    my ($self, $flagResources, $layerInterfaceFactoryInterface) = @_;
        my $name = $flagResources->{NAME};
        my $index = index($name, $self->{commonSeps}->{SPACE});
        if ($index >= 0) {
            $name = (($index) >= 0 && ($index) <= length($name) ? substr($name, ($index)) : java::lang::Object::jsubstring($name, ($index)));
        }
        return $self->createNamedFlagItem($flagResources, $name, $layerInterfaceFactoryInterface);
}


# throws Exception
sub createNamedFlagItem {
    my ($self, $flagResources, $name, $layerInterfaceFactoryInterface) = @_;
        my $IMAGE_CACHE = ($java::lang::Object::jloaded{'org::allbinary::image::GameFeatureImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::GameFeatureImageCacheFactory'))->getInstance();
        my $image = $IMAGE_CACHE->getWithKey($flagResources->{RESOURCE_ICON});
        my $item = ($java::lang::Object::jloaded{'org::allbinary::game::layer::item::LayerInterfaceFactoryImageItem'} // java::lang::Object::jload('org::allbinary::game::layer::item::LayerInterfaceFactoryImageItem'))->new($name, $image, ($javax::microedition::lcdui::ImageItem::LAYOUT_DEFAULT // java::lang::Object::jstatic('javax::microedition::lcdui::ImageItem', 'LAYOUT_DEFAULT')), $flagResources->{NAME}, do { my $jc = $self->{basicColor}; $jc }, [($java::lang::Object::jloaded{'org::allbinary::game::layer::item::RTSLayerTextAnimation'} // java::lang::Object::jload('org::allbinary::game::layer::item::RTSLayerTextAnimation'))->new(($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{DRAGGABLE}, $image)], $layerInterfaceFactoryInterface);
        return $item;
}


# throws Exception
sub getItems {
    my ($self) = @_;
        return $org::allbinary::game::layer::unit::UnitItemArrayFactory::ITEMS;
}


sub getResources {
    my ($self) = @_;
        return $self->{resources};
}


sub indexOf {
    my ($self, $basicGameResources) = @_;
        for (my $index = ((((scalar(@{$self->{resources}}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            if (java::lang::Object::jsame($self->{resources}->[$index], $basicGameResources)
            ) {
                return $index;
            }
        }
        return -1;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::ImageItem ();
# lazy: use org::allbinary::game::layer::RTSGameStrings ();
# lazy: use org::allbinary::game::layer::item::LayerInterfaceFactoryImageItem ();
# lazy: use org::allbinary::game::layer::item::RTSLayerTextAnimation ();
# lazy: use org::allbinary::game::layer::resources::BasicGameResources ();
# lazy: use org::allbinary::game::layer::waypoint::FlagGameResources ();
# lazy: use org::allbinary::graphics::form::item::ABCustomItem ();
# lazy: use org::allbinary::image::GameFeatureImageCacheFactory ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::form::item::CustomItemUtil ();
use org::allbinary::graphics::form::item::ItemArraySingletonFactoryInterface ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::layer::LayerInterfaceFactoryInterface ();

1;

