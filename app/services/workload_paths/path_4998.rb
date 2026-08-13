# frozen_string_literal: true

module WorkloadPaths
  class Path4998
    INDEX = 4998
    MODEL_OFFSETS = [125, 94, 160, 43, 197, 150, 172, 53].freeze
    SALT = 36344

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
