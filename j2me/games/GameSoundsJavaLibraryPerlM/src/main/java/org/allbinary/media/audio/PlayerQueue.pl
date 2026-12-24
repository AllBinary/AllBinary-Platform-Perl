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

package org::allbinary::media::audio::PlayerQueue;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $TOTAL = "Sounds In Queue: ";

sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{max} = 0 unless exists $self->{max};
}


sub new {
    my ($class, $max) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{max} = $max;
    return $self;
}


sub add {
    my ($self, $sound) = @_;
        try {
            if (!($self->{list}->contains($sound))) {
                $self->{list}->add($sound);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{ADD});
            } else { die $jexception; }}
}


sub process {
    my ($self) = @_;
        my $sound = ($java::lang::Object::jloaded{'org::allbinary::media::audio::NoSound'} // java::lang::Object::jload('org::allbinary::media::audio::NoSound'))->getInstance();
        try {
            my $played = 0;
            if ($self->{list}->size() > 0) {
                $sound = $self->{list}->removeAt(0);
                if (defined($sound)) {
                    $sound->getPlayerP()->start();
                }
                while ($self->{list}->size() > $self->{max}) {
                    $self->{list}->removeAt(0);
                }
                $played = 1;
            }
            return $played;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $resource = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            if (defined($sound)) {
                $resource = $sound->getResource();
            }
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{commonStrings}->{EXCEPTION_LABEL})->append($resource)), $self, $self->{commonStrings}->{PROCESS});
            return 0;
            } else { die $jexception; }}
}


sub clear {
    my ($self) = @_;
        $self->{list}->clear();
}


sub toString {
    my ($self) = @_;
        return java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($org::allbinary::media::audio::PlayerQueue::TOTAL)->appendint($self->{list}->size()));
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::media::audio::NoSound ();

1;

