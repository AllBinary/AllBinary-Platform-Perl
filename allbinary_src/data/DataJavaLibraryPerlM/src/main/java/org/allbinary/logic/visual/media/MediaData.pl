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

package org::allbinary::logic::visual::media::MediaData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $hashMap, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap() };

sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{type} = undef unless exists $self->{type};
    $self->{extension} = undef unless exists $self->{extension};
}


sub new {
    my ($class, $a_Name) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{name} = $a_Name;
        $self->{extension} = "." . ($self->{name} // 'null');
        $self->{type} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaTypeData'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaTypeData'))->getInstance()->{NOT_RESIZABLE_MEDIA};
        $org::allbinary::logic::visual::media::MediaData::hashMap->put($a_Name, $self);
    return $self;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub getType {
    my ($self) = @_;
        return $self->{type};
}


sub getExtension {
    my ($self) = @_;
        return $self->{extension};
}


sub isConvertableTo {
    my ($self, $mediaData) = @_;
        if (java::lang::Object::jsame($self, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaDataFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaDataFactory'))->getInstance()->{GIF})
             && java::lang::Object::jsame($mediaData, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaDataFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaDataFactory'))->getInstance()->{JPG})
            ) {
            return 1;
        }
        return 0;
}


sub toString {
    my ($self) = @_;
        return $self->getName();
}


# throws Exception
sub get {
    my ($class, $a_Name) = @_;
        my $mediaData = $org::allbinary::logic::visual::media::MediaData::hashMap->get($a_Name);
        if (defined($mediaData)) {
            return $mediaData;
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "No Such MediaData");
        }
}


sub getDefault {
    my ($class) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::MediaDataFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::media::MediaDataFactory'))->getInstance()->{JPG};
}


sub toHashMap {
    my ($class) = @_;
        return $org::allbinary::logic::visual::media::MediaData::hashMap;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::HashMap ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::visual::media::MediaTypeData ();
# lazy: use org::allbinary::logic::visual::media::MediaDataFactory ();

1;

