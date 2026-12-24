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
# package org.allbinary.logic.system.security.crypt.jcehelper

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module System; module Security; module Crypt; module Jcehelper

class BaseSecretComposite
    

    # throws Exception
    def encrypt(array)
        return ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_BYTE_ARRAY
    end
    

    # throws Exception
    def decrypt(array)
        return ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_BYTE_ARRAY
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_SECRET_COMPOSITE, BaseSecretComposite.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_SECRET_COMPOSITE].include?(name)
            BaseSecretComposite.java_static_fields
            return BaseSecretComposite.const_get(name, false) if BaseSecretComposite.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end

begin
    BaseSecretComposite.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end

