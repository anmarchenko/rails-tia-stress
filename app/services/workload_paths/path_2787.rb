# frozen_string_literal: true

module WorkloadPaths
  class Path2787
    INDEX = 2787
    MODEL_OFFSETS = [4, 157, 31, 167, 42, 186, 112, 185, 193].freeze
    SALT = 42890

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
