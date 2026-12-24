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

package org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface','org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface';

our $DEFAULT_PROFILES_PATH = "./modules/configs/profiles/";
tie our $DEFAULT_PROFILE_ACTIONS_PATH, 'java::lang::LazyStatic', sub { ($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles::DEFAULT_PROFILES_PATH // 'null') . "actions/" };
tie our $DEFAULT_FILE, 'java::lang::LazyStatic', sub { ($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles::DEFAULT_PROFILES_PATH // 'null') . "profiles.xml" };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{hashMap} = undef unless exists $self->{hashMap};
    $self->{profilesDefaultListModelHelper} = undef unless exists $self->{profilesDefaultListModelHelper};
    $self->{fileName} = undef unless exists $self->{fileName};
}


sub new {
    my ($class, $fileName) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{fileName} = $fileName;
        $self->{profilesDefaultListModelHelper} = ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::DefaultListModelHelper'} // java::lang::Object::jload('org::allbinary::input::automation::module::DefaultListModelHelper'))->new();
        $self->{hashMap} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        if ('java::io::File'->new($fileName)->isFile()) {
            my $bytes = [(0) x (100000)];
            my $idFile = 'java::io::FileInputStream'->new($fileName);
            my $length = $idFile->read($bytes);
            my $data = pack("C*", @{$bytes});
            my $endIndex = rindex($data, ">");
            my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create((($endIndex + 1) <= length($data) && ($endIndex + 1) >= 0 ? substr($data, 0, ($endIndex + 1)) : java::lang::Object::jsubstring($data, 0, ($endIndex + 1))));
            my $nodeList = $document->getElementsByTagName(($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfilesData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfilesData', 'NAME')));
            $self->{logUtil}->putF("Number Of Profiles Specified: " . $nodeList->getLength(), $self, "Contructor");
            if (defined($nodeList)) {
                $self->initProfiles($nodeList->item(0));
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', (($org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData', 'NAME')) // 'null') . " Name Node Node Children");
            }
            $self->{logUtil}->putF("Loaded: " . $self->{hashMap}->size() . " Configuration Profile Actions", $self, "Contructor");
        } else {
            $self->{logUtil}->putF("No Generic Profile: " . ($fileName // 'null'), $self, "Contructor");
        }
        $self->getDefaultListModelHelper()->initDefaultModelList();
    return $self;
}


# throws Exception
sub initProfiles {
    my ($self, $node) = @_;
        my $nodeList = $node->getChildNodes();
        for (my $index = 0; $index < $nodeList->getLength(); $index++) {
            my $profileNameNode = $nodeList->item($index);
            if (($profileNameNode->getNodeName() cmp ($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileData', 'NAME'))) == 0) {
                my $genericProfile = ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile'))->_new1_1($profileNameNode);
                $self->{hashMap}->put($genericProfile->getName(), $genericProfile);
                $self->getDefaultListModelHelper()->add($genericProfile->getName());
            }
        }
}


sub getDefaultListModelHelper {
    my ($self) = @_;
        return $self->{profilesDefaultListModelHelper};
}


# throws Exception
sub get {
    my ($self, $name) = @_;
        my $genericProfile = $self->{hashMap}->get($name);
        if (!defined($genericProfile)) {
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->putF("No Generic Profile Named: " . ($name // 'null') . " availability was: " . ($self->{hashMap} // 'null'), $self, $commonStrings->{GET});
        }
        return $genericProfile;
}


# throws Exception
sub add {
    my ($self, $name) = @_;
        $self->{hashMap}->put($name, ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile'))->_new1_2($name));
        $self->getDefaultListModelHelper()->add($name);
        $self->getDefaultListModelHelper()->initDefaultModelList();
        $self->save();
}


# throws Exception
sub remove {
    my ($self, $name) = @_;
        $self->{hashMap}->remove($name);
        $self->getDefaultListModelHelper()->remove($name);
        $self->getDefaultListModelHelper()->initDefaultModelList();
        $self->save();
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $node = $document->createElement(($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfilesData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfilesData', 'NAME')));
        my $set = $self->{hashMap}->keySet();
        my $nameArray = $set->toArray();
        my $size = scalar(@{$nameArray});
        for (my $index = 0; $index < $size; $index++) {
            my $genericProfile = $self->{hashMap}->get($nameArray->[$index]);
            $node->appendChild($genericProfile->toXmlNode($document));
        }
        return $node;
}


# throws Exception
sub toXmlDoc {
    my ($self) = @_;
        my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create();
        my $node = $self->toXmlNode($document);
        $document->appendChild($node);
        return $document;
}


# throws Exception
sub save {
    my ($self) = @_;
        my $idFile = 'java::io::FileOutputStream'->new($self->{fileName});
        my $idOutData = 'java::io::DataOutputStream'->new($idFile);
        my $documentString = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($self->toXmlDoc());
        $idOutData->writeBytes($documentString);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::DataOutputStream ();
use java::io::File ();
use java::io::FileInputStream ();
use java::io::FileOutputStream ();
use java::util::HashMap ();
use java::util::Set ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
use org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface ();
# lazy: use org::allbinary::input::automation::module::DefaultListModelHelper ();
use org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfilesData ();
use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileData ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile ();

1;

