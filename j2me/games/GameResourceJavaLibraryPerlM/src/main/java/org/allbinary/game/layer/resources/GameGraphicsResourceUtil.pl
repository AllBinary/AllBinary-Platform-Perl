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

package org::allbinary::game::layer::resources::GameGraphicsResourceUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{SPRITE} = "_sprite";
    $self->{QUARTER} = "_quarter";
    $self->{name} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::layer::resources::GameGraphicsResourceUtil::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::layer::resources::GameGraphicsResourceUtil::instance = 'org::allbinary::game::layer::resources::GameGraphicsResourceUtil'->new();
        }
        return $org::allbinary::game::layer::resources::GameGraphicsResourceUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        try {
            $self->{name} = $self->getString();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
    return $self;
}


# throws Exception
sub getString {
    my ($self) = @_;
        my $graphicsFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeatureFactory'))->getInstance();
        my $graphicsFeature = $graphicsFeatureFactory->{NONE};
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        if ($features->isFeature($graphicsFeatureFactory->{IMAGE_TO_ARRAY_GRAPHICS})) {
            $graphicsFeature = $graphicsFeatureFactory->{IMAGE_TO_ARRAY_GRAPHICS};
        } elsif ($features->isFeature($graphicsFeatureFactory->{SPRITE_FULL_GRAPHICS})) {
            $graphicsFeature = $graphicsFeatureFactory->{SPRITE_FULL_GRAPHICS};
        } elsif ($features->isFeature($graphicsFeatureFactory->{SPRITE_QUARTER_ROTATION_GRAPHICS})) {
            $graphicsFeature = $graphicsFeatureFactory->{SPRITE_QUARTER_ROTATION_GRAPHICS};
        } elsif ($features->isFeature($graphicsFeatureFactory->{IMAGE_ROTATION_ON_THE_FLY})) {
            $graphicsFeature = $graphicsFeatureFactory->{IMAGE_ROTATION_ON_THE_FLY};
        }
        return $self->getStringForFeature($graphicsFeature);
}


# throws Exception
sub getStringForFeature {
    my ($self, $graphicsFeature) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $graphicsFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GraphicsFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GraphicsFeatureFactory'))->getInstance();
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        if ($features->isFeature($graphicsFeatureFactory->{VECTOR_GRAPHICS})) {
        } elsif ($features->isFeature($graphicsFeatureFactory->{IMAGE_GRAPHICS})) {
            if (java::lang::Object::jsame($graphicsFeature, $graphicsFeatureFactory->{IMAGE_TO_ARRAY_GRAPHICS})
             || java::lang::Object::jsame($graphicsFeature, $graphicsFeatureFactory->{IMAGE_ROTATION_ON_THE_FLY})
            ) {
            } elsif (java::lang::Object::jsame($graphicsFeature, $graphicsFeatureFactory->{SPRITE_FULL_GRAPHICS})
            ) {
                $stringBuffer->append($self->{SPRITE});
            } elsif (java::lang::Object::jsame($graphicsFeature, $graphicsFeatureFactory->{SPRITE_QUARTER_ROTATION_GRAPHICS})
            ) {
                $stringBuffer->append($self->{QUARTER});
                $stringBuffer->append($self->{SPRITE});
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', "None/Unknown Sub Image Resource Type Specified");
            }
        } elsif (($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureUtil'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureUtil'))->getInstance()->isAnyThreed()) {
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance()->{OBJ_MODEL});
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "None/Unknown Main Image Resource Type Specified");
        }
        return java::lang::Object::jstring($stringBuffer);
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GraphicsFeature ();
# lazy: use org::allbinary::game::configuration::feature::GraphicsFeatureFactory ();
# lazy: use org::allbinary::graphics::displayable::CanvasStrings ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

