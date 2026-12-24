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
# package org.allbinary.logic.util.cache

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/util/Set"
require "org/allbinary/logic/util/cache/AutomaticCacheInterface"

module ::Org; module Allbinary; module Logic; module Util; module Cache

module J2SECacheInterface
    include AutomaticCacheInterface
    

    def keySet()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :keySet, 0
end

end; end; end; end; end

