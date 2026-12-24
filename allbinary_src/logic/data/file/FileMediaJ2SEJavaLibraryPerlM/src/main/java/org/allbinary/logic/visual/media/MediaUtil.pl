# Generated Code Do Not Modify

#import com.sun.imageio.plugins.common.ImageUtil;
package org::allbinary::logic::visual::media::MediaUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::visual::media::MediaUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::visual::media::MediaUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub saveImageFile {
    my ($self, $originalImageFile, $newImageFileName, $category, $mediaData, $newWidth, $newHeight) = @_;
        if (!defined($originalImageFile) || !($originalImageFile->isFile())) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Original Image File Does Not Exist.");
        }
        my $bufferedImage = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::ImageIOUtil'} // java::lang::Object::jload('org::allbinary::logic::visual::media::ImageIOUtil'))->read($originalImageFile);
        if (!defined($bufferedImage)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Unable to find ImageReader for this file.");
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            my $hashMap = $self->getImageBufferPropertyHashMap($bufferedImage);
            $self->{logUtil}->putF("Image Properties: " . (java::lang::Object::jstring($hashMap) // 'null'), $self, "saveImageFile()");
        }
        my $imageFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile(($category // 'null') . ($newImageFileName // 'null'));
        $imageFile->createNewFile();
        my $imageUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageUtil'))->getInstance();
        my $newBufferedImage = $imageUtil->createBufferedImageForSave($bufferedImage, $newWidth, $newHeight);
        my $isWritten = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::media::ImageIOUtil'} // java::lang::Object::jload('org::allbinary::logic::visual::media::ImageIOUtil'))->write($newBufferedImage, $mediaData->getName(), $imageFile);
        if (!($isWritten)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Unable to write.");
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            my $commonLabels = ($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance();
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Get Path: ");
            $stringBuffer->append($originalImageFile->getPath());
            $stringBuffer->append("\nNewImageFileName: ");
            $stringBuffer->append($newImageFileName);
            $stringBuffer->append("\nCategory: ");
            $stringBuffer->append($category);
            $stringBuffer->append("\nSave File Type: ");
            $stringBuffer->append($mediaData->getName());
            $stringBuffer->append("\nNew")->append($commonLabels->{WIDTH_LABEL});
            $stringBuffer->appendint($newWidth);
            $stringBuffer->append("\nNew")->append($commonLabels->{HEIGHT_LABEL});
            $stringBuffer->appendint($newHeight);
            $stringBuffer->append("\nFile Length: ");
            $stringBuffer->appendlong(java::lang::Object::jstring_call($originalImageFile, 'length'));
            $stringBuffer->append("\nNew File Length: ");
            $stringBuffer->appendlong(java::lang::Object::jstring_call($imageFile, 'length'));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "saveImageFile()");
        }
}


sub getImageBufferPropertyHashMap {
    my ($class, $bufferedImage) = @_;
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $propertyStringArray = $bufferedImage->getPropertyNames();
        if (defined($propertyStringArray)) {
            for (my $index = 0; $index < scalar(@{$propertyStringArray}); $index++) {
                my $propertyObject = $bufferedImage->getProperty($propertyStringArray->[$index]);
                $hashMap->put(do { my $jc = $propertyStringArray->[$index]; $jc }, java::lang::Object::jstring($propertyObject));
            }
        }
        return $hashMap;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::awt::image::BufferedImage ();
# use java::awt::image::RenderedImage ();
use java::util::HashMap ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::media::image::ImageUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::logic::visual::media::ImageIOUtil ();

1;

