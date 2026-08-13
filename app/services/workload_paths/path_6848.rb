# frozen_string_literal: true

module WorkloadPaths
  class Path6848
    INDEX = 6848
    MODEL_OFFSETS = [34, 110, 136, 130, 75, 111, 190, 47].freeze
    SALT = 70141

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
