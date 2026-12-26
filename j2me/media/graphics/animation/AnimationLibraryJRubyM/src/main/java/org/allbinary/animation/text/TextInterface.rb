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
# package org.allbinary.animation.text

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Animation; module Text

module TextInterface
    

    def setTextWithOnMeasure(text, textChangeListener)
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def getText()
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def setText(text)
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def getFontHeight()
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def getWidth()
        return super if defined?(super)
        raise NotImplementedError
    end
end

autoload :TextChangeListener, "org/allbinary/animation/text/TextChangeListener" unless const_defined?(:TextChangeListener, false)

end; end; end; end

