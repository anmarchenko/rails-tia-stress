# frozen_string_literal: true

module WorkloadPaths
  class Path3762
    INDEX = 3762
    MODEL_OFFSETS = [100, 161, 98].freeze
    SALT = 39537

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
