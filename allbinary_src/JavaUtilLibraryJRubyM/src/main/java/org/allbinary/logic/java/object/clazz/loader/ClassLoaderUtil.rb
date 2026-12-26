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
# package org.allbinary.logic.java.anyType.clazz.loader

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Java; module AnyType; module Clazz; module Loader

class ClassLoaderUtil
    

    def initialize()
    end
    

    # throws Exception
    def self.getName(anyType)
        classLoader = anyType.class.getClassLoader()
        if classLoader != nil
            return "ClassLoader: " + (classLoader.class.java_name).java_text
        end
        raise StandardError.new("Unable to get ClassLoader")
    end
end

require "java/lang/ClassLoader"

end; end; end; end; end; end; end

