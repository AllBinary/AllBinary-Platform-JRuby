# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.media.image

require "java/lang/Object"
require "java/lang/JavaArithmetic"
# require "java/awt/Graphics2D"
# require "java/awt/image/BufferedImage"

module ::Org; module Allbinary; module Media; module Image

class BufferedImageUtil2
    attr_accessor :imageUtil

    def jfields_org_allbinary_media_image_BufferedImageUtil2
        @imageUtil = ImageUtil.getInstance()
    end

    def initialize
        jfields_org_allbinary_media_image_BufferedImageUtil2
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_image_BufferedImageUtil2_instance
    end
    

    def createSpriteImage(bufferedImageArray)
        columns = bufferedImageArray.length
        max = columns
        rows = 0
        if bufferedImageArray.length < columns
            columns = bufferedImageArray.length
        end
        rows = ((bufferedImageArray.length).java_idiv(columns))
        if (bufferedImageArray.length).java_rem(columns) != 0
            rows = ((((rows + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        bufferedImage = @imageUtil.create(bufferedImageArray[0].getWidth(nil) * columns, bufferedImageArray[0].getHeight(nil) * rows)
        g = bufferedImage.createGraphics()
        columnIndex = 0
        rowIndex = 0
        index = 0
        while index < bufferedImageArray.length
            if (index).java_idiv(max) != 0 && (index).java_rem(max) == 0
                rowIndex = ((((rowIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                columnIndex = 0
            end
            g.drawImage(bufferedImageArray[index], bufferedImageArray[index].getWidth(nil) * columnIndex, bufferedImageArray[index].getHeight(nil) * rowIndex, bufferedImageArray[index].getWidth(nil), bufferedImageArray[index].getHeight(nil), nil)
            columnIndex = ((((columnIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            index += 1
        end
        g.dispose()
        return bufferedImage
    end

    def self.instance()
        BufferedImageUtil2.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_image_BufferedImageUtil2_instance) ? @@jfields_org_allbinary_media_image_BufferedImageUtil2_instance : nil
    end

    def self.instance=(value)
        BufferedImageUtil2.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_image_BufferedImageUtil2_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_image_BufferedImageUtil2_instance = BufferedImageUtil2.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            BufferedImageUtil2.java_static_fields
            return BufferedImageUtil2.const_get(name, false) if BufferedImageUtil2.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :ImageUtil, "org/allbinary/media/image/ImageUtil" unless const_defined?(:ImageUtil, false)

begin
    BufferedImageUtil2.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

