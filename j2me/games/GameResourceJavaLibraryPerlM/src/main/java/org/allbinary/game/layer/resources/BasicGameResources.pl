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

package org::allbinary::game::layer::resources::BasicGameResources;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $stringBuffer, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{RESOURCE} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{RESOURCE_DESTROY} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $ROOT, $SIZE) = @_;
        try {
            my $scale = int(($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance()->{SCALE}->getValue() // java::lang::Object::jnpe());
            if ($scale > 1 && (((($scale - 1) & 4294967295) ^ 2147483648) - 2147483648) < scalar(@{$SIZE})) {
                $self->append($ROOT, $SIZE->[$scale - 1]);
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Invalid Value: ")->appendint($scale)));
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{INIT}, $e);
            } else { die $jexception; }}
}


# throws Exception
sub append {
    my ($self, $ROOT, $sizeString) = @_;
        my $DESTROY = "_destroy";
        my $string = $self->getString();
        $org::allbinary::game::layer::resources::BasicGameResources::stringBuffer->delete(0, java::lang::Object::jstring_call($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer, 'length'));
        $org::allbinary::game::layer::resources::BasicGameResources::stringBuffer->append($ROOT);
        $org::allbinary::game::layer::resources::BasicGameResources::stringBuffer->append($string);
        $org::allbinary::game::layer::resources::BasicGameResources::stringBuffer->append($sizeString);
        $self->{RESOURCE} = java::lang::Object::jstring($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer);
        $org::allbinary::game::layer::resources::BasicGameResources::stringBuffer->delete(0, java::lang::Object::jstring_call($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer, 'length'));
        $org::allbinary::game::layer::resources::BasicGameResources::stringBuffer->append($ROOT);
        $org::allbinary::game::layer::resources::BasicGameResources::stringBuffer->append($DESTROY);
        $org::allbinary::game::layer::resources::BasicGameResources::stringBuffer->append($string);
        $org::allbinary::game::layer::resources::BasicGameResources::stringBuffer->append($sizeString);
        $self->{RESOURCE_DESTROY} = java::lang::Object::jstring($org::allbinary::game::layer::resources::BasicGameResources::stringBuffer);
}


# throws Exception
sub getString {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::layer::resources::GameGraphicsResourceUtil'} // java::lang::Object::jload('org::allbinary::game::layer::resources::GameGraphicsResourceUtil'))->getInstance()->getName();
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::configuration::GameConfigurationCentral ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::game::layer::resources::GameGraphicsResourceUtil ();

1;

