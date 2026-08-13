# frozen_string_literal: true

module WorkloadPaths
  class Path4755
    INDEX = 4755
    MODEL_OFFSETS = [154, 20, 92, 118, 106, 166, 136, 70, 120, 173, 157].freeze
    SALT = 61541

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
