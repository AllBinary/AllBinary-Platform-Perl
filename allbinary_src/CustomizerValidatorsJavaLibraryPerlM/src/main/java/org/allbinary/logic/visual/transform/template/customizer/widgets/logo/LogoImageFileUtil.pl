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

package org::allbinary::logic::visual::transform::template::customizer::widgets::logo::LogoImageFileUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{directory} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::Directory'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::Directory'))->getInstance();
    $self->{fileName} = undef unless exists $self->{fileName};
    $self->{imageFileAbPath} = undef unless exists $self->{imageFileAbPath};
}


sub new {
    my ($class, $imageAbPath, $imageFile) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{fileName} = $imageFile;
        $self->{imageFileAbPath} = $imageAbPath;
    return $self;
}


# throws Exception
sub saveFiles {
    my ($self, $fileItem) = @_;
        if (!defined($self->{fileName})) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Image File Name Was Null");
        }
        if (!($self->{directory}->create($self->{imageFileAbPath}))) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Unable to save file to non creatable directory");
        }
        my $originalImageFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile((java::lang::Object::jstring($self->{imageFileAbPath}) // 'null') . ($self->{fileName} // 'null'));
        $originalImageFile->createNewFile();
        ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileUtil'))->getInstance()->write('java::io::ByteArrayInputStream'->new($fileItem->get()), $originalImageFile);
}

use java::lang::Object ();
use java::io::ByteArrayInputStream ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::FileUtil ();
# lazy: use org::allbinary::logic::io::file::directory::Directory ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::apache::commons::fileupload::FileItem ();

1;

