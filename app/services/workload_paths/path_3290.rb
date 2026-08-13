# frozen_string_literal: true

module WorkloadPaths
  class Path3290
    INDEX = 3290
    MODEL_OFFSETS = [81, 88, 91, 116, 132, 195, 122, 89, 172, 162].freeze
    SALT = 75159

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
