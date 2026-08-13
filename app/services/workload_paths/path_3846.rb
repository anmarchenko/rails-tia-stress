# frozen_string_literal: true

module WorkloadPaths
  class Path3846
    INDEX = 3846
    MODEL_OFFSETS = [45, 85, 133, 53, 94, 35, 107].freeze
    SALT = 77565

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
