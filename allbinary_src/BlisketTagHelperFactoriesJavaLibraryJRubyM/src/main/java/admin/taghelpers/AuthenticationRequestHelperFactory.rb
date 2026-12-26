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
# require "javax/servlet/http/HttpServletRequest"
# require "javax/servlet/jsp/PageContext"
require "admin/taghelpers/TagHelperFactory"

module ::Admin; module Taghelpers

class AuthenticationRequestHelperFactory < TagHelperFactory
    attr_accessor :logUtil

    def jfields_admin_taghelpers_AuthenticationRequestHelperFactory
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
    end
    

    def initialize()
        super()
        jfields_admin_taghelpers_AuthenticationRequestHelperFactory
    end
    

    # throws LicensingException
    def getInstance_j2_1(hashMap, pageContext)
        begin
            return AuthenticationRequestHelper.new(hashMap, pageContext)
        rescue StandardError => e
            if ::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypes::LOGGING.contains(::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)
                @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.GET_INSTANCE, e)
            end
            return nil
        end
    end
    java_overload_classes(:getInstance_j2_1) { [::JavaRuntime::Util::HashMap, nil] }
    

    # throws LicensingException
    def getInstance_j2_2(hashMap, httpServletRequest)
        begin
            return AuthenticationRequestHelper.new(hashMap, httpServletRequest)
        rescue StandardError => e
            if ::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypes::LOGGING.contains(::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)
                @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.GET_INSTANCE, e)
            end
            return nil
        end
    end
    java_overload_classes(:getInstance_j2_2) { [::JavaRuntime::Util::HashMap, nil] }

    def getInstance(*java_overload_args)
        return getInstance_j2(*java_overload_args) if java_overload_args.length == 2
        return super(*java_overload_args) if defined?(super)
    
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
end

module ::JavaRuntime; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :LicensingException, "org/allbinary/logic/system/security/licensing/LicensingException" unless const_defined?(:LicensingException, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; module Config; module Type; autoload :LogConfigTypeFactory, "org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory" unless const_defined?(:LogConfigTypeFactory, false); end; end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; module Config; module Type; autoload :LogConfigTypes, "org/allbinary/logic/communication/log/config/type/LogConfigTypes" unless const_defined?(:LogConfigTypes, false); end; end; end; end; end; end; end
autoload :AuthenticationRequestHelper, "admin/taghelpers/AuthenticationRequestHelper" unless const_defined?(:AuthenticationRequestHelper, false)

end; end

