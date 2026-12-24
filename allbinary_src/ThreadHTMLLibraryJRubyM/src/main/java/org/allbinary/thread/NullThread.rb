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
# package org.allbinary.thread

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module ThreadPackage

class NullThread

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_THREAD, ::JavaRuntime::Lang::JavaThread.new(NullRunnable.getInstance(), ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_THREAD].include?(name)
            NullThread.java_static_fields
            return NullThread.const_get(name, false) if NullThread.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
autoload :NullRunnable, "org/allbinary/thread/NullRunnable" unless const_defined?(:NullRunnable, false)
require "java/lang/Thread"

begin
    NullThread.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

