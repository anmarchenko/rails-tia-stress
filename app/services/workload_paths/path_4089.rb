# frozen_string_literal: true

module WorkloadPaths
  class Path4089
    INDEX = 4089
    MODEL_OFFSETS = [88, 65, 166, 99, 123, 120].freeze
    SALT = 61679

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
