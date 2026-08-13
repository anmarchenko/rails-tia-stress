# frozen_string_literal: true

module WorkloadPaths
  class Path0416
    INDEX = 416
    MODEL_OFFSETS = [137, 77, 118, 186, 15, 195, 98, 182, 92, 146].freeze
    SALT = 60353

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
