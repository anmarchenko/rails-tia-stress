# frozen_string_literal: true

module WorkloadPaths
  class Path3071
    INDEX = 3071
    MODEL_OFFSETS = [131, 116, 172, 43, 82, 14, 183, 70, 45, 164].freeze
    SALT = 57046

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
