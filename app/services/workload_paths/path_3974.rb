# frozen_string_literal: true

module WorkloadPaths
  class Path3974
    INDEX = 3974
    MODEL_OFFSETS = [54, 173, 137, 182, 176, 96, 191, 97, 65].freeze
    SALT = 44262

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
