# frozen_string_literal: true

module WorkloadPaths
  class Path3761
    INDEX = 3761
    MODEL_OFFSETS = [26, 103, 81, 175, 18, 160, 89, 187].freeze
    SALT = 32729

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
