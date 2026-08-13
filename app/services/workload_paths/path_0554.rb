# frozen_string_literal: true

module WorkloadPaths
  class Path0554
    INDEX = 554
    MODEL_OFFSETS = [145, 172, 132, 101, 153, 54, 197, 134, 170, 112, 175, 186].freeze
    SALT = 13696

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
