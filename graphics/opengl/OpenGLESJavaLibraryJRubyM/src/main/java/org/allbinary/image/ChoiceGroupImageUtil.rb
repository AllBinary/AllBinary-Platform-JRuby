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

class ChoiceGroupImageUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_image_ChoiceGroupImageUtil_instance
    end
    

    def init()
        features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        choiceGroupFactory = ::Javax::Microedition::Lcdui::ChoiceGroupImageFactory.getInstance()
        imageArray = choiceGroupFactory.getImageArray()
        if features.isDefault(::Org::Allbinary::Graphics::Opengles::OpenGLFeatureFactory.getInstance().OPENGL)
            preResourceImageUtil = PreResourceImageUtil.getInstance()
            size = imageArray.length
            index = 0
            while index < size
                imageArray[index] = preResourceImageUtil.encapsulate(imageArray[index])
                index += 1
            end
            choiceGroupFactory.init(imageArray)
        end
    end
    

    def update_j1_1(gl)
        features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        choiceGroupFactory = ::Javax::Microedition::Lcdui::ChoiceGroupImageFactory.getInstance()
        imageArray = choiceGroupFactory.getImageArray()
        if features.isDefault(::Org::Allbinary::Graphics::Opengles::OpenGLFeatureFactory.getInstance().OPENGL)
            preResourceImageUtil = PreResourceImageUtil.getInstance()
            size = imageArray.length
            index = 0
            while index < size
                preResourceImageUtil.updateGL(gl, imageArray[index])
                index += 1
            end
        end
        choiceGroupFactory.init(imageArray)
    end
    java_overload_classes(:update_j1_1) { [::Javax::Microedition::Khronos::Opengles::GL] }
    

    def update_j1_2(graphics)
        features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        choiceGroupFactory = ::Javax::Microedition::Lcdui::ChoiceGroupImageFactory.getInstance()
        imageArray = choiceGroupFactory.getImageArray()
        if features.isDefault(::Org::Allbinary::Graphics::Opengles::OpenGLFeatureFactory.getInstance().OPENGL)
            preResourceImageUtil = PreResourceImageUtil.getInstance()
            size = imageArray.length
            index = 0
            while index < size
                preResourceImageUtil.update(graphics, imageArray[index])
                index += 1
            end
        end
        choiceGroupFactory.init(imageArray)
    end
    java_overload_classes(:update_j1_2) { [::Javax::Microedition::Lcdui::Graphics] }

    def update(*java_overload_args)
        return update_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method update takes #{java_overload_args.length} arguments"
    end

    def update_j1(*java_overload_args)
        java_m = 0
        java_n = 0
        (java_n += 1; java_m = 1) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Khronos::Opengles::GL))
        (java_n += 1; java_m = 2) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics))
        if java_n > 1
            java_m = JavaOverloadPick.cached((::Module === self ? self : self.class), :update_j1, java_overload_args) do
                java_p = nil
                java_p = JavaOverloadPick.better(java_p, 1, [::Javax::Microedition::Khronos::Opengles::GL]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Khronos::Opengles::GL))
                java_p = JavaOverloadPick.better(java_p, 2, [::Javax::Microedition::Lcdui::Graphics]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics))
                java_p[0]
            end
        end
        return update_j1_1(*java_overload_args) if java_m == 1
        return update_j1_2(*java_overload_args) if java_m == 2
        return update_j1_2(*java_overload_args)
    end

    def self.instance()
        ChoiceGroupImageUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_image_ChoiceGroupImageUtil_instance) ? @@jfields_org_allbinary_image_ChoiceGroupImageUtil_instance : nil
    end

    def self.instance=(value)
        ChoiceGroupImageUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_image_ChoiceGroupImageUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_image_ChoiceGroupImageUtil_instance = ChoiceGroupImageUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ChoiceGroupImageUtil.java_static_fields
            return ChoiceGroupImageUtil.const_get(name, false) if ChoiceGroupImageUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Khronos; module Opengles; autoload :GL, "javax/microedition/khronos/opengles/GL" unless const_defined?(:GL, false); end; end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :ChoiceGroupImageFactory, "javax/microedition/lcdui/ChoiceGroupImageFactory" unless const_defined?(:ChoiceGroupImageFactory, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Opengles; autoload :OpenGLFeatureFactory, "org/allbinary/graphics/opengles/OpenGLFeatureFactory" unless const_defined?(:OpenGLFeatureFactory, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
autoload :PreResourceImageUtil, "org/allbinary/image/PreResourceImageUtil" unless const_defined?(:PreResourceImageUtil, false)

begin
    ChoiceGroupImageUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

