# frozen_string_literal: true

module WorkloadPaths
  class Path5489
    INDEX = 5489
    MODEL_OFFSETS = [75, 165, 88, 193, 142, 138, 149, 85, 179].freeze
    SALT = 17006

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
