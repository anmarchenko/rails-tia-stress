# frozen_string_literal: true

module WorkloadPaths
  class Path2866
    INDEX = 2866
    MODEL_OFFSETS = [73, 140, 65, 97, 26, 20, 62, 51, 117, 180].freeze
    SALT = 56605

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
