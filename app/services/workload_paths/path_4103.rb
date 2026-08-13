# frozen_string_literal: true

module WorkloadPaths
  class Path4103
    INDEX = 4103
    MODEL_OFFSETS = [161, 102, 195, 43, 53].freeze
    SALT = 78319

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
