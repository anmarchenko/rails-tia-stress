# frozen_string_literal: true

module WorkloadPaths
  class Path4283
    INDEX = 4283
    MODEL_OFFSETS = [5, 89, 120, 98, 96, 4, 56, 82, 45, 111].freeze
    SALT = 27582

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
