# frozen_string_literal: true

module WorkloadPaths
  class Path5370
    INDEX = 5370
    MODEL_OFFSETS = [65, 20, 113, 92, 169, 37, 11, 4, 188].freeze
    SALT = 41502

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
