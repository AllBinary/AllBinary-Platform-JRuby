# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Media; module Image

class ImageStrings
    attr_accessor :PNG, :PNG_EXTENSION

    def jfields_org_allbinary_media_image_ImageStrings
        @PNG = "PNG"
        @PNG_EXTENSION = ".png"
    end

    def initialize
        jfields_org_allbinary_media_image_ImageStrings
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_image_ImageStrings_instance
    end

    def self.instance()
        ImageStrings.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_image_ImageStrings_instance) ? @@jfields_org_allbinary_media_image_ImageStrings_instance : nil
    end

    def self.instance=(value)
        ImageStrings.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_image_ImageStrings_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_image_ImageStrings_instance = ImageStrings.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ImageStrings.java_static_fields
            return ImageStrings.const_get(name, false) if ImageStrings.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    ImageStrings.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

