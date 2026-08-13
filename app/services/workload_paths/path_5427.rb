# frozen_string_literal: true

module WorkloadPaths
  class Path5427
    INDEX = 5427
    MODEL_OFFSETS = [68, 157, 121, 137, 6, 69, 14, 189, 26, 173, 177, 161].freeze
    SALT = 79980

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
