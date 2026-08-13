# frozen_string_literal: true

module WorkloadPaths
  class Path4123
    INDEX = 4123
    MODEL_OFFSETS = [165, 145, 107, 196, 139, 47, 121, 156, 122, 182, 111, 146].freeze
    SALT = 50394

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
