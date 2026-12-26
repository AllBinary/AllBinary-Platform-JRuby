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
# require "java/awt/Graphics2D"
# require "java/awt/Image"
# require "java/awt/image/BufferedImage"

module ::Org; module Allbinary; module Media; module Image

class ImageJ2SERotationUtil
    attr_accessor :imageUtil, :imageJ2SEUtil, :TWO_PIE

    def jfields_org_allbinary_media_image_ImageJ2SERotationUtil
        @imageUtil = ImageUtil.getInstance()
        @imageJ2SEUtil = ImageJ2SEUtil.getInstance()
        @TWO_PIE = 2 * Math::PI
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_image_ImageJ2SERotationUtil_instance
    end
    

    def initialize()
        jfields_org_allbinary_media_image_ImageJ2SERotationUtil
    end
    

    def getRotatedImage(bufferedImage, totalAngle)
        return self.getRotatedImageRadians(bufferedImage, @TWO_PIE * (totalAngle).to_f / 360.0)
    end
    

    def getRotatedImageRadians(bufferedImage, radians)
        radians = radians.to_f
        newBufferedImage = @imageUtil.create(bufferedImage.getWidth(nil), bufferedImage.getHeight(nil))
        return self.drawRotatedImageRadians(bufferedImage, newBufferedImage, newBufferedImage.createGraphics(), radians)
    end
    

    def drawRotatedImageRadians(bufferedImage, newBufferedImage, g, radians)
        radians = radians.to_f
        g.rotate(radians, (newBufferedImage.getWidth(nil)).java_div(2), (newBufferedImage.getHeight(nil)).java_div(2))
        g.drawImage(bufferedImage, 0, 0, bufferedImage.getWidth(nil), bufferedImage.getHeight(nil), nil)
        g.dispose()
        return newBufferedImage
    end
    

    def rotateImage(bufferedImage, newBufferedImage, totalAngle)
        g = newBufferedImage.createGraphics()
        g.setBackground(@imageJ2SEUtil.TRANSPARENT_COLOR)
        g.clearRect(0, 0, newBufferedImage.getWidth(), newBufferedImage.getHeight())
        return self.drawRotatedImageRadians(bufferedImage, newBufferedImage, g, @TWO_PIE * (totalAngle).to_f / 360.0)
    end
    

    def createRotatedImage(bufferedImage, newBufferedImage, totalAngle)
        g = newBufferedImage.createGraphics()
        return self.drawRotatedImageRadians(bufferedImage, newBufferedImage, g, @TWO_PIE * (totalAngle).to_f / 360.0)
    end
    

    def getRotatedImages(bufferedImage, numberOfFrames, totalAngle)
        bufferedImageArray = Array.new(numberOfFrames, nil)
        arc = (@TWO_PIE) * (totalAngle).to_f / 360.0
        size = bufferedImageArray.length
        index = 0
        while index < size
            radians = (arc / (size).to_f) * (index).to_f
            bufferedImageArray[index] = self.getRotatedImageRadians(bufferedImage, radians)
            index += 1
        end
        return bufferedImageArray
    end
    

    def createSpriteImage(bufferedImageArray)
        columns = 9
        rows = 0
        size = bufferedImageArray.length
        if size < columns
            columns = size
        end
        rows = ((size).java_idiv(columns))
        if (size).java_rem(columns) != 0
            rows = ((((rows + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        firstBufferedImage = bufferedImageArray[0]
        bufferedImage = @imageUtil.create(firstBufferedImage.getWidth(nil) * columns, firstBufferedImage.getHeight(nil) * rows)
        g = bufferedImage.createGraphics()
        columnIndex = 0
        rowIndex = 0
        nextBufferedImage = nil
        index = 0
        while index < size
            if (index).java_div(9) != 0 && (index).remainder(9) == 0
                rowIndex = ((((rowIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                columnIndex = 0
            end
            nextBufferedImage = bufferedImageArray[index]
            g.drawImage(nextBufferedImage, nextBufferedImage.getWidth(nil) * columnIndex, nextBufferedImage.getHeight(nil) * rowIndex, nextBufferedImage.getWidth(nil), nextBufferedImage.getHeight(nil), nil)
            columnIndex = ((((columnIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            index += 1
        end
        g.dispose()
        return bufferedImage
    end

    def self.instance()
        ImageJ2SERotationUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_image_ImageJ2SERotationUtil_instance) ? @@jfields_org_allbinary_media_image_ImageJ2SERotationUtil_instance : nil
    end

    def self.instance=(value)
        ImageJ2SERotationUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_image_ImageJ2SERotationUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_image_ImageJ2SERotationUtil_instance = ImageJ2SERotationUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ImageJ2SERotationUtil.java_static_fields
            return ImageJ2SERotationUtil.const_get(name, false) if ImageJ2SERotationUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :ImageJ2SEUtil, "org/allbinary/media/image/ImageJ2SEUtil" unless const_defined?(:ImageJ2SEUtil, false)
autoload :ImageUtil, "org/allbinary/media/image/ImageUtil" unless const_defined?(:ImageUtil, false)

begin
    ImageJ2SERotationUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

