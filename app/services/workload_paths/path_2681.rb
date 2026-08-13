# frozen_string_literal: true

module WorkloadPaths
  class Path2681
    INDEX = 2681
    MODEL_OFFSETS = [29, 80, 27, 111].freeze
    SALT = 50869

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
