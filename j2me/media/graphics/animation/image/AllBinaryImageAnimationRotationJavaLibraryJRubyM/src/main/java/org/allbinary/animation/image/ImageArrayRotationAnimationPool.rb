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
# package org.allbinary.animation.image

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/util/cache/BasicArrayListResetablePool"

module ::Org; module Allbinary; module Animation; module Image

class ImageArrayRotationAnimationPool < ::Org::Allbinary::Logic::Util::Cache::BasicArrayListResetablePool
    

    def initialize(cacheableInterfaceFactoryInterface)
        super(cacheableInterfaceFactoryInterface)
    end
    

    def self.getInstance()
        return IMAGE_ROTATION_ANIMATION_POOL
    end
    

    # throws Exception
    def remove(key)
        cacheableInterface = ImageArrayRotationAnimationPool.superclass.java_super_method(:remove, 1).bind(self).call(key)
        allBinaryImageRotationAnimationInfo = key
        imageArrayRotationAnimationCacheable = (cacheableInterface)
        imageArrayRotationAnimationCacheable.setImageArray(allBinaryImageRotationAnimationInfo.getImageArray())
        return cacheableInterface
    end
    java_overload :remove, 1, -> { [nil] } do |java_overload_args| true end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:IMAGE_ROTATION_ANIMATION_POOL, ImageArrayRotationAnimationPool.new(ImageArrayRotationAnimationCacheableInterfaceFactory.new()))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:IMAGE_ROTATION_ANIMATION_POOL].include?(name)
            ImageArrayRotationAnimationPool.java_static_fields
            return ImageArrayRotationAnimationPool.const_get(name, false) if ImageArrayRotationAnimationPool.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Util; module Cache; autoload :CacheableInterface, "org/allbinary/logic/util/cache/CacheableInterface" unless const_defined?(:CacheableInterface, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Cache; autoload :CacheableInterfaceFactoryInterface, "org/allbinary/logic/util/cache/CacheableInterfaceFactoryInterface" unless const_defined?(:CacheableInterfaceFactoryInterface, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Cache; autoload :PoolInterface, "org/allbinary/logic/util/cache/PoolInterface" unless const_defined?(:PoolInterface, false); end; end; end; end; end
autoload :ImageArrayRotationAnimationCacheable, "org/allbinary/animation/image/ImageArrayRotationAnimationCacheable" unless const_defined?(:ImageArrayRotationAnimationCacheable, false)
autoload :ImageArrayRotationAnimationCacheableInterfaceFactory, "org/allbinary/animation/image/ImageArrayRotationAnimationCacheableInterfaceFactory" unless const_defined?(:ImageArrayRotationAnimationCacheableInterfaceFactory, false)
autoload :ImageArrayRotationAnimationInfo, "org/allbinary/animation/image/ImageArrayRotationAnimationInfo" unless const_defined?(:ImageArrayRotationAnimationInfo, false)

begin
    ImageArrayRotationAnimationPool.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

