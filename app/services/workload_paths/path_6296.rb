# frozen_string_literal: true

module WorkloadPaths
  class Path6296
    INDEX = 6296
    MODEL_OFFSETS = [118, 95, 76, 61, 8].freeze
    SALT = 70649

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
