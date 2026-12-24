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

package org::allbinary::logic::visual::dhtml::html::HtmlForm;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{FORMBEGIN} = "<form ";
    $self->{END} = ">";
    $self->{FORMEND} = "</form>";
    $self->{ACTION} = "ACTION=\"";
    $self->{GET} = "GET\"";
    $self->{POST} = "POST\"";
    $self->{METHODS} = [$self->{GET}, $self->{POST}];
    $self->{METHOD} = "METHOD=\"";
    $self->{method} = undef unless exists $self->{method};
    $self->{action} = undef unless exists $self->{action};
    $self->{inputs} = undef unless exists $self->{inputs};
}


sub new {
    my ($class, $action) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{action} = $action;
        $self->{inputs} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    return $self;
}


sub setPost {
    my ($self) = @_;
        $self->{method} = $self->{POST};
}


sub setGet {
    my ($self) = @_;
        $self->{method} = $self->{GET};
}


sub addInput {
    my ($self, $htmlInput) = @_;
        $self->{inputs}->add($htmlInput);
}


sub addTable {
    my ($self, $htmlTable) = @_;
        $self->{inputs}->add($htmlTable);
}


sub toString {
    my ($self) = @_;
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $result = $stringUtil->{EMPTY_STRING};
        my $inputArray = $self->{inputs}->toArray();
        my $inputSize = scalar(@{$inputArray});
        $result = $self->{FORMBEGIN};
        ($result //= 'null') .= ($self->{METHOD} // 'null');
        ($result //= 'null') .= ($self->{method} // 'null');
        ($result //= 'null') .= "\" ";
        ($result //= 'null') .= ($self->{ACTION} // 'null');
        ($result //= 'null') .= ($self->{action} // 'null');
        ($result //= 'null') .= "\" ";
        ($result //= 'null') .= ($self->{END} // 'null');
        for (my $i = 0; $i < $inputSize; $i++) {
            ($result //= 'null') .= (java::lang::Object::jstring($inputArray->[$i]) // 'null');
            ($result //= 'null') .= " ";
        }
        ($result //= 'null') .= ($self->{FORMEND} // 'null');
        return $result;
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::visual::dhtml::html::input::HtmlInput ();
# lazy: use org::allbinary::logic::visual::dhtml::html::table::HtmlTable ();

1;

