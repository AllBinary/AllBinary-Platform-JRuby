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

class ImageToRotationImageArrayUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_image_ImageToRotationImageArrayUtil_instance
    end
    

    def initialize()
    end
    

    # throws Exception
    def generate(image, angleIncrement, totalAngle)
        imageRotationUtil = ImageRotationUtil.getInstance()
        totalFrames = (totalAngle).java_idiv(angleIncrement)
        imageArray = Array.new(totalFrames, nil)
        imageArray[0] = image
        index = 1
        while index < totalFrames
            imageArray[index] = imageRotationUtil.createRotatedImage(image, ((((index * angleIncrement) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            index += 1
        end
        return imageArray
    end

    def self.instance()
        ImageToRotationImageArrayUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_image_ImageToRotationImageArrayUtil_instance) ? @@jfields_org_allbinary_media_image_ImageToRotationImageArrayUtil_instance : nil
    end

    def self.instance=(value)
        ImageToRotationImageArrayUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_image_ImageToRotationImageArrayUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_image_ImageToRotationImageArrayUtil_instance = ImageToRotationImageArrayUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ImageToRotationImageArrayUtil.java_static_fields
            return ImageToRotationImageArrayUtil.const_get(name, false) if ImageToRotationImageArrayUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
autoload :ImageRotationUtil, "org/allbinary/media/image/ImageRotationUtil" unless const_defined?(:ImageRotationUtil, false)

begin
    ImageToRotationImageArrayUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

