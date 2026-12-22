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

package org::allbinary::game::layer::unit::UnitGameResources;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::resources::BasicGameResources';

our $ICON = "_icon";
our $BUILD = "_build";
our $DESTROY = "_destroy";
tie our $ICON_BUILD, 'java::lang::LazyStatic', sub { "_icon" . ($org::allbinary::game::layer::unit::UnitGameResources::BUILD // 'null') };

sub _init_fields {
    my ($self) = @_;
    $self->{NAME} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{RESOURCE_ICON_ANIMATION} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{RESOURCE_ICON_BUILD} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{RESOURCE_ICON} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{ICON_SIZE} = "_64_by_64.png";
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


# throws Exception
sub append {
    my ($self, $ROOT, $sizeString) = @_;
    return $self->SUPER::append(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::append');
        $self->SUPER::append($ROOT, $sizeString);
        my $string = ($java::lang::Object::jloaded{'org::allbinary::game::layer::resources::GameGraphicsResourceUtil'} // java::lang::Object::jload('org::allbinary::game::layer::resources::GameGraphicsResourceUtil'))->getInstance()->getName();
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->delete(0, java::lang::Object::jstring_call(($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer')), 'length'));
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->append($ROOT);
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->append($org::allbinary::game::layer::unit::UnitGameResources::DESTROY);
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->append($string);
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->append($sizeString);
        $self->{RESOURCE_DESTROY} = java::lang::Object::jstring(($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer')));
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->delete(0, java::lang::Object::jstring_call(($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer')), 'length'));
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->append($org::allbinary::game::layer::unit::UnitGameResources::ICON);
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->append($ROOT);
        $self->{RESOURCE_ICON_ANIMATION} = java::lang::Object::jstring(($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer')));
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->delete(0, java::lang::Object::jstring_call(($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer')), 'length'));
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->append($ROOT);
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->append($org::allbinary::game::layer::unit::UnitGameResources::ICON);
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->append($string);
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->append($self->{ICON_SIZE});
        $self->{RESOURCE_ICON} = java::lang::Object::jstring(($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer')));
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->delete(0, java::lang::Object::jstring_call(($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer')), 'length'));
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->append($ROOT);
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->append($org::allbinary::game::layer::unit::UnitGameResources::ICON_BUILD);
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->append($string);
        ($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer'))->append($self->{ICON_SIZE});
        $self->{RESOURCE_ICON_BUILD} = java::lang::Object::jstring(($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer // java::lang::Object::jstatic('org::allbinary::game::layer::resources::BasicGameResources', 'stringBuffer')));
}


# throws Exception
sub getString {
    my ($self) = @_;
    return $self->SUPER::getString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getString');
        if (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid()) {
            return ($java::lang::Object::jloaded{'org::allbinary::game::layer::resources::GameGraphicsResourceUtil'} // java::lang::Object::jload('org::allbinary::game::layer::resources::GameGraphicsResourceUtil'))->getInstance()->getStringForFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeatureFactory'))->getInstance()->{SPRITE_QUARTER_ROTATION_GRAPHICS});
        } else {
            return $self->SUPER::getString();
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::game::layer::resources::BasicGameResources ();
# lazy: use org::allbinary::game::layer::resources::GameGraphicsResourceUtil ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::game::configuration::feature::GraphicsFeatureFactory ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

