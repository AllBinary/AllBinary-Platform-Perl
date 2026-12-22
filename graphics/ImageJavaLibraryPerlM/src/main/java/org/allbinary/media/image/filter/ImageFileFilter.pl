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

#TWB - replace with file visitor version
package org::allbinary::media::image::filter::ImageFileFilter;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub accept {
    my ($self, $f) = @_;
    return $self->SUPER::accept(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::accept');
        if ($f->isDirectory()) {
            return 1;
        }
        my $s = $f->getName();
        my $i = rindex($s, ".");
        if ($i > 0 && $i < ((((length($s) - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
            my $ext = lc((($i + 1) >= 0 && ($i + 1) <= length($s) ? substr($s, ($i + 1)) : java::lang::Object::jsubstring($s, ($i + 1))));
            if (($ext eq "jpg") || ($ext eq "jpeg")) {
                return 1;
            }
        }
        return 0;
}


sub getDescription {
    my ($self) = @_;
    return $self->SUPER::getDescription(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDescription');
        return "Accepts .jpg and .jpeg files";
}

use java::lang::Object ();
use java::io::File ();
# use javax::swing::filechooser::FileFilter ();

1;

