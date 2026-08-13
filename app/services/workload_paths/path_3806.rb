# frozen_string_literal: true

module WorkloadPaths
  class Path3806
    INDEX = 3806
    MODEL_OFFSETS = [125, 64, 169, 155, 13, 81, 186, 109, 24, 5].freeze
    SALT = 32164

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
