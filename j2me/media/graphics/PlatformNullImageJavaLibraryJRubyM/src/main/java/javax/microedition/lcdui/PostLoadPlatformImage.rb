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
# package javax.microedition.lcdui

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "javax/microedition/lcdui/PlatformImage"

module ::Javax; module Microedition; module Lcdui

#PlatformNullImageJavaLibrary
class PostLoadPlatformImage < PlatformImage
    

    def self.getInstance()
        return @@jfields_javax_microedition_lcdui_PostLoadPlatformImage_instance
    end

    def self.instance()
        PostLoadPlatformImage.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_javax_microedition_lcdui_PostLoadPlatformImage_instance) ? @@jfields_javax_microedition_lcdui_PostLoadPlatformImage_instance : nil
    end

    def self.instance=(value)
        PostLoadPlatformImage.java_static_fields unless @java_static_fields_started
        @@jfields_javax_microedition_lcdui_PostLoadPlatformImage_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_javax_microedition_lcdui_PostLoadPlatformImage_instance = PostLoadPlatformImage.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PostLoadPlatformImage.java_static_fields
            return PostLoadPlatformImage.const_get(name, false) if PostLoadPlatformImage.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    PostLoadPlatformImage.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

