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
# package admin.taghelpers

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "javax/servlet/jsp/PageContext"
# require "javax/servlet/http/HttpServletRequest"

module ::Admin; module Taghelpers

class AuthenticationRequestHelperFactory
    include TagHelperFactoryInterface
    

    def initialize()
    end
    

    # throws LicensingException
    def getInstance_j2_1(hashMap, pageContext)
        return HelperFactory.getInstance(FACTORYNAME, CLASSNAME, hashMap, pageContext)
    end
    java_overload_classes(:getInstance_j2_1) { [::JavaRuntime::Util::HashMap, nil] }
    

    # throws LicensingException
    def getInstance_j2_2(hashMap, httpServletRequest)
        return HelperFactory.getInstance(FACTORYNAME, CLASSNAME, hashMap, httpServletRequest)
    end
    java_overload_classes(:getInstance_j2_2) { [::JavaRuntime::Util::HashMap, nil] }

    def getInstance(*java_overload_args)
        return getInstance_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method getInstance takes #{java_overload_args.length} arguments"
    end

    def getInstance_j2(*java_overload_args)
        java_m = 0
        java_n = 0
        (java_n += 1; java_m = 1) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::JavaRuntime::Util::HashMap)) && !(java_overload_args[1].is_a?(::Numeric) || java_overload_args[1] == true || java_overload_args[1] == false || java_overload_args[1].is_a?(::Array))
        (java_n += 1; java_m = 2) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::JavaRuntime::Util::HashMap)) && !(java_overload_args[1].is_a?(::Numeric) || java_overload_args[1] == true || java_overload_args[1] == false || java_overload_args[1].is_a?(::Array))
        if java_n > 1
            java_m = JavaOverloadPick.cached((::Module === self ? self : self.class), :getInstance_j2, java_overload_args) do
                java_p = nil
                java_p = JavaOverloadPick.better(java_p, 1, [::JavaRuntime::Util::HashMap, nil]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::JavaRuntime::Util::HashMap)) && !(java_overload_args[1].is_a?(::Numeric) || java_overload_args[1] == true || java_overload_args[1] == false || java_overload_args[1].is_a?(::Array))
                java_p = JavaOverloadPick.better(java_p, 2, [::JavaRuntime::Util::HashMap, nil]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::JavaRuntime::Util::HashMap)) && !(java_overload_args[1].is_a?(::Numeric) || java_overload_args[1] == true || java_overload_args[1] == false || java_overload_args[1].is_a?(::Array))
                java_p[0]
            end
        end
        return getInstance_j2_1(*java_overload_args) if java_m == 1
        return getInstance_j2_2(*java_overload_args) if java_m == 2
        return getInstance_j2_2(*java_overload_args)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:CLASSNAME, "admin.taghelpers.AuthenticationRequestHelper")
        const_set(:FACTORYNAME, "AuthenticationRequestHelperFactory")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:CLASSNAME, :FACTORYNAME].include?(name)
            AuthenticationRequestHelperFactory.java_static_fields
            return AuthenticationRequestHelperFactory.const_get(name, false) if AuthenticationRequestHelperFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :LicensingException, "org/allbinary/logic/system/security/licensing/LicensingException" unless const_defined?(:LicensingException, false); end; end; end; end; end; end

begin
    AuthenticationRequestHelperFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end

