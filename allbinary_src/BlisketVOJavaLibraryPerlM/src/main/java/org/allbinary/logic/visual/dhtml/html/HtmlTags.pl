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

package org::allbinary::logic::visual::dhtml::html::HtmlTags;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{htmlTagVector} = undef unless exists $self->{htmlTagVector};
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{htmlTagVector} = 'org::allbinary::util::BasicArrayListD'->new();
    return $self;
}


sub get {
    my ($self, $index) = @_;
        return $self->{htmlTagVector}->get($index);
}


sub add {
    my ($self, $htmlTag) = @_;
        $self->{htmlTagVector}->add($htmlTag);
}


sub size {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{htmlTagVector}->size()) & 0xffffffff));
}

use java::lang::Object ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::logic::StdUtil ();

1;

