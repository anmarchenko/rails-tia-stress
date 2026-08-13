# frozen_string_literal: true

module WorkloadPaths
  class Path3371
    INDEX = 3371
    MODEL_OFFSETS = [191, 170, 56, 121, 7, 115].freeze
    SALT = 11797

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
