# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify

package org::allbinary::media::image::ImagePersistanceUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImagePersistanceUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImagePersistanceUtil::instance;
}


# throws Exception
sub saveWithBatik {
    my ($self, $file, $bufferedImage) = @_;
        my $batikPNGImageWriter = ($java::lang::Object::jloaded{'org::apache::batik::ext::awt::image::codec::png::PNGImageWriter'} // java::lang::Object::jload('org::apache::batik::ext::awt::image::codec::png::PNGImageWriter'))->new();
        my $fileOutputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileOutputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileOutputStream'))->createFromAbFile($file);
        try {
            $batikPNGImageWriter->writeImage($bufferedImage, $fileOutputStream);
        } catch ($exception) { die $exception; } finally {
            $fileOutputStream->flush();
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($fileOutputStream);
        }
        $self->{logUtil}->putF("Wrote Image: " . ($file->getAbsolutePath() // 'null'), $self, $self->{commonStrings}->{SAVE});
}


sub saveWithImageIO_j2_1 {
    my ($self, $filePath, $bufferedImage) = @_;
        $self->saveWithImageIO_jsig_File_BufferedImage('java::io::File'->new($filePath), $bufferedImage);
}
BEGIN { *saveWithImageIO_jsig_String_BufferedImage = \&saveWithImageIO_j2_1; }


sub saveWithImageIO_j2_2 {
    my ($self, $file, $bufferedImage) = @_;
        my $writer = undef;
        my $ios = undef;
        try {
            my $iter = 'javax::imageio::ImageIO'->getImageWritersByFormatName("jpeg");
            if (!($iter->hasNext())) {
                $self->{logUtil}->putF("Unable to save image to jpeg file type.", $self, $self->{commonStrings}->{SAVE});
                return;
            }
            $writer = $iter->next();
            $ios = 'javax::imageio::ImageIO'->createImageOutputStream($file);
            $writer->setOutput($ios);
            my $iwp = $writer->getDefaultWriteParam();
            $iwp->setCompressionMode(($javax::imageio::ImageWriteParam::MODE_EXPLICIT // java::lang::Object::jstatic('javax::imageio::ImageWriteParam', 'MODE_EXPLICIT')));
            $iwp->setCompressionQuality(0.95);
            $writer->write(undef, 'javax::imageio::IIOImage'->new($bufferedImage, undef, undef), $iwp);
            $self->{logUtil}->putF("Wrote Image: " . ($file->getAbsolutePath() // 'null'), $self, $self->{commonStrings}->{SAVE});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{SAVE}, $e);
            } else { die $jexception; }} finally {
            try {
                if (defined($ios)) {
                    $ios->flush();
                    try {
                        if (defined($ios)) {
                            $self->{logUtil}->putF(java::lang::Object::jstring($ios), $ios, $self->{commonStrings}->{CLOSE});
                            $ios->close();
                        }
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                        $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $ios, $self->{commonStrings}->{CLOSE}, $e);
                        } else { die $jexception; }
                }
                }
                if (defined($writer)) {
                    $writer->dispose();
                }
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::io::IOException')) { my $e2 = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{SAVE}, $e2);
                } else { die $jexception; }
        }
        }
}
BEGIN { *saveWithImageIO_jsig_File_BufferedImage = \&saveWithImageIO_j2_2; }

sub saveWithImageIO {
    my ($invocant, @arguments) = @_;
    return saveWithImageIO_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method saveWithImageIO takes " . scalar(@arguments) . " arguments";
}

sub saveWithImageIO_j2 {
    my ($invocant, @arguments) = @_;
    return saveWithImageIO_j2_1($invocant, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY'));
    return saveWithImageIO_j2_2($invocant, @arguments);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::awt::image::BufferedImage ();
use java::io::File ();
# use java::io::IOException ();
use java::util::Iterator ();
# use javax::imageio::IIOImage ();
# use javax::imageio::ImageIO ();
# use javax::imageio::ImageWriteParam ();
# use javax::imageio::ImageWriter ();
# use javax::imageio::stream::ImageOutputStream ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::AbFileOutputStream ();
# lazy: use org::allbinary::logic::io::StreamUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::apache::batik::ext::awt::image::codec::png::PNGImageWriter ();

1;

