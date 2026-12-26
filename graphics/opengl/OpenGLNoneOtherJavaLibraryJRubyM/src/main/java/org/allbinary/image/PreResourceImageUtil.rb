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
# package org.allbinary.image

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Image

class PreResourceImageUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_image_PreResourceImageUtil_instance
    end
    

    def encapsulate(image)
        return image
    end
    

    def updateGL(gl, image)
    end
    

    def update(graphics, image)
    end

    def self.instance()
        PreResourceImageUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_image_PreResourceImageUtil_instance) ? @@jfields_org_allbinary_image_PreResourceImageUtil_instance : nil
    end

    def self.instance=(value)
        PreResourceImageUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_image_PreResourceImageUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_image_PreResourceImageUtil_instance = PreResourceImageUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PreResourceImageUtil.java_static_fields
            return PreResourceImageUtil.const_get(name, false) if PreResourceImageUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Khronos; module Opengles; autoload :GL, "javax/microedition/khronos/opengles/GL" unless const_defined?(:GL, false); end; end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end

begin
    PreResourceImageUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

