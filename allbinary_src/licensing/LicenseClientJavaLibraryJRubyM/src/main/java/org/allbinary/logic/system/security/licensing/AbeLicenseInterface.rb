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
# package org.allbinary.logic.system.security.licensing

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing

module AbeLicenseInterface
    

    def hasKey()
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def getKey(keyName)
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def getLicenseId()
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def getServers()
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def getSpecial()
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def getLicenseType()
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def isValid()
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def toString()
        return super if defined?(super)
        raise NotImplementedError
    end
    alias_method :to_s, :toString
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
autoload :LicenseType, "org/allbinary/logic/system/security/licensing/LicenseType" unless const_defined?(:LicenseType, false)

end; end; end; end; end; end

