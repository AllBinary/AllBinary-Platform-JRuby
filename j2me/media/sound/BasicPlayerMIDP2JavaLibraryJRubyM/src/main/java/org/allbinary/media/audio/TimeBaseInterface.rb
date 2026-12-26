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
# package org.allbinary.media.audio

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Media; module Audio

module TimeBaseInterface
    

    def getTimeBase()
        return super if defined?(super)
        raise NotImplementedError
    end
    

    # throws MediaException
    def setTimeBase(timeBase)
        return super if defined?(super)
        raise NotImplementedError
    end
end

module ::Javax; module Microedition; module Media; autoload :MediaException, "javax/microedition/media/MediaException" unless const_defined?(:MediaException, false); end; end; end
module ::Javax; module Microedition; module Media; autoload :TimeBase, "javax/microedition/media/TimeBase" unless const_defined?(:TimeBase, false); end; end; end

end; end; end; end

