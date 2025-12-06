def stock_picker(prices)
  max_profit = 0
  days = [0, 0]

  prices.each_with_index do |buy_price, buy_index|
    if buy_index < prices.length - 1
      (buy_index+1...prices.length).each do |sell_index|
        sell_price = prices[sell_index]
        profit = sell_price - buy_price
        if profit > max_profit
          max_profit = profit
          days = [buy_index, sell_index]
        end
      end
    end
  end
  days
end

p stock_picker([17,3,6,9,15,8,6,1,10])
