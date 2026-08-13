# frozen_string_literal: true

module WorkloadPaths
  class Path4477
    INDEX = 4477
    MODEL_OFFSETS = [51, 194, 177, 7, 130, 76, 149, 115, 23, 159, 193].freeze
    SALT = 18019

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
