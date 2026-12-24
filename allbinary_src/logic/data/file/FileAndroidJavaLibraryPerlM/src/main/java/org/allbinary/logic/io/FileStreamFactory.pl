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

package org::allbinary::logic::io::FileStreamFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{context} = undef unless exists $self->{context};
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame($org::allbinary::logic::io::FileStreamFactory::SINGLETON, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::logic::io::FileStreamFactory::SINGLETON = 'org::allbinary::logic::io::FileStreamFactory'->new(($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance()->getContext());
        }
        return $org::allbinary::logic::io::FileStreamFactory::SINGLETON;
}


sub new {
    my ($class, $context) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{context} = $context;
    return $self;
}


# throws Exception
sub getFileInputStreamInstance {
    my ($self, $path, $fileName) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileInputStream'))->new($self->getContext()->openFileInput($fileName));
}


# throws Exception
sub getFileOutputStreamInstance {
    my ($self, $path, $fileName) = @_;
        my $context = $self->getContext();
        $context->deleteFile($fileName);
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileOutputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileOutputStream'))->new($context->openFileOutput($fileName, 0));
}


# throws Exception
sub delete {
    my ($self, $path, $fileName) = @_;
        $self->getContext()->deleteFile($fileName);
}


sub getContext {
    my ($self) = @_;
        return $self->{context};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use android::content::Context ();
# lazy: use org::allbinary::data::resource::ResourceUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::io::AbFileInputStream ();
# lazy: use org::allbinary::logic::io::AbFileOutputStream ();

1;

