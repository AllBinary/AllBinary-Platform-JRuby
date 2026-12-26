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
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Image

class AnimationFrameToImageUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_image_AnimationFrameToImageUtil_instance
    end
    

    # throws Exception
    def getInstanceTranslate(width, height, animationInterface)
        image = GameFeatureImageCacheFactory.getInstance().get(@@jfields_org_allbinary_image_AnimationFrameToImageUtil_instance.class.java_name, (((((((width * 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) >> ((1) & 31)), (((((((height * 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) >> ((1) & 31)))
        graphics = image.getGraphics()
        tranlateX = ((width) >> ((2) & 31))
        tranlateY = ((height) >> ((2) & 31))
        graphics.translate(tranlateX, tranlateY)
        animationInterface.paintXY(graphics, 0, 0)
        graphics.translate(((((-tranlateX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((-tranlateY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        return image
    end
    

    # throws Exception
    def getInstanceWH(width, height, animationInterface)
        image = GameFeatureImageCacheFactory.getInstance().get(@@jfields_org_allbinary_image_AnimationFrameToImageUtil_instance.class.java_name, width, height)
        graphics = image.getGraphics()
        animationInterface.paintXY(graphics, 0, 0)
        return image
    end

    def self.instance()
        AnimationFrameToImageUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_image_AnimationFrameToImageUtil_instance) ? @@jfields_org_allbinary_image_AnimationFrameToImageUtil_instance : nil
    end

    def self.instance=(value)
        AnimationFrameToImageUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_image_AnimationFrameToImageUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_image_AnimationFrameToImageUtil_instance = AnimationFrameToImageUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AnimationFrameToImageUtil.java_static_fields
            return AnimationFrameToImageUtil.const_get(name, false) if AnimationFrameToImageUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :Animation, "org/allbinary/animation/Animation" unless const_defined?(:Animation, false); end; end; end
autoload :GameFeatureImageCacheFactory, "org/allbinary/image/GameFeatureImageCacheFactory" unless const_defined?(:GameFeatureImageCacheFactory, false)

begin
    AnimationFrameToImageUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

