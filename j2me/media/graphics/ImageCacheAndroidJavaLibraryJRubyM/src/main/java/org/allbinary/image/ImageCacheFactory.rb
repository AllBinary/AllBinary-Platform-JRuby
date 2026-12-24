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
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Image

class ImageCacheFactory
    

    def self.getInstance()
        return IMAGE_CACHE
    end
    

    def self.init()
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:IMAGE_CACHE, ImageCache.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:IMAGE_CACHE].include?(name)
            ImageCacheFactory.java_static_fields
            return ImageCacheFactory.const_get(name, false) if ImageCacheFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :ImageCache, "org/allbinary/image/ImageCache" unless const_defined?(:ImageCache, false)

begin
    ImageCacheFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

