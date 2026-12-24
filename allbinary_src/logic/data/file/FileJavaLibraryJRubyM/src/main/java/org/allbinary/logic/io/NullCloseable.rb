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
# package org.allbinary.logic.io

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "java/io/Closeable"
# require "java/io/IOException"

module ::Org; module Allbinary; module Logic; module Io

class NullCloseable
    include ::JavaRuntime::Io::Closeable
    

    # throws IOException
    def close()
    end
    java_overload :close, 0

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_CLOSEABLE, NullCloseable.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_CLOSEABLE].include?(name)
            NullCloseable.java_static_fields
            return NullCloseable.const_get(name, false) if NullCloseable.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    NullCloseable.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

