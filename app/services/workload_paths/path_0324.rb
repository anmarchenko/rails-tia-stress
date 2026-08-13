# frozen_string_literal: true

module WorkloadPaths
  class Path0324
    INDEX = 324
    MODEL_OFFSETS = [108, 18, 109, 29, 130, 119, 177, 25, 123, 81, 170].freeze
    SALT = 34777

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
