# Generated Code Do Not Modify

package org::allbinary::graphics::opengles::OpenGLLogUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::opengles::OpenGLLogUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{MAX_TEXTURE} = " Max Texture Size: ";
    $self->{LOG_ERROR} = "logError";
    $self->{IMAGE} = " Image: ";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::opengles::OpenGLLogUtil::instance;
}


sub logError_j1 {
    my ($self, $gl) = @_;
        my $error = $gl->glGetError();
        if ($error != ($javax::microedition::khronos::opengles::GL10::GL_NO_ERROR // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_NO_ERROR'))) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::image::opengles::OpenGLStrings'} // java::lang::Object::jload('org::allbinary::image::opengles::OpenGLStrings'))->getInstance()->{GL_ERROR_LABEL});
            $stringBuffer->appendint($error);
            if ($error == 1281) {
                $stringBuffer->append($self->{MAX_TEXTURE});
                my $maxTextureSize = [(0) x (1)];
                $gl->glGetIntegerv(($javax::microedition::khronos::opengles::GL10::GL_MAX_TEXTURE_SIZE // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_MAX_TEXTURE_SIZE')), $maxTextureSize, 0);
                $stringBuffer->appendint($maxTextureSize->[0]);
            }
            if ($error == 1280) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring($stringBuffer), $self, ($java::lang::Object::jloaded{'org::allbinary::image::opengles::OpenGLStrings'} // java::lang::Object::jload('org::allbinary::image::opengles::OpenGLStrings'))->getInstance()->{SET});
            } else {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(java::lang::Object::jstring($stringBuffer), $self);
            }
        }
}


sub logError_j2 {
    my ($self, $gl, $image) = @_;
        my $error = $gl->glGetError();
        if ($error != ($javax::microedition::khronos::opengles::GL10::GL_NO_ERROR // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_NO_ERROR'))) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::image::opengles::OpenGLStrings'} // java::lang::Object::jload('org::allbinary::image::opengles::OpenGLStrings'))->getInstance()->{GL_ERROR_LABEL});
            $stringBuffer->appendint($error);
            if ($error == 1281) {
                $stringBuffer->append($self->{MAX_TEXTURE});
                my $maxTextureSize = [(0) x (1)];
                $gl->glGetIntegerv(($javax::microedition::khronos::opengles::GL10::GL_MAX_TEXTURE_SIZE // java::lang::Object::jstatic('javax::microedition::khronos::opengles::GL10', 'GL_MAX_TEXTURE_SIZE')), $maxTextureSize, 0);
                $stringBuffer->appendint($maxTextureSize->[0]);
            }
            $stringBuffer->append($self->{IMAGE});
            $stringBuffer->append(java::lang::Object::jstring($image));
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring($stringBuffer), $self, $self->{LOG_ERROR});
        }
}

sub logError {
    my ($invocant, @arguments) = @_;
    return logError_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return logError_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method logError takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::khronos::opengles::GL10 ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::image::opengles::OpenGLStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();

1;

