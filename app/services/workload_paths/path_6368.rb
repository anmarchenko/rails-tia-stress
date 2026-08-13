# frozen_string_literal: true

module WorkloadPaths
  class Path6368
    INDEX = 6368
    MODEL_OFFSETS = [85, 45, 194, 69, 66, 148, 169, 54, 193, 93, 167].freeze
    SALT = 47214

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
