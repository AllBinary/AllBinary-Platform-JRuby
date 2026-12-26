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
# package org.allbinary.input.automation.module.game

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/awt/Color"
# require "java/awt/image/BufferedImage"

module ::Org; module Allbinary; module Input; module Automation; module ModulePackage; module Game

class GraphicsAnalysisUtil
    

    def initialize()
    end
    

    # throws Exception
    def self.getNominator(bufferedImage, min_x, max_x, y)
        index = max_x.to_i
        while index > min_x.to_i
            colorInteger = (bufferedImage.getRGB(index, y.to_i)).to_s
            automaticCacheInterface = ::Org::Allbinary::Graphics::Color::ColorCacheFactory.getInstance()
            colorCacheable = automaticCacheInterface.get(colorInteger)
            color = colorCacheable.getColor()
            if color.getRed() < MAX && color.getGreen() < MAX && color.getBlue() < MAX
            else
                return (((((index - min_x.to_i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f
            end
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return 0.0
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:MAX, 122)
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:MAX].include?(name)
            GraphicsAnalysisUtil.java_static_fields
            return GraphicsAnalysisUtil.const_get(name, false) if GraphicsAnalysisUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Graphics; module Color; autoload :ColorCacheFactory, "org/allbinary/graphics/color/ColorCacheFactory" unless const_defined?(:ColorCacheFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :ColorCacheable, "org/allbinary/graphics/color/ColorCacheable" unless const_defined?(:ColorCacheable, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Cache; autoload :AutomaticCacheInterface, "org/allbinary/logic/util/cache/AutomaticCacheInterface" unless const_defined?(:AutomaticCacheInterface, false); end; end; end; end; end

begin
    GraphicsAnalysisUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

