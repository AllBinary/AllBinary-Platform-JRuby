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
# package org.allbinary.logic.util.event.handler

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Util; module Event; module Handler

module BasicCompositeEventHandlerInterface
    

    def getEventHandler()
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def setEventHandler(basicEventHandlerInterface)
        return super if defined?(super)
        raise NotImplementedError
    end
end

autoload :BasicEventHandlerInterface, "org/allbinary/logic/util/event/handler/BasicEventHandlerInterface" unless const_defined?(:BasicEventHandlerInterface, false)

end; end; end; end; end; end

