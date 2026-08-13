# frozen_string_literal: true

module WorkloadPaths
  class Path3799
    INDEX = 3799
    MODEL_OFFSETS = [198, 194, 137, 59, 100, 172, 18, 173, 114, 118].freeze
    SALT = 94643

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
