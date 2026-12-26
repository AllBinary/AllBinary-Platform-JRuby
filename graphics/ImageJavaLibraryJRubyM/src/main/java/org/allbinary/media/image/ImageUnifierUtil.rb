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
# require "java/awt/GraphicsEnvironment"
# require "java/awt/GraphicsDevice"
# require "java/awt/GraphicsConfiguration"
# require "java/awt/Graphics2D"
# require "java/awt/image/BufferedImage"

module ::Org; module Allbinary; module Media; module Image

class ImageUnifierUtil
    attr_accessor :logUtil, :imageUtil

    def jfields_org_allbinary_media_image_ImageUnifierUtil
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @imageUtil = ImageUtil.getInstance()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_image_ImageUnifierUtil_instance
    end
    

    def initialize()
        jfields_org_allbinary_media_image_ImageUnifierUtil
    end
    

    def getDefaultConfiguration()
        ge = GraphicsEnvironment.getLocalGraphicsEnvironment()
        gd = ge.getDefaultScreenDevice()
        return gd.getDefaultConfiguration()
    end
    

    def getImage(bufferedImageArray, imageUnifierProperties)
        newBufferedImage = @imageUtil.create(imageUnifierProperties.getWidth(), imageUnifierProperties.getHeight())
        commonLabels = ::Org::Allbinary::StringPackage::CommonLabels.getInstance()
        @logUtil.putF("Setting Image - " + (commonLabels.WIDTH_LABEL).java_text + (newBufferedImage.getWidth()).java_text + (commonLabels.HEIGHT_LABEL).java_text + (newBufferedImage.getHeight()).java_text, self, "getImage")
        g = newBufferedImage.createGraphics()
        columnIndex = 0
        rowIndex = 0
        index = 0
        while index < bufferedImageArray.length
            x = ((((imageUnifierProperties.getImageUnifierCell().getWidth().to_i * (jp = columnIndex; columnIndex = ((((columnIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            y = ((((imageUnifierProperties.getImageUnifierCell().getHeight().to_i * rowIndex) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @logUtil.putF("Adding Image: " + (index).to_s + " x: " + (x).to_s + " y: " + (y).to_s, self, "getImage")
            g.drawImage(bufferedImageArray[index], x, y, imageUnifierProperties.getImageUnifierCell().getWidth().to_i, imageUnifierProperties.getImageUnifierCell().getHeight().to_i, nil)
            totalColumnsMinusOne = (((((imageUnifierProperties.getColumns().to_i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if columnIndex > totalColumnsMinusOne
                rowIndex = ((((rowIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                columnIndex = 0
            end
            index += 1
        end
        g.dispose()
        return newBufferedImage
    end

    def self.instance()
        ImageUnifierUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_image_ImageUnifierUtil_instance) ? @@jfields_org_allbinary_media_image_ImageUnifierUtil_instance : nil
    end

    def self.instance=(value)
        ImageUnifierUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_image_ImageUnifierUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_image_ImageUnifierUtil_instance = ImageUnifierUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ImageUnifierUtil.java_static_fields
            return ImageUnifierUtil.const_get(name, false) if ImageUnifierUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonLabels, "org/allbinary/string/CommonLabels" unless const_defined?(:CommonLabels, false); end; end; end
autoload :ImageUnifierProperties, "org/allbinary/media/image/ImageUnifierProperties" unless const_defined?(:ImageUnifierProperties, false)
autoload :ImageUtil, "org/allbinary/media/image/ImageUtil" unless const_defined?(:ImageUtil, false)

begin
    ImageUnifierUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

