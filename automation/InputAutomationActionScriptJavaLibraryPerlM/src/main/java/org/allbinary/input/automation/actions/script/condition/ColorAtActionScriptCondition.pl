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

package org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition','org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionInterface';

our $NAME = "If Color At";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{colorAtActionScriptConditionJPanel} = undef unless exists $self->{colorAtActionScriptConditionJPanel};
    $self->{point} = undef unless exists $self->{point};
    $self->{colorRangeInterface} = ($java::lang::Object::jloaded{'org::allbinary::media::image::analysis::ColorRange'} // java::lang::Object::jload('org::allbinary::media::image::analysis::ColorRange'))->new();
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    die "No constructor of ColorAtActionScriptCondition takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $node) = @_;
    my $self = $class->SUPER::new($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition::NAME, $node);
    _init_fields($self);
        # super(...) made $self above
        $self->{point} = 'java::awt::Point'->new(0, 0);
        my $actionNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'NAME')), $node->getChildNodes());
        if (defined($actionNode)) {
            my $nodeList = $actionNode->getChildNodes();
            for (my $index = 0; $index < $nodeList->getLength(); $index++) {
                my $childNode = $nodeList->item($index);
                if ($childNode->getNodeName()->compareTo(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::LOCATION_X // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'LOCATION_X'))) == 0) {
                    my $locationX = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                    do { my $jo = $self->{point}; $jo->{x} = ("" . ($locationX)) };
                } elsif ($childNode->getNodeName()->compareTo(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::LOCATION_Y // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'LOCATION_Y'))) == 0) {
                    my $locationY = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                    do { my $jo = $self->{point}; $jo->{y} = ("" . ($locationY)) };
                } elsif ($childNode->getNodeName()->compareTo(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::MIN_RED // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'MIN_RED'))) == 0) {
                    my $string = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                    $self->getColorRangeInterface()->setMinRed(("" . ($string)));
                } elsif ($childNode->getNodeName()->compareTo(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::MAX_RED // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'MAX_RED'))) == 0) {
                    my $string = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                    $self->getColorRangeInterface()->setMaxRed(("" . ($string)));
                } elsif ($childNode->getNodeName()->compareTo(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::MIN_GREEN // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'MIN_GREEN'))) == 0) {
                    my $string = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                    $self->getColorRangeInterface()->setMinGreen(("" . ($string)));
                } elsif ($childNode->getNodeName()->compareTo(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::MAX_GREEN // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'MAX_GREEN'))) == 0) {
                    my $string = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                    $self->getColorRangeInterface()->setMaxGreen(("" . ($string)));
                } elsif ($childNode->getNodeName()->compareTo(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::MIN_BLUE // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'MIN_BLUE'))) == 0) {
                    my $string = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                    $self->getColorRangeInterface()->setMinBlue(("" . ($string)));
                } elsif ($childNode->getNodeName()->compareTo(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::MAX_BLUE // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'MAX_BLUE'))) == 0) {
                    my $string = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                    $self->getColorRangeInterface()->setMaxBlue(("" . ($string)));
                }
            }
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Color At Action Script Condition Node Null");
        }
        $self->init();
    return $self;
}


sub _new0 {
    my ($class) = @_;
    my $self = $class->SUPER::new($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition::NAME);
    _init_fields($self);
        # super(...) made $self above
        $self->{point} = 'java::awt::Point'->new(0, 0);
        $self->init();
    return $self;
}


sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        $self->{colorAtActionScriptConditionJPanel} = ($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel'))->new($self);
}


sub getPoint {
    my ($self) = @_;
    return $self->SUPER::getPoint(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPoint');
        return $self->{point};
}


sub setPoint {
    my ($self, $point) = @_;
    return $self->SUPER::setPoint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPoint');
        $self->{point} = $point;
}


sub showDialog {
    my ($self) = @_;
    return $self->SUPER::showDialog(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::showDialog');
        $self->{colorAtActionScriptConditionJPanel}->getColorAtActionJDialog()->setVisible(1);
}


sub toHashMap {
    my ($self) = @_;
    return $self->SUPER::toHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toHashMap');
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::LOCATION_X // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'LOCATION_X')), ("" . ($self->getPoint()->{x})));
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::LOCATION_Y // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'LOCATION_Y')), ("" . ($self->getPoint()->{y})));
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::MIN_RED // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'MIN_RED')), ("" . ($self->getColorRangeInterface()->getMinRed())));
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::MAX_RED // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'MAX_RED')), ("" . ($self->getColorRangeInterface()->getMaxRed())));
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::MIN_GREEN // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'MIN_GREEN')), ("" . ($self->getColorRangeInterface()->getMinGreen())));
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::MAX_GREEN // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'MAX_GREEN')), ("" . ($self->getColorRangeInterface()->getMaxGreen())));
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::MIN_BLUE // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'MIN_BLUE')), ("" . ($self->getColorRangeInterface()->getMinBlue())));
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::MAX_BLUE // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'MAX_BLUE')), ("" . ($self->getColorRangeInterface()->getMaxBlue())));
        $self->{logUtil}->putF("HashMap: " . (java::lang::Object::jstring($hashMap) // 'null'), $self, "toHashMap()");
        return $hashMap;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        my $node = $self->SUPER::toXmlNode($document);
        $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNodeWithValueNodes($document, ($org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', 'NAME')), $self->toHashMap()));
        return $node;
}


# throws Exception
sub shouldProcess_jsig_LONG {
    my ($self, $frame) = @_;
    return $self->SUPER::shouldProcess(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::shouldProcess');
        my $capturedBufferedImageCacheable = (($java::lang::Object::jloaded{'org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton'} // java::lang::Object::jload('org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton'))->getInstance())->get(("" . ($frame)));
        my $bufferedImage = $capturedBufferedImageCacheable->getBufferedImage();
        my $automaticCacheInterface = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::ColorCacheFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::ColorCacheFactory'))->getInstance();
        my $colorInteger = ("" . ($bufferedImage->getRGB($self->getPoint()->{x}, $self->getPoint()->{y})));
        my $colorCacheable = $automaticCacheInterface->get($colorInteger);
        my $color = $colorCacheable->getColor();
        if ($self->{colorRangeInterface}->isInRange($color)) {
            return $self->SUPER::shouldProcess($frame);
        }
        return 0;
}

sub shouldProcess {
return $_[0]->shouldProcess_jsig_LONG(@_[1..$#_]) if @_ == 2 && !ref($_[1]);
return $_[0]->SUPER::shouldProcess(@_[1..$#_]) if @_ == 2 && !ref($_[1]);
    return $_[0]->SUPER::shouldProcess(@_[1..$#_]) if @_ != 2 && __PACKAGE__->can('SUPER::shouldProcess');
    return $_[0]->shouldProcess_jsig_LONG(@_[1..$#_]);
}


sub log {
    my ($self) = @_;
    return $self->SUPER::log(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::log');
        my $message = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("getPoint(): ")->append(java::lang::Object::jstring($self->getPoint()))->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE})->append(java::lang::Object::jstring($self->getColorRangeInterface())));
        $self->{logUtil}->putF($message, $self, "log");
}


sub getColorRangeInterface {
    my ($self) = @_;
    return $self->SUPER::getColorRangeInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getColorRangeInterface');
        return $self->{colorRangeInterface};
}


sub setColorRangeInterface {
    my ($self, $colorRangeInterface) = @_;
    return $self->SUPER::setColorRangeInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::image::analysis::ColorRangeInterface'))) && __PACKAGE__->can('SUPER::setColorRangeInterface');
        $self->{colorRangeInterface} = $colorRangeInterface;
}

use java::lang::Object ();
# use java::awt::Color ();
# use java::awt::Point ();
# use java::awt::image::BufferedImage ();
use java::util::HashMap ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::graphics::color::ColorCacheFactory ();
# lazy: use org::allbinary::graphics::color::ColorCacheable ();
# lazy: use org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::util::cache::AutomaticCacheInterface ();
# lazy: use org::allbinary::media::image::analysis::ColorRange ();
# lazy: use org::allbinary::media::image::analysis::ColorRangeInterface ();
# lazy: use org::allbinary::media::image::cache::BufferedImageFrameCacheable ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
use org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition ();
use org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionInterface ();
use org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData ();
# lazy: use org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel ();

1;

