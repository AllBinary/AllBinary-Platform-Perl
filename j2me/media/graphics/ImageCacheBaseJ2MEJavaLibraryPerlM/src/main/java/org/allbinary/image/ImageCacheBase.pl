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

package org::allbinary::image::ImageCacheBase;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{imageFactory} = ($java::lang::Object::jloaded{'org::allbinary::image::ImageFactory'} // java::lang::Object::jload('org::allbinary::image::ImageFactory'))->getInstance();
    $self->{hashtable} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
    $self->{SIZE} = 128;
    $self->{widths} = [(0) x ($self->{SIZE})];
    $self->{heights} = [(0) x ($self->{SIZE})];
    $self->{listOfList} = [(undef) x ($self->{SIZE})];
    $self->{availableListOfList} = [(undef) x ($self->{SIZE})];
    $self->{volume} = 0;
    $self->{nextIndex} = 0;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        for (my $index = ((((scalar(@{$self->{listOfList}}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            do { my $ja = $self->{listOfList}; my $ji = $index; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new() };
        }
        for (my $index = ((((scalar(@{$self->{availableListOfList}}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            do { my $ja = $self->{availableListOfList}; my $ji = $index; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new() };
        }
    return $self;
}


sub getImage {
    my ($self, $resourceId) = @_;
        my $imageCanBeNull = $self->{hashtable}->get($resourceId);
        if (!defined($imageCanBeNull)) {
            return ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE'));
        }
        return $imageCanBeNull;
}


sub releaseAll {
    my ($self) = @_;
        for (my $index = ((((scalar(@{$self->{listOfList}}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $self->{availableListOfList}->[$index]->clear();
            $self->{availableListOfList}->[$index]->addAllList($self->{listOfList}->[$index]);
        }
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("ImageCache: ")->append(java::lang::Object::jstring($self))), $self, "releaseAll");
}


sub getIndexWH {
    my ($self, $width, $height) = @_;
        my $foundIndex = -1;
        my $size = scalar(@{$self->{widths}});
        for (my $index = 0; $index < $size; $index++) {
            if ($self->{widths}->[$index] == $width && $self->{heights}->[$index] == $height) {
                $foundIndex = $index;
                return $foundIndex;
            }
        }
        return $foundIndex;
}


sub getFromAvailable {
    my ($self, $foundIndex, $width, $height) = @_;
        if ($foundIndex != -1) {
            if ($self->{availableListOfList}->[$foundIndex]->size() > 0) {
                my $list = $self->{availableListOfList}->[$foundIndex];
                return $list->removeAt((((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
            }
        }
        return ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE'));
}


# throws Exception
sub get {
    my ($self, $caller, $width, $height) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub getWithKey {
    my ($self, $key) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub createImage {
    my ($self, $caller, $width, $height) = @_;
        return $self->{imageFactory}->createImage($caller, $width, $height);
}


# throws Exception
sub createImageFromInputStream {
    my ($self, $key, $inputStream) = @_;
        return $self->{imageFactory}->createImageFromInputStream($key, $inputStream);
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        for (my $index = (((($self->{nextIndex} - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $width = $self->{widths}->[$index];
            my $height = $self->{heights}->[$index];
            my $total = $self->{listOfList}->[$index]->size();
            my $totalAvailable = $self->{availableListOfList}->[$index]->size();
            $stringBuffer->append(" w: ");
            $stringBuffer->appendint($width);
            $stringBuffer->append(" h: ");
            $stringBuffer->appendint($height);
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{TOTAL_LABEL});
            $stringBuffer->appendint($total);
            $stringBuffer->append(" available: ");
            $stringBuffer->appendint($totalAvailable);
        }
        return java::lang::Object::jstring($stringBuffer);
}


sub getHashtableP {
    my ($self) = @_;
        return $self->{hashtable};
}


sub init {
    my ($self, $image) = @_;
}


sub initProgress {
    my ($self) = @_;
}

use java::lang::Object ();
use java::io::InputStream ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::image::ImageFactory ();

1;

