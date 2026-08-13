# frozen_string_literal: true

module WorkloadPaths
  class Path0947
    INDEX = 947
    MODEL_OFFSETS = [160, 163, 187, 91, 29, 16, 82, 103, 161, 60, 13, 146].freeze
    SALT = 93229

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
