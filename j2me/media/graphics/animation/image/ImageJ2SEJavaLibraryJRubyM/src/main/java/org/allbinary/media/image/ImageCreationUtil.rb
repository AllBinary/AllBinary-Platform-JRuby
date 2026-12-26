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
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Media; module Image

class ImageCreationUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_image_ImageCreationUtil_instance
    end
    

    def initialize()
    end
    

    # throws Exception
    def createImageWH(width, height)
        image = ::Org::Allbinary::Image::GameFeatureImageCacheFactory.getInstance().get(self.class.java_name, width, height)
        return image
    end
    

    # throws Exception
    def createImage(width, height, maxScaleX, maxScaleY)
        maxScaleX = maxScaleX.to_f
        maxScaleY = maxScaleY.to_f
        image = ::Org::Allbinary::Image::GameFeatureImageCacheFactory.getInstance().get(self.class.java_name, (((((((width).to_f * maxScaleX)).java_d2i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((((height).to_f * maxScaleY)).java_d2i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        return image
    end

    def self.instance()
        ImageCreationUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_image_ImageCreationUtil_instance) ? @@jfields_org_allbinary_media_image_ImageCreationUtil_instance : nil
    end

    def self.instance=(value)
        ImageCreationUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_image_ImageCreationUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_image_ImageCreationUtil_instance = ImageCreationUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ImageCreationUtil.java_static_fields
            return ImageCreationUtil.const_get(name, false) if ImageCreationUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Image; autoload :GameFeatureImageCacheFactory, "org/allbinary/image/GameFeatureImageCacheFactory" unless const_defined?(:GameFeatureImageCacheFactory, false); end; end; end

begin
    ImageCreationUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

