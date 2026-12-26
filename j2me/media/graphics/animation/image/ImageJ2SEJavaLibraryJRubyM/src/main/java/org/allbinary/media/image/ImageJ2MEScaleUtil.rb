#
# AllBinary Open License Version 1
# Copyright (c) 2023 AllBinary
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

class ImageJ2MEScaleUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_image_ImageJ2MEScaleUtil_instance
    end
    

    def initialize()
    end
    

    # throws Exception
    def scaleArray(images, width, height)
        scaledImages = Array.new(images.length, nil)
        index = images.length
        while (index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
            scaledImages[index] = self.scale(images[index], width, height)
        end
        return scaledImages
    end
    

    # throws Exception
    def scale(image, width, height)
        sourceWidth = image.getWidth()
        sourceHeight = image.getHeight()
        originalData = (Array.new(image.getWidth() * image.getHeight(), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        image.getRGB(originalData, 0, image.getWidth(), 0, 0, image.getWidth(), image.getHeight())
        scaledData = (Array.new(((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        heightRatioFactor = ((((((8 * sourceHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_idiv(height)
        widthRatioFactor = ((((((8 * sourceWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_idiv(width)
        scaledIndex = ((((scaledData.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        dx = 0
        dy = 0
        index = height
        while (index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
            dy = ((((((index * heightRatioFactor) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) >> ((3) & 31)
            index2 = width
            while (index2 = ((((index2 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
                dx = ((((((index2 * widthRatioFactor) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) >> ((3) & 31)
                (java_aN66788 = scaledData; java_iN66788 = (jp = scaledIndex; scaledIndex = ((((scaledIndex - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN66788[java_iN66788] = originalData[(sourceWidth * dy) + dx])
            end
        end
        scaledImage = ::Javax::Microedition::Lcdui::Image.createRGBImage(scaledData, width, height, true)
        return scaledImage
    end

    def self.instance()
        ImageJ2MEScaleUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_image_ImageJ2MEScaleUtil_instance) ? @@jfields_org_allbinary_media_image_ImageJ2MEScaleUtil_instance : nil
    end

    def self.instance=(value)
        ImageJ2MEScaleUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_image_ImageJ2MEScaleUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_image_ImageJ2MEScaleUtil_instance = ImageJ2MEScaleUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ImageJ2MEScaleUtil.java_static_fields
            return ImageJ2MEScaleUtil.const_get(name, false) if ImageJ2MEScaleUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end

begin
    ImageJ2MEScaleUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

