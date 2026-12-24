# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
require "java/lang/JavaArithmetic"

module ::Javax; module Microedition; module Lcdui

class NullImage

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_IMAGE_ARRAY, Array.new(0, nil))
            const_set(:NULL_IMAGE, Image.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_IMAGE_ARRAY, :NULL_IMAGE].include?(name)
            NullImage.java_static_fields
            return NullImage.const_get(name, false) if NullImage.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false)

begin
    NullImage.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

