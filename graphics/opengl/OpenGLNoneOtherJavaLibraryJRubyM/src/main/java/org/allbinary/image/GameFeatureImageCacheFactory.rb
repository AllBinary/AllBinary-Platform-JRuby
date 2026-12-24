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

class GameFeatureImageCacheFactory
    

    def self.getInstance()
        return ImageCacheFactory.getInstance()
    end
    

    def self.init()
        ImageCacheFactory.init()
    end
    

    def self.releaseAll()
        ImageCacheFactory.getInstance().releaseAll()
    end
end

autoload :ImageCache, "org/allbinary/image/ImageCache" unless const_defined?(:ImageCache, false)
autoload :ImageCacheFactory, "org/allbinary/image/ImageCacheFactory" unless const_defined?(:ImageCacheFactory, false)

end; end; end

