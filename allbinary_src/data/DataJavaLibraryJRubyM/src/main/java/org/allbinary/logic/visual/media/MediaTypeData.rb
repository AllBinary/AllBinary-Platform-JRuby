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
# package org.allbinary.logic.visual.media

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Visual; module Media

class MediaTypeData
    attr_accessor :RESIZABLE_MEDIA, :NOT_RESIZABLE_MEDIA

    def jfields_org_allbinary_logic_visual_media_MediaTypeData
        @RESIZABLE_MEDIA = "RESIZABLE_MEDIA"
        @NOT_RESIZABLE_MEDIA = "NOT_RESIZABLE_MEDIA"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_visual_media_MediaTypeData_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_visual_media_MediaTypeData
    end

    def self.instance()
        MediaTypeData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_visual_media_MediaTypeData_instance) ? @@jfields_org_allbinary_logic_visual_media_MediaTypeData_instance : nil
    end

    def self.instance=(value)
        MediaTypeData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_visual_media_MediaTypeData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_visual_media_MediaTypeData_instance = MediaTypeData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            MediaTypeData.java_static_fields
            return MediaTypeData.const_get(name, false) if MediaTypeData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    MediaTypeData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

