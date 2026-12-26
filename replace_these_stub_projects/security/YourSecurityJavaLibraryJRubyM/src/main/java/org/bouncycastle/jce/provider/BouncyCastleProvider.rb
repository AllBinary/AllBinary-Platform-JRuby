# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.bouncycastle.jce.provider

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "java/security/Provider"

module ::Org; module Bouncycastle; module Jce; module Provider

class BouncyCastleProvider < ::JavaRuntime::Security::Provider
    

    def initialize()
        super(BouncyCastleProvider::PROVIDER_NAME, 1.41, @@info)
    end
    

    def setParameter(parameterName, parameter)
    end
    java_overload :setParameter, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end

    def self.info()
        BouncyCastleProvider.java_static_fields unless @java_static_fields_started
        return defined?(@@info) ? @@info : nil
    end

    def self.info=(value)
        BouncyCastleProvider.java_static_fields unless @java_static_fields_started
        @@info = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        @@info = "BouncyCastle Security Provider v1.41"
        const_set(:PROVIDER_NAME, "BC")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:PROVIDER_NAME].include?(name)
            BouncyCastleProvider.java_static_fields
            return BouncyCastleProvider.const_get(name, false) if BouncyCastleProvider.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    BouncyCastleProvider.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

