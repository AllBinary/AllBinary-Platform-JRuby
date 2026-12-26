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
# package org.allbinary.init.crypt.jcehelper

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Init; module Crypt; module Jcehelper

class BasicCryptUtil
    attr_accessor :logUtil, :tsUtil, :XML_START

    def jfields_org_allbinary_init_crypt_jcehelper_BasicCryptUtil
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
        @XML_START = "<?xml"
    end

    def initialize
        jfields_org_allbinary_init_crypt_jcehelper_BasicCryptUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_init_crypt_jcehelper_BasicCryptUtil_instance
    end
    

    # throws Exception
    def getDecryptedInputStream(inputStream, cryptInterface)
        buffer = ::JavaRuntime::Io::ByteArrayOutputStream.new()
        ch = 0
        while true
            ch = inputStream.read()
            if ch == -1
                break
            end
            buffer.write(ch)
        end
        decrypted = cryptInterface.decrypt(buffer.toByteArray())
        decryptedString = decrypted.pack("c*").force_encoding("UTF-8")
        index = decryptedString.indexOf(@XML_START)
        if index > 0
            decryptedString = decryptedString[index..]
        end
        return ::JavaRuntime::Io::ByteArrayInputStream.new(@tsUtil.getByteArray(decryptedString))
    end

    def self.instance()
        BasicCryptUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_init_crypt_jcehelper_BasicCryptUtil_instance) ? @@jfields_org_allbinary_init_crypt_jcehelper_BasicCryptUtil_instance : nil
    end

    def self.instance=(value)
        BasicCryptUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_init_crypt_jcehelper_BasicCryptUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_init_crypt_jcehelper_BasicCryptUtil_instance = BasicCryptUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            BasicCryptUtil.java_static_fields
            return BasicCryptUtil.const_get(name, false) if BasicCryptUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Io; autoload :ByteArrayInputStream, "java/io/ByteArrayInputStream" unless const_defined?(:ByteArrayInputStream, false); end; end
module ::JavaRuntime; module Io; autoload :ByteArrayOutputStream, "java/io/ByteArrayOutputStream" unless const_defined?(:ByteArrayOutputStream, false); end; end
module ::JavaRuntime; module Io; autoload :InputStream, "java/io/InputStream" unless const_defined?(:InputStream, false); end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
autoload :CryptInterface, "org/allbinary/init/crypt/jcehelper/CryptInterface" unless const_defined?(:CryptInterface, false)

begin
    BasicCryptUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

