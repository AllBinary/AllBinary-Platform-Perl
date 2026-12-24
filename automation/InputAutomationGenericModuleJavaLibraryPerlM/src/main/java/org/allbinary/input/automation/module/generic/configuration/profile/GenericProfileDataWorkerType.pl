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

package org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerTypeInterface';

tie our $hashMap, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap() };
tie our $SAVED_CAPTURE, 'java::lang::LazyStatic', sub { ($org::allbinary::input::automation::module::generic::configuration::profile::SavedCaptureGenericProfileDataWorkerType::SAVED_CAPTURE // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::SavedCaptureGenericProfileDataWorkerType', 'SAVED_CAPTURE')) };
tie our $SCREEN_CAPTURE, 'java::lang::LazyStatic', sub { 'org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType'->new("Screen " . (($org::allbinary::input::media::image::InputImageType::CAPTURE // java::lang::Object::jstatic('org::allbinary::input::media::image::InputImageType', 'CAPTURE'))->getName() // 'null')) };
tie our $COMPARISON, 'java::lang::LazyStatic', sub { 'org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType'->new(($org::allbinary::input::media::image::InputImageType::COMPARISON // java::lang::Object::jstatic('org::allbinary::input::media::image::InputImageType', 'COMPARISON'))->getName()) };
tie our $MOTION, 'java::lang::LazyStatic', sub { 'org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType'->new(($org::allbinary::input::media::image::InputImageType::MOTION // java::lang::Object::jstatic('org::allbinary::input::media::image::InputImageType', 'MOTION'))->getName()) };

sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
}


sub new {
    my ($class, $name) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setName($name);
        $org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::hashMap->put($self->getName(), $self);
    return $self;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub setName {
    my ($self, $name) = @_;
        $self->{name} = $name;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createTextNode($document, ($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerData', 'NAME')), $self->{name});
        return $node;
}


sub toString {
    my ($self) = @_;
        return "GenericProfileDataWorkerType: " . ($self->getName() // 'null');
}


sub getInstance {
    my ($class, $node) = @_;
        my $name = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($node);
        return $org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::hashMap->get($name);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::HashMap ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
use org::allbinary::input::media::image::InputImageType ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerTypeInterface ();
use org::allbinary::input::automation::module::generic::configuration::profile::SavedCaptureGenericProfileDataWorkerType ();
use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerData ();

1;

