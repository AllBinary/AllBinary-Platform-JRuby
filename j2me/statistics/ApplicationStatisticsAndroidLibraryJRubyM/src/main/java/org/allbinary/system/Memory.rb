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
# package org.allbinary.system

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module System

#ActualPlatform
class Memory
    

    def self.getInfo()
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        maxUtilizedMemoryAvailable = ::JavaRuntime::Lang::Runtime.getRuntime().maxMemory()
        memoryUsed = ::JavaRuntime::Lang::Runtime.getRuntime().totalMemory()
        stringBuffer.append("APK Memory: Available: ")
        stringBuffer.appendlong(maxUtilizedMemoryAvailable)
        stringBuffer.append("/")
        stringBuffer.appendlong(((::JavaRuntime::Lang::Runtime.getRuntime().maxMemory()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2l }))
        stringBuffer.append(" Used: ")
        stringBuffer.appendlong(memoryUsed)
        stringBuffer.append(" Free: ")
        stringBuffer.appendlong(((jw = (maxUtilizedMemoryAvailable - memoryUsed)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808))
        stringBuffer.append("/")
        stringBuffer.appendlong(((::JavaRuntime::Lang::Runtime.getRuntime().maxMemory() - memoryUsed).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2l }))
        return stringBuffer.to_s
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
require "java/lang/Runtime"

end; end; end

