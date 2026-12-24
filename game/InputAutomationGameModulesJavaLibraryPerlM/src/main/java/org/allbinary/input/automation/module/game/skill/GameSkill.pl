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

package org::allbinary::input::automation::module::game::skill::GameSkill;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $hashMap, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap() };

sub _init_fields {
    my ($self) = @_;
    $self->{gameSkillType} = undef unless exists $self->{gameSkillType};
    $self->{extra} = undef unless exists $self->{extra};
    $self->{time} = 0 unless exists $self->{time};
    $self->{vector} = undef unless exists $self->{vector};
    $self->{GAME_SKILL_LABEL} = "GameSkill: ";
    $self->{EXTRA_LABEL} = "Extra: ";
    $self->{TIME_LABEL} = "Time: ";
}


sub new {
    my ($class, $gameSkillType, $extra, $time) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setGameSkillType($gameSkillType);
        $self->setExtra($extra);
        $self->setTime($time);
        $self->{vector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $org::allbinary::input::automation::module::game::skill::GameSkill::hashMap->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->getGameSkillType()->getName())->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE})->append($extra)), $self);
    return $self;
}


sub getGameSkillType {
    my ($self) = @_;
        return $self->{gameSkillType};
}


sub setGameSkillType {
    my ($self, $gameSkillType) = @_;
        $self->{gameSkillType} = $gameSkillType;
}


sub getExtra {
    my ($self) = @_;
        return $self->{extra};
}


sub setExtra {
    my ($self, $extra) = @_;
        $self->{extra} = $extra;
}


sub getTime {
    my ($self) = @_;
        return $self->{time};
}


sub setTime {
    my ($self, $time) = @_;
        $self->{time} = $time;
}


sub addProperty {
    my ($self, $gameSkillPropertyInterface) = @_;
        $self->{vector}->add($gameSkillPropertyInterface);
}


sub getProperties {
    my ($self) = @_;
        return $self->{vector};
}


sub getInstance {
    my ($class, $gameSkillType, $extra) = @_;
        return $org::allbinary::input::automation::module::game::skill::GameSkill::hashMap->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($gameSkillType->getName())->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE})->append($extra)));
}


sub toString {
    my ($self) = @_;
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{GAME_SKILL_LABEL});
        $stringBuffer->append(java::lang::Object::jstring($self->getGameSkillType()));
        $stringBuffer->append($commonSeps->{SPACE});
        $stringBuffer->append($self->{EXTRA_LABEL});
        $stringBuffer->append($self->getExtra());
        $stringBuffer->append($commonSeps->{SPACE});
        $stringBuffer->append($self->{TIME_LABEL});
        $stringBuffer->appendlong($self->getTime());
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();

1;

