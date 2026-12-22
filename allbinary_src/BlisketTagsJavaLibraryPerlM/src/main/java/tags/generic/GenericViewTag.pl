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

package tags::generic::GenericViewTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'tags::TransformTag';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{output} = undef unless exists $self->{output};
    $self->{file} = undef unless exists $self->{file};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
    return $self;
}


sub setOutput {
    my ($self, $value) = @_;
    return $self->SUPER::setOutput(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setOutput');
        $self->{output} = $value;
        $self->getPropertiesHashMap()->put(($java::lang::Object::jloaded{'org::allbinary::logic::io::InputOutputTypeData'} // java::lang::Object::jload('org::allbinary::logic::io::InputOutputTypeData'))->getInstance()->{NAME}, $self->{output});
}


sub setFile {
    my ($self, $value) = @_;
    return $self->SUPER::setFile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFile');
        $self->{file} = $value;
        $self->getPropertiesHashMap()->put(($java::lang::Object::jloaded{'org::allbinary::logic::io::InputOutputTypeData'} // java::lang::Object::jload('org::allbinary::logic::io::InputOutputTypeData'))->getInstance()->{FILE}, $self->{file});
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::InputOutputTypeData ();
use tags::TransformTag ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

