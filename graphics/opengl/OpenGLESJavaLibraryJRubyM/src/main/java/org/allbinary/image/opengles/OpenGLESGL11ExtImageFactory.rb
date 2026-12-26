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
# frozen_string_literal: false
# package org.allbinary.image.opengles

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/image/opengles/OpenGLImageFactory"

module ::Org; module Allbinary; module Image; module Opengles

class OpenGLESGL11ExtImageFactory < OpenGLImageFactory
    

    def getInstance(image, bitmapFactory, textureFactory)
        return OpenGLESGL11ExtImage.new(image, bitmapFactory, textureFactory)
    end
    java_overload :getInstance, 3, -> { [::Javax::Microedition::Lcdui::Image, ::Org::Allbinary::Platform::Graphics::PlatformBitmapBaseFactory, ::Org::Allbinary::Platform::Opengles::PlatformTextureBaseFactory] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Image)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Platform::Graphics::PlatformBitmapBaseFactory)) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Platform::Opengles::PlatformTextureBaseFactory)) end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Platform; module Graphics; autoload :PlatformBitmapBaseFactory, "org/allbinary/platform/graphics/PlatformBitmapBaseFactory" unless const_defined?(:PlatformBitmapBaseFactory, false); end; end; end; end
module ::Org; module Allbinary; module Platform; module Opengles; autoload :PlatformTextureBaseFactory, "org/allbinary/platform/opengles/PlatformTextureBaseFactory" unless const_defined?(:PlatformTextureBaseFactory, false); end; end; end; end
autoload :OpenGLESGL11ExtImage, "org/allbinary/image/opengles/OpenGLESGL11ExtImage" unless const_defined?(:OpenGLESGL11ExtImage, false)

end; end; end; end

