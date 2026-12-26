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
# package org.allbinary.media.image

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Media; module Image

class ImageRotationUtil
    attr_accessor :anchor

    def jfields_org_allbinary_media_image_ImageRotationUtil
        @anchor = ::Org::Allbinary::Graphics::Anchor::TOP_LEFT
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_image_ImageRotationUtil_instance
    end
    

    def initialize()
        jfields_org_allbinary_media_image_ImageRotationUtil
    end
    

    # throws Exception
    def createRotatedImage(originalImage, rotationInDegrees)
        return originalImage
    end

    def self.instance()
        ImageRotationUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_image_ImageRotationUtil_instance) ? @@jfields_org_allbinary_media_image_ImageRotationUtil_instance : nil
    end

    def self.instance=(value)
        ImageRotationUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_image_ImageRotationUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_image_ImageRotationUtil_instance = ImageRotationUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ImageRotationUtil.java_static_fields
            return ImageRotationUtil.const_get(name, false) if ImageRotationUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Anchor, "org/allbinary/graphics/Anchor" unless const_defined?(:Anchor, false); end; end; end

begin
    ImageRotationUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

