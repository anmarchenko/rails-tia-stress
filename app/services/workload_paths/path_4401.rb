# frozen_string_literal: true

module WorkloadPaths
  class Path4401
    INDEX = 4401
    MODEL_OFFSETS = [143, 16, 113, 0, 147, 144, 114, 33, 172, 155].freeze
    SALT = 22068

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
