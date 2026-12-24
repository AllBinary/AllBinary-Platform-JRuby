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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business; module User; module Commerce; module Money; module Payment; module Gateway; module Transaction

class PaymentTransactionKeys
    attr_accessor :key

    def jfields_org_allbinary_business_user_commerce_money_payment_gateway_transaction_PaymentTransactionKeys
        @key = nil unless instance_variable_defined?(:@key)
    end
    

    def initialize(value)
        jfields_org_allbinary_business_user_commerce_money_payment_gateway_transaction_PaymentTransactionKeys
        @key = value
    end
    

    def toString()
        return @key
    end
    alias_method :to_s, :toString
end

end; end; end; end; end; end; end; end; end

