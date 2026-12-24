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

#Android
package org::allbinary::data::resource::ResourceUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::data::resource::ResourceUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{context} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
    $self->{resources} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
    $self->{hashMap} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::data::resource::ResourceUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub setLoadingPaths {
    my ($self, $path, $ext) = @_;
        $self->{logUtil}->putF(($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{NOT_IMPLEMENTED}, $self, "setLoadingPaths");
}


sub getContext {
    my ($self) = @_;
        return $self->{context};
}


sub setContextFromActivity {
    my ($self, $activity) = @_;
        $self->{context} = $activity;
}


sub setContext {
    my ($self, $aContext) = @_;
        $self->{context} = $aContext;
}


sub getResourceId {
    my ($self, $resource) = @_;
        my $value = $self->{hashMap}->get($resource);
        if (!java::lang::Object::jsame(($java::lang::Object::jloaded{'org::allbinary::debug::DebugFactory'} // java::lang::Object::jload('org::allbinary::debug::DebugFactory'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::debug::NoDebug'} // java::lang::Object::jload('org::allbinary::debug::NoDebug'))->getInstance())
            ) {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($resource)->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON})->append(("" . ($value)))), $self, "getResourceId");
        }
        return $value;
}


sub addResource {
    my ($self, $resource, $value) = @_;
        if (!java::lang::Object::jsame(($java::lang::Object::jloaded{'org::allbinary::debug::DebugFactory'} // java::lang::Object::jload('org::allbinary::debug::DebugFactory'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::debug::NoDebug'} // java::lang::Object::jload('org::allbinary::debug::NoDebug'))->getInstance())
            ) {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($resource)->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON})->append(("" . ($value)))), $self, "addResource");
            if ($self->containsDuplicate($resource, $value)) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Found Duplicate Resource: ")->append($resource)), $self);
            }
        }
        $self->{hashMap}->put($resource, $value);
}


sub containsDuplicate {
    my ($self, $resource, $value) = @_;
        my $objectArray = ($java::lang::Object::jloaded{'org::allbinary::util::HashtableUtil'} // java::lang::Object::jload('org::allbinary::util::HashtableUtil'))->getInstance()->getKeysAsArray($self->{hashMap});
        for (my $index = scalar(@{$objectArray}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            my $integer = $self->{hashMap}->get($objectArray->[$index]);
            if (($resource // "\x{110000}") ne ($objectArray->[$index] // "\x{110000}")) {
                if ($value != $integer) {
                    if (int($value // java::lang::Object::jnpe()) == int($integer // java::lang::Object::jnpe())) {
                        return 1;
                    }
                }
            }
        }
        return 0;
}


sub setResources {
    my ($self, $resources) = @_;
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Resource Loader: ")->append(ref($resources))), $self, "setResources");
        $self->{resources} = $resources;
}


# throws Exception
sub getResourceAsStream {
    my ($self, $resource) = @_;
        my $integer = $self->{hashMap}->get($resource);
        my $id = int($integer // java::lang::Object::jnpe());
        my $resources = ($self->{resources});
        my $inputStream = $resources->openRawResource($id);
        if (defined($inputStream)) {
            return $inputStream;
        }
        return $inputStream;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::InputStream ();
# use android::app::Activity ();
# use android::content::Context ();
# use android::content::res::Resources ();
# lazy: use org::allbinary::debug::DebugFactory ();
# lazy: use org::allbinary::debug::NoDebug ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::HashtableUtil ();

1;

