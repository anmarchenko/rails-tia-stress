# frozen_string_literal: true

module WorkloadPaths
  class Path0930
    INDEX = 930
    MODEL_OFFSETS = [121, 192, 101, 49, 198, 175, 90, 129, 91].freeze
    SALT = 78799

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
