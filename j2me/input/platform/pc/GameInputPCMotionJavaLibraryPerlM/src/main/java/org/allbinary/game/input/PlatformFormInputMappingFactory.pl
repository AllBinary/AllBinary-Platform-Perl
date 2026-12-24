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

package org::allbinary::game::input::PlatformFormInputMappingFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{inputToGameKeyMapping} = ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::InputToGameKeyMapping'} // java::lang::Object::jload('org::allbinary::game::input::mapping::InputToGameKeyMapping'))->getNullInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::input::PlatformFormInputMappingFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::input::PlatformFormInputMappingFactory::instance = 'org::allbinary::game::input::PlatformFormInputMappingFactory'->new();
        }
        return $org::allbinary::game::input::PlatformFormInputMappingFactory::instance;
}


sub getOrCreate {
    my ($self) = @_;
        try {
            if (java::lang::Object::jsame(do { my $jc = $self->{inputToGameKeyMapping}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::InputToGameKeyMapping'} // java::lang::Object::jload('org::allbinary::game::input::mapping::InputToGameKeyMapping'))->getNullInstance())
            ) {
                my $pcKeyFactory = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCKeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::PCKeyFactory'))->getInstance();
                my $inputToGameKeyMapping = ($java::lang::Object::jloaded{'org::allbinary::game::input::mapping::InputToGameKeyMapping'} // java::lang::Object::jload('org::allbinary::game::input::mapping::InputToGameKeyMapping'))->new();
                my $gameKeyFactory = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::GameKeyFactory'))->getInstance();
                my $basicTouchInputFactory = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::BasicTouchInputFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::BasicTouchInputFactory'))->getInstance();
                $inputToGameKeyMapping->add($gameKeyFactory->{UP}, $pcKeyFactory->{DPAD_UP});
                $inputToGameKeyMapping->add($gameKeyFactory->{DOWN}, $pcKeyFactory->{DPAD_DOWN});
                $inputToGameKeyMapping->add($gameKeyFactory->{LEFT}, $pcKeyFactory->{DPAD_LEFT});
                $inputToGameKeyMapping->add($gameKeyFactory->{RIGHT}, $pcKeyFactory->{DPAD_RIGHT});
                $inputToGameKeyMapping->add($gameKeyFactory->{KEY_NUM1}, $pcKeyFactory->{ENTER});
                $inputToGameKeyMapping->add($gameKeyFactory->{UP}, $basicTouchInputFactory->{UP});
                $inputToGameKeyMapping->add($gameKeyFactory->{LEFT}, $basicTouchInputFactory->{LEFT});
                $inputToGameKeyMapping->add($gameKeyFactory->{RIGHT}, $basicTouchInputFactory->{RIGHT});
                $inputToGameKeyMapping->add($gameKeyFactory->{DOWN}, $basicTouchInputFactory->{DOWN});
                $self->{inputToGameKeyMapping} = $inputToGameKeyMapping;
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{GET_INSTANCE}, $e);
            } else { die $jexception; }}
        return $self->{inputToGameKeyMapping};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::input::mapping::InputToGameKeyMapping ();
# lazy: use org::allbinary::input::motion::button::BasicTouchInputFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::game::input::PCKeyFactory ();
# lazy: use org::allbinary::game::input::GameKeyFactory ();

1;

