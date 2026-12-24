# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.logic.visual.media

require "java/lang/Object"
require "java/lang/JavaArithmetic"
# require "javax/imageio/ImageIO"

module ::Org; module Allbinary; module Logic; module Visual; module Media

class MediaIOUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_visual_media_MediaIOUtil_instance
    end
    

    def getReaderFormatNames()
        return ImageIO.getReaderFormatNames()
    end
    

    def getWriterFormatNames()
        return ImageIO.getWriterFormatNames()
    end

    def self.instance()
        MediaIOUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_visual_media_MediaIOUtil_instance) ? @@jfields_org_allbinary_logic_visual_media_MediaIOUtil_instance : nil
    end

    def self.instance=(value)
        MediaIOUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_visual_media_MediaIOUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_visual_media_MediaIOUtil_instance = MediaIOUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            MediaIOUtil.java_static_fields
            return MediaIOUtil.const_get(name, false) if MediaIOUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    MediaIOUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

