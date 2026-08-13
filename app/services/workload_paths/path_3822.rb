# frozen_string_literal: true

module WorkloadPaths
  class Path3822
    INDEX = 3822
    MODEL_OFFSETS = [84, 21, 40, 161, 92, 105, 11].freeze
    SALT = 42430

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
