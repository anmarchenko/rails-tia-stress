# frozen_string_literal: true

module WorkloadPaths
  class Path6902
    INDEX = 6902
    MODEL_OFFSETS = [94, 46, 101, 198, 56, 138, 8, 195, 132, 178].freeze
    SALT = 48804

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
